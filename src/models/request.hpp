#ifndef REQUEST_HPP
#define REQUEST_HPP

#include <string>
#include <vector>
#include <utility>

struct Header{
    std::string name;
    std::string value;
};
struct Request{
    std::string url;
    std::string method = "GET";

    std::vector<Header> headers;
    std::string body;

};
#endif