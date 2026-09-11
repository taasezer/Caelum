#ifndef SYSCALL_H
#define SYSCALL_H

#include <stdint.h>

/* 
 * Caelum System Call ABI & Stability Guarantees
 *
 * ABI Definition:
 *   - RAX: System Call Number (on entry), Return Value (on exit)
 *   - RDI: Arg 1
 *   - RSI: Arg 2
 *   - RDX: Arg 3
 *   - R10: Arg 4
 *   - R8:  Arg 5
 *   - R9:  Arg 6
 *   - RCX, R11: Destroyed by the 'syscall' instruction. Not preserved.
 *
 * Stability & Extension Guarantees:
 *   1. Existing syscall family base IDs and syscall indices will NEVER change.
 *   2. Extensible structures passed by pointer MUST have 'uint64_t size' as their first member.
 *   3. Deprecated syscalls will return ERR_NOT_SUPPORTED (-ENOSYS) and will not be re-used.
 *   4. Feature presence can be queried dynamically via SYS_FEATURE_CHECK.
 */

/* Syscall Families (Stable IDs) */
#define SYSCALL_FAMILY_PROCESS 0x100
#define SYSCALL_FAMILY_THREAD  0x200
#define SYSCALL_FAMILY_MEMORY  0x300
#define SYSCALL_FAMILY_FS      0x400
#define SYSCALL_FAMILY_DEVICE  0x500
#define SYSCALL_FAMILY_IPC     0x600
#define SYSCALL_FAMILY_NETWORK 0x700
#define SYSCALL_FAMILY_TIME    0x800
#define SYSCALL_FAMILY_SYNC    0x900
#define SYSCALL_FAMILY_SEC     0xA00
#define SYSCALL_FAMILY_SYSINFO 0xB00

/* Specific Syscalls */
#define SYS_EXIT          (SYSCALL_FAMILY_PROCESS | 0x01)
#define SYS_YIELD         (SYSCALL_FAMILY_THREAD  | 0x01)
#define SYS_FEATURE_CHECK (SYSCALL_FAMILY_SYSINFO | 0x01)

#define SYS_IPC_CREATE    (SYSCALL_FAMILY_IPC | 0x01)
#define SYS_IPC_SEND      (SYSCALL_FAMILY_IPC | 0x02)
#define SYS_IPC_RECV      (SYSCALL_FAMILY_IPC | 0x03)

#define SYS_VMO_CREATE    (SYSCALL_FAMILY_MEMORY | 0x01)
#define SYS_VMO_MAP       (SYSCALL_FAMILY_MEMORY | 0x02)
#define SYS_VMM_UNMAP     (SYSCALL_FAMILY_MEMORY | 0x03)

/* Feature Check Categories (for SYS_FEATURE_CHECK) */
#define FEATURE_CATEGORY_SYSCALL_FAMILY 1 /* Arg1: Family Base ID. Returns 1 if supported. */

/* Syscall Parameter Validation */
/* Returns 1 if valid user pointer, 0 if it overlaps kernel space */
int validate_user_ptr(const void* ptr, uint64_t size);

#endif // SYSCALL_H
