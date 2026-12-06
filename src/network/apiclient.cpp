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
    Response result{};
    CURLcode globalresult = curl_global_init(CURL_GLOBAL_DEFAULT);
    if(globalresult != CURLE_OK){
        result.success=false;
        result.error = "curl failed to initialize";
        return result;
    }
    CURL* curl = curl_easy_init();
    if(curl == nullptr){
        result.success = false;
        result.error = "curl failed to initialize";
        curl_global_cleanup();
        return result;
    }
    curl_easy_setopt(curl,CURLOPT_URL,request.url.c_str()); // url
    curl_easy_setopt(curl,CURLOPT_CUSTOMREQUEST,request.method.c_str()); // method
    struct curl_slist* headers = nullptr;

    for(const auto& header : request.headers){
        std::string line = header.name + ": " + header.value;
        headers = curl_slist_append(headers, line.c_str());
    }
    if(headers){
        curl_easy_setopt(curl,CURLOPT_HTTPHEADER,headers); 
    }
    if(!request.body.empty()&& (request.method == "POST" || request.method == "PATCH" || request.method == "PUT") ){
        curl_easy_setopt(curl, CURLOPT_POSTFIELDS, request.body.c_str());
        curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, static_cast<long>(request.body.size())); 
    }
}