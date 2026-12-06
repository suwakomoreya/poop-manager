#include <bits/stdc++.h>
#include <curl/curl.h>
#include <nlohmann/json.hpp>
#include "apiclient.hpp"
#include "models/request.hpp"
#include "models/response.hpp"
using json = nlohmann::json;
/*
size_t WriteCallback(void* contents, size_t size, size_t nmemb, std::string* output){
    size_t totalsize = size * nmemb;
    output->append(static_cast<char*>(contents),totalsize);
    return totalsize;
}*/ 
size_t AppendCallback(char* buffer, size_t size, size_t nitems, void* userdata){
    size_t totalbytes = size * nitems;
    std::string *headers = static_cast<std::string*>(userdata);
    headers->append(buffer,totalbytes); //apend w bytelength (compared to )

    // printf("header: %.*s",(int)(size*nitems),buffer);
    return totalbytes; //byte processed
}

Response ApiClient::sendRequest(const Request& request){
    Response response{};
    CURLcode globalresponse = curl_global_init(CURL_GLOBAL_DEFAULT);
    if(globalresponse != CURLE_OK){
        response.success=false;
        response.error = "curl failed to initialize";
        return response;
    }
    CURL* curl = curl_easy_init();
    if(curl == nullptr){
        response.success = false;
        response.error = "curl failed to initialize";
        curl_global_cleanup();
        return response;
    }
    curl_easy_setopt(curl,CURLOPT_URL,request.url.c_str()); // url
    curl_easy_setopt(curl,CURLOPT_CUSTOMREQUEST,request.method.c_str()); // method
    struct curl_slist* headers = nullptr;
    // store headers
    for(const auto& header : request.headers){
        std::string line = header.name + ": " + header.value;
        headers = curl_slist_append(headers, line.c_str());
    }
    if(headers){
        curl_easy_setopt(curl,CURLOPT_HTTPHEADER,headers); 
    }
    // send data if its one of these methods
    if(!request.body.empty()&& (request.method == "POST" || request.method == "PATCH" || request.method == "PUT") ){
        curl_easy_setopt(curl, CURLOPT_POSTFIELDS, request.body.c_str());
        curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, static_cast<long>(request.body.size())); 
    }
    // declare data and pass it
    curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, AppendCallback);
    curl_easy_setopt(curl, CURLOPT_WRITEDATA, &response.body);
    // where for it to go lol
    curl_easy_setopt(curl,CURLOPT_HEADERFUNCTION, AppendCallback);
    curl_easy_setopt(curl,CURLOPT_WRITEHEADER,&response.headers);

    // requesat
    CURLcode res = curl_easy_perform(curl); //fire callbascks
    //error + time
    if(res != CURLE_OK){
        response.error =curl_easy_strerror(res);
        
    }else{ // diagnostic
        long statuscode = 0;
        double responsetime = 0.0;
        curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &statuscode);
        curl_easy_getinfo(curl, CURLINFO_TOTAL_TIME, &responsetime);

        response.statuscode = static_cast<int>(statuscode);
        response.responsetime = responsetime;
        response.success = true;
    }
    if(headers){//cleanup
        curl_slist_free_all(headers);
    }
    curl_easy_cleanup(curl);
    return response;
}