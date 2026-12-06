#include <bits/stdc++.h>
#include <curl/curl.h>
#include <nlohmann/json.hpp>
#include "apiclient.hpp"
#include "models/request.hpp"
#include "models/response.hpp"
using json = nlohmann::json;

size_t WriteCallback(void* contents, size_t size, size_t nmemb, std::string* output){
    size_t totalsize = size * nmemb;
    output->append(static_cast<char*>(contents),totalsize);
    return totalsize;
}

Response