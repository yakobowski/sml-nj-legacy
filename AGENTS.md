# Agent Instructions

## Compiling the SML/NJ Compiler

To build the compiler from the source in this repository, follow these steps in order.

1.  **Bootstrap the compiler:**
    ```bash
    config/install.sh
    ```
    This script downloads and installs a pre-built version of the compiler that is used to build the new one.

2.  **Build the new compiler from source:**
    ```bash
    cd base/system
    ./cmb-make ../../bin/sml
    ```
    This command compiles the compiler source code. It must be run from the `base/system` directory.

3.  **Create the new heap image:**
    ```bash
    ./makeml
    ```
    This command, also run from `base/system`, creates the new compiler heap image.

4.  **Install the new compiler:**
    ```bash
    ./installml -clean
    ```
    This command installs the newly built compiler.

5.  **Rebuild libraries with the new compiler:**
    ```bash
    cd ../..
    config/install.sh
    ```
    This final step rebuilds the libraries using the new compiler.

After these steps, the new compiler will be available at `bin/sml`.
