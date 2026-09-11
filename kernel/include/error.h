#ifndef ERROR_H
#define ERROR_H

#include <stdint.h>

/* Standard integer error type */
typedef int32_t err_t;

/* Success */
#define ERR_OK               0

/* Standard Error Codes */
#define ERR_INVALID_ARGS    -1
#define ERR_NO_MEMORY       -2
#define ERR_NO_RIGHTS       -3
#define ERR_NOT_FOUND       -4
#define ERR_ALREADY_EXISTS  -5
#define ERR_OUT_OF_BOUNDS   -6
#define ERR_TIMEOUT         -7
#define ERR_BUSY            -8
#define ERR_NOT_SUPPORTED   -9
#define ERR_INTERNAL        -10
#define ERR_WOULD_BLOCK     -11
#define ERR_PEER_CLOSED     -12
#define ERR_BAD_HANDLE      -13
#define ERR_FAULT           -14
#define ERR_NO_RESOURCES    -15

/* Rich Error Object */
struct kerror {
    err_t code;
    const char* message;
    const char* file;
    int line;
};

/* Helper for constructing error objects */
#define MAKE_KERROR(code, msg) ((struct kerror){ (code), (msg), __FILE__, __LINE__ })

/* Panic Function */
void kernel_panic(const char* message, const char* file, int line) __attribute__((noreturn));

/* Assertion Macros */
#define PANIC(msg) kernel_panic(msg, __FILE__, __LINE__)

#define ASSERT(condition) \
    do { \
        if (!(condition)) { \
            kernel_panic("Assertion failed: " #condition, __FILE__, __LINE__); \
        } \
    } while (0)

#endif // ERROR_H
