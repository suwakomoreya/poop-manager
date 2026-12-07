#include "apiclient.hpp"

#include <curl/curl.h>

#include <string>
#include <vector>
#include <utility>

namespace {

bool initializeCurl()
{
    static const CURLcode result = curl_global_init(CURL_GLOBAL_DEFAULT);
    return result == CURLE_OK;
}

size_t appendBody(char* data, size_t size, size_t count, void* userdata)
{
    const size_t byteCount = size * count;
    auto* output = static_cast<std::string*>(userdata);
    output->append(data, byteCount);
    return byteCount;
}

std::string trimHeaderPart(std::string value)
{
    const size_t first = value.find_first_not_of(" \t\r\n");
    if (first == std::string::npos) {
        return {};
    }

    const size_t last = value.find_last_not_of(" \t\r\n");
    return value.substr(first, last - first + 1);
}

size_t appendHeader(char* data, size_t size, size_t count, void* userdata)
{
    const size_t byteCount = size * count;
    auto* output = static_cast<std::vector<Header>*>(userdata);

    const std::string line(data, byteCount);
    const size_t separator = line.find(':');

    // Ignore status lines and blank lines; retain actual response headers.
    if (separator != std::string::npos) {
        std::string name = trimHeaderPart(line.substr(0, separator));
        std::string value = trimHeaderPart(line.substr(separator + 1));
        if (!name.empty()) {
            output->push_back({std::move(name), std::move(value)});
        }
    }

    return byteCount;
}

} // namespace

ApiClient::ApiClient() = default;

Response ApiClient::sendRequest(const Request& request)
{
    Response response{};

    if (!initializeCurl()) {
        response.success = false;
        response.error = "libcurl failed to initialize";
        return response;
    }

    CURL* curl = curl_easy_init();
    if (!curl) {
        response.success = false;
        response.error = "libcurl could not create a request handle";
        return response;
    }

    char errorBuffer[CURL_ERROR_SIZE] = {};
    struct curl_slist* requestHeaders = nullptr;

    curl_easy_setopt(curl, CURLOPT_ERRORBUFFER, errorBuffer);
    curl_easy_setopt(curl, CURLOPT_URL, request.url.c_str());
    curl_easy_setopt(curl, CURLOPT_CUSTOMREQUEST, request.method.c_str());
    curl_easy_setopt(curl, CURLOPT_FOLLOWLOCATION, 1L);
    curl_easy_setopt(curl, CURLOPT_MAXREDIRS, 5L);
    curl_easy_setopt(curl, CURLOPT_CONNECTTIMEOUT, 15L);
    curl_easy_setopt(curl, CURLOPT_TIMEOUT, 60L);
    curl_easy_setopt(curl, CURLOPT_NOSIGNAL, 1L);

    for (const Header& header : request.headers) {
        const std::string line = header.name + ": " + header.value;
        curl_slist* appended = curl_slist_append(requestHeaders, line.c_str());
        if (!appended) {
            response.success = false;
            response.error = "unable to allocate request headers";
            if (requestHeaders) {
                curl_slist_free_all(requestHeaders);
            }
            curl_easy_cleanup(curl);
            return response;
        }
        requestHeaders = appended;
    }

    if (requestHeaders) {
        curl_easy_setopt(curl, CURLOPT_HTTPHEADER, requestHeaders);
    }

    // A body may be sent with any method when the caller supplies one.
    if (!request.body.empty()) {
        curl_easy_setopt(curl, CURLOPT_POSTFIELDS, request.body.data());
        curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE_LARGE,
                         static_cast<curl_off_t>(request.body.size()));
    }

    curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, appendBody);
    curl_easy_setopt(curl, CURLOPT_WRITEDATA, &response.body);
    curl_easy_setopt(curl, CURLOPT_HEADERFUNCTION, appendHeader);
    curl_easy_setopt(curl, CURLOPT_HEADERDATA, &response.headers);

    const CURLcode result = curl_easy_perform(curl);
    if (result == CURLE_OK) {
        long statusCode = 0;
        double responseTime = 0.0;
        curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &statusCode);
        curl_easy_getinfo(curl, CURLINFO_TOTAL_TIME, &responseTime);

        response.statuscode = statusCode;
        response.responsetime = responseTime;
        response.success = true;
    } else {
        response.success = false;
        response.error = errorBuffer[0]
            ? errorBuffer
            : curl_easy_strerror(result);
    }

    if (requestHeaders) {
        curl_slist_free_all(requestHeaders);
    }
    curl_easy_cleanup(curl);

    return response;
}
