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


