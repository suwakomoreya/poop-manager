#ifndef APICLIENT_HPP
#define APICLIENT_HPP
#include "../models/response.hpp"
#include "../models/request.hpp"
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