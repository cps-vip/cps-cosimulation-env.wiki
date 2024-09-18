# Fall 2024
## September
### 09/08 - 09/14
I followed the main instructions on the GitHub page to setup Nix and build the project. Everything went smoothly, and I was able to get simple_gridlabd_example working, along with Neovim LSP through `source .venv/bin/activate.fish`

![image](https://github.com/user-attachments/assets/631223cb-4c44-45c0-9349-842f7461f319)

I found some issues with the example, but since it's an example, I'm guessing it's not too big of an issue. For example, destroy_federate references `broker`, a variable that doesn't exist in it's scope.

```
def destroy_federate(fed):
    h.helicsFederateDisconnect(fed)

    #    status, state = h.helicsFederateGetState(fed)
    #    assert state == 3

    while h.helicsBrokerIsConnected(broker):
        time.sleep(1)

    h.helicsFederateFree(fed)
    h.helicsCloseLibrary()
```

So, I decided to look at what the actual simulation in device_modeling/simulations/run_simulation.py, and indeed it doesn't have this issue.

```
def destroy_federate(fed):
    h.helicsFederateDisconnect(fed)
    h.helicsFederateFree(fed)
    h.helicsCloseLibrary()
```

However, the rest of this file seems unfinished, so I wasn't able to run this simulation.

I also took a look Filippo's and Adam's notebook/branch to get an idea of what the we (the networking sub-subteam) will be working on. To get some more context, I also looked into the difference between Modbus and DNP3.


### 09/15 - 09/21
Since our main focus seems to be on DNP3, I started looking at DNP3 implementations. I noticed the current DNP3 example in Adam's branch uses [pydnp3](https://github.com/ChargePoint/pydnp3), which provides Python bindings for [opendnp3](https://github.com/dnp3/opendnp3). However, opendnp3 reached its end-of-life in 2022, with the Python bindings being even worse (no commits for the past 5 years).

The developers of opendnp3 moved on to a new Rust based implementation, succinctly called [dnp3](https://github.com/stepfunc/dnp3). For this week, I tasked myself with looking into this repo.

I found there are bindings for C, C++, C#, and Java, and support for TCP, TLS, and serial channels for the transport layer. The documentation is available [here](https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/guide), and the examples for the C/C++ bindings are [here](https://github.com/stepfunc/dnp3/tree/main/ffi/bindings/c).

To use the example, first [download the example directory](https://download-directory.github.io/?url=https%3A%2F%2Fgithub.com%2Fstepfunc%2Fdnp3%2Ftree%2Fmain%2Fffi%2Fbindings%2Fc) (whole repo not required). 

```bash
# Navigate to where you downloaded the file
unzip 'stepfunc dnp3 main ffi-bindings_c.zip' -d dnp3_example
rm 'stepfunc dnp3 main ffi-bindings_c.zip'
cd dnp3_example
mkdir build
cd build

# Exporting compile commands allows for proper LSP integration
cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=1 ..
cmake --build .

# At this point, open another terminal in the same directory

# In the first, run this:
./outstation_example tcp
# In the second, run this:
./master_example tcp

# In the terminal running the outstation, try entering 'co' (which stands for counter)
# In the terminal running the master, you should see output that looks like 'Counter 7: Value=1 Flags=0x01 Time=0'
# Enter 'co' again and the value will increment as expected
```

There are also options for serial, tls-self-signed, and tls-ca, but those require some extra config it seems.

If we are going to integrate this into cps-cosimulation-env, it would need to interface with Python, so I also looked into calling C from Python. I'm thinking it would be easiest to write most of the logic in C/C++, then have a few bindings for the devices to call from Python. We will need to flesh out the details on this as a group.