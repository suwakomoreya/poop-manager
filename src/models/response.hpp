#ifndef RESPONSE_HPP
#define RESPONSE_HPP

#include <string>
#include <vector>
#include "request.hpp"

struct Response{
    long statuscode = 0;
    std::string body = "";
    std::vector<Header> headers;
    double responsetime = 0.0;
    std::string error;
    bool success;
};
#endif