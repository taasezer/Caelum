# Reproducible Build Environment

This document establishes the mechanisms and rules required to guarantee bit-for-bit reproducible builds for the Caelum platform. These mechanisms ensure that compiling a specific Git commit yields an identical artifact across any host machine or point in time, securing the supply chain as mandated by `THREAT_MODEL.md`.

## 1. Build Isolation

- **Mechanism:** OCI-compliant Containerization (e.g., Docker/Podman).
- **Rule:** The official build environment is defined by a container image whose base filesystem and installed packages are cryptographically pinned via SHA256 digest (not a mutable tag like `:latest`).
- **Rationale:** Containerization entirely abstracts the host operating system, ensuring that variations in host libraries, environment variables, and filesystem structures cannot influence the compilation process.

## 2. Toolchain and Dependency Pinning

### Pinned Toolchains
- The compiler toolchain (LLVM/Clang/rustc, as selected in Phase 8) is installed within the isolated OCI container. 
- The exact version of the toolchain must be pinned in the container definition. Upgrading the toolchain requires a deliberate commit to the repository modifying the pinned container digest.

### Dependency Versions
- As dictated by `SOURCE_GOVERNANCE.md`, all third-party dependencies must be vendored into `third_party/` or strictly locked using a cryptographic lockfile (e.g., `Cargo.lock` if Rust is utilized). 
- Network-based dynamic dependency resolution during the build process is strictly forbidden.

## 3. Deterministic Build Rules

To eliminate implicit entropy from the compilation process, the following compiler and linker flags are mandatory for all Caelum targets:

### Compiler Flags (Clang / LLVM)
- **Host Path Elimination:** `-ffile-prefix-map=$(pwd)=/caelum_build` ensures that debug symbols and panic handlers do not contain the local developer's filesystem path.
- **Timestamp Elimination:** `-Wno-builtin-macro-redefined -U__DATE__ -U__TIME__ -U__TIMESTAMP__`. The use of time-based macros in source code is strictly forbidden. Any code relying on them will fail to compile under strict linting rules.
- **Environment Isolation:** `-fno-guess-branch-probability`.

### Linker Flags (LLD)
- **Deterministic Linking:** LLD links deterministically by default.
- **Build ID:** `--build-id=sha1` must be used to generate a reproducible cryptographic identifier for the binary, rather than a UUID which introduces entropy.

## 4. Build Metadata and Source Provenance

- **Separation of Metadata:** Build metadata (e.g., compilation time, CI runner ID, host OS) must **never** be compiled directly into the kernel or userspace binaries, as this destroys reproducibility.
- **Provenance Files:** Metadata must be exported as a sidecar JSON file (e.g., `caelum-kernel-x86_64.provenance.json`) adhering to standard Software Bill of Materials (SBoM) formats.
- **Version Injection:** If the Git commit hash must be embedded into the binary for `caelum version` reporting, it must be injected cleanly via a single, strictly controlled generated source file or linker flag, avoiding any other environmental variables.

## 5. Artifact Hashes

- All official builds must emit a SHA256 hash of the generated raw binaries, ELF files, and SBoM documents immediately upon completion of the link step.
- These hashes serve as the mathematical verification that a local developer's build perfectly matches the audited CI build.

## 6. Validation Categories

To obey Phase Scope Lock and prevent premature implementation claims, validation of this environment is strictly categorized:

- **Documented Capability:** The LLVM compiler flags (`-ffile-prefix-map`, `-U__DATE__`) are documented capabilities of the Clang toolchain designed specifically for reproducible builds.
- **Theoretical Validation:** Using an OCI container pinned by SHA256 mathematically prevents host-environment contamination (e.g., a developer having a different `/usr/include` state).
- **Actual Execution/Testing:** *Not Yet Implemented.* Because Phase 9 strictly precedes any source code implementation, actual execution of a reproducible kernel build is impossible at this stage. Real-world verification will occur in the tooling or continuous integration phases.
