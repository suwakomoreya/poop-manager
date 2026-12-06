#ifndef APICLIENT_HPP
#define APICLIENT_HPP
#include "src/models/response.hpp"
#include "src/models/request.hpp"
class ApiClient{
    public:
    ApiClient();

    Response sendRequest(const Request& request);
};
#endif

/*
ApiClient client;
Response response = client.sendRequest(request);
*/