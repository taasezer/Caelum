# Threat Model

This document defines the security threat model, boundaries, assets, and properties for the Caelum platform. It explicitly defines what must be protected and from whom, strictly independent of the underlying implementation mechanisms (e.g., microkernels, capabilities, or MAC).

## Assets
The following components and state are considered critical assets requiring protection:

- **Kernel Code Integrity:** The executable code of the core resource manager. It must not be modified after initialization.
- **Kernel State Confidentiality & Integrity:** The internal data structures (e.g., scheduling queues, isolation metadata). Untrusted domains must not read or corrupt this state.
- **Process Memory Confidentiality & Integrity:** The memory assigned to an execution domain must be completely inaccessible to unauthorized domains.
- **Authorization State:** The abstract representation of privilege. An entity must not be able to forge, spoof, or improperly escalate its authorization.
- **Hardware Peripherals:** Physical devices must only be manipulated by authorized entities to prevent side-channel attacks or memory corruption against other assets.

## Adversaries
The system is designed to defend against the following realistic adversary classes:

- **Malicious Userspace Applications:** Code executing without special privileges attempting to crash the system, access unauthorized memory, or escalate privileges.
- **Compromised Services / Runtimes:** Legitimate, highly-authorized execution domains (e.g., compatibility layers or system services) that have been hijacked via software vulnerabilities.
- **Compromised or Malicious Drivers:** Hardware interaction code that attempts to bypass isolation to access unrelated system memory or state.
- **Malicious Local Users:** Human or automated actors with local execution access attempting to bypass isolation.

*(Note: Protection against physically sophisticated attackers—e.g., decapping chips or replacing RAM—is explicitly outside the current scope. Remote attackers are mitigated by future network stack boundaries, which rely on the local isolation primitives defined here.)*

## Trust Boundaries
A trust boundary exists wherever data or control passes between entities with different levels of authorization. 
- **Execution Domain ↔ Kernel:** The boundary between untrusted code and the highly-trusted core resource manager.
- **Execution Domain ↔ Execution Domain:** The boundary isolating two independent workloads.
- **Hardware / Device ↔ Kernel:** The boundary between physical hardware (which may generate asynchronous interrupts or memory access) and the core system state.
- **Runtime ↔ Application:** The boundary between a trusted compatibility runtime and the untrusted application it hosts.

## Attack Surface
The following interfaces represent potential vectors for attack:

- **System Calls / IPC Entry Points:** (Required) The primary mechanism for an execution domain to request services or communicate.
- **Memory Management Interfaces:** (Required) Interfaces used to request, map, or yield memory.
- **Device and Interrupt Interfaces:** (Required) Mechanisms for handling asynchronous hardware events.
- **Executable Loading:** (Required) The process of bootstrapping a new execution domain.
- **Observability / Debugging Interfaces:** (Required) Mechanisms used to inspect system state, which could be abused to bypass confidentiality if unprotected.

## Threats

### Threat 1: Cross-Domain Memory Disclosure
- **Attacker:** Malicious Userspace Application.
- **Target:** Process Memory Confidentiality.
- **Preconditions:** The attacker has arbitrary code execution within its own isolated domain.
- **Attack Vector:** The attacker attempts to read memory addresses outside its explicitly granted memory mappings.
- **Security Impact:** Leakage of sensitive data (e.g., cryptographic keys) from another domain.
- **Required Security Property:** Isolation and controlled resource access.
- **Validation Method:** Automated memory isolation tests proving that out-of-bounds reads deterministically trigger a fault.

### Threat 2: Unauthorized Privilege Escalation
- **Attacker:** Malicious Local User / Application.
- **Target:** Authorization State and Kernel Integrity.
- **Preconditions:** The attacker interacts with kernel service endpoints or IPC interfaces.
- **Attack Vector:** The attacker sends malformed requests or exploits logic bugs in the authorization evaluation interface to gain control over resources not explicitly granted.
- **Security Impact:** The attacker gains complete control of the system.
- **Required Security Property:** Authorization unbypassability and least privilege.
- **Validation Method:** Fuzzing the entry points and formal modeling of the authorization state machine.

### Threat 3: Driver-Initiated Memory Corruption
- **Attacker:** Compromised Driver.
- **Target:** Kernel State Integrity.
- **Preconditions:** A vulnerability exists in the driver handling a specific hardware peripheral.
- **Attack Vector:** The driver uses its authorization (or hardware DMA) to overwrite critical kernel memory structures.
- **Security Impact:** Complete system compromise or denial of service.
- **Required Security Property:** Fault containment and strict boundary isolation of driver operations.
- **Validation Method:** Fault injection in driver code to prove the core system remains resilient.

## Security Properties
The system architecture must satisfy the following abstract properties:

- **Isolation:** Execution domains must not be able to interact with each other or the kernel except through explicitly defined communication channels.
- **Least Privilege:** An execution domain must only possess the minimal authorization required to perform its function.
- **Unbypassable Authorization:** Every request to access an asset or cross a trust boundary must be validated against the system's security policy.
- **Fault Containment:** A crash, compromise, or resource exhaustion in one execution domain (including drivers and runtimes) must not compromise the integrity or availability of the core kernel or unrelated domains.

## Failure Model
The platform distinguishes between:
- **Malicious Behavior:** Intentional exploitation requiring strict security enforcement.
- **Accidental Failure / Software Bugs:** Logic errors (e.g., null pointer dereferences) requiring fault containment and safe domain termination without bringing down the system.
- **Resource Exhaustion:** Accidental or intentional denial-of-service attempts requiring proactive resource accounting and preemption.
- **Hardware Faults:** Transient errors (e.g., bit flips) requiring robust recovery mechanisms. Defending against malicious hardware logic is a Research Topic.

## Security Assumptions
- **Firmware Integrity (Assumption):** It is assumed that the boot environment and firmware (e.g., UEFI) correctly bootstrap the kernel and have not been compromised prior to kernel initialization.
- **Hardware Correctness (Assumption):** The CPU properly implements its documented isolation primitives (e.g., MMU enforcement, privilege boundaries).
