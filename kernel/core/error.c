#include "../include/error.h"
#include <stddef.h>

const char* err_to_string(err_t err) {
    switch (err) {
        case ERR_OK:               return "ERR_OK";
        case ERR_INVALID_ARGS:     return "ERR_INVALID_ARGS";
        case ERR_NO_MEMORY:        return "ERR_NO_MEMORY";
        case ERR_NO_RIGHTS:        return "ERR_NO_RIGHTS";
        case ERR_NOT_FOUND:        return "ERR_NOT_FOUND";
        case ERR_ALREADY_EXISTS:   return "ERR_ALREADY_EXISTS";
        case ERR_OUT_OF_BOUNDS:    return "ERR_OUT_OF_BOUNDS";
        case ERR_TIMEOUT:          return "ERR_TIMEOUT";
        case ERR_BUSY:             return "ERR_BUSY";
        case ERR_NOT_SUPPORTED:    return "ERR_NOT_SUPPORTED";
        case ERR_INTERNAL:         return "ERR_INTERNAL";
        default:                   return "UNKNOWN_ERROR";
    }
}
