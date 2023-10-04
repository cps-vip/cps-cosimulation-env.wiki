**9/4 - 9/10**
- Followed the GitHub instructions and made the initial setUp in my MacOs (silicon).

**9/11 - 9/17**
- Made small research on Modbus and DNP3.
- Worked on the report for the above topics.
- Watched videos about how helics work.

**9/18 - 9/24**
- There is a new way to update the project.
```
git pull
make
make install
```
- And before running anything use:
```
nix develop
```
- However there is still an issue when running gridlab-d example on my silicon mac
```
(cps-cosim-env) eduroam-128-61-97-111:simple_gridlabd_example philippossophias$ ./run_example.sh
HELICS Version: 3.4.0 (2023-01-19)
Relay: Federate Relay has been registered
Relay: Registered Subscription ---> IEEE_123_feeder_0/currentA
Relay: Registered Subscription ---> IEEE 123_feeder_ 0/currentB
Relay: Registered Subscription ---> IEEE 123_feeder_0/currentC
Relay: Registered Subscription
---> IEEE_123_feeder_0/totalLoad
```

**9/25 - 10/01**
- Made some more research on the protocols and found some usefull links.
- Modbus
   - Master Slave relation protocol
   - Use pip install pymodbus
   - https://www.ni.com/en/shop/seamlessly-connect-to-third-party-devices-and-supervisory-system/the-modbus-protocol-in-depth.html
   - https://pymodbus.readthedocs.io/en/latest/
- DNP3
   - Mostly in station industries.
   - https://pypi.org/project/dnp3-python/
   - https://volttron.readthedocs.io/en/releases-5.x/specifications/dnp3_agent.html

**10/02 - 10/09**
- Worked on midterm presentation.
- In the meeting we split the slides in parts so everyone can work on their own time.
- I need to find time to watch this video about gridlab: https://www.youtube.com/watch?v=mjSraESOtE0
- Had a second meeting on Tuesday for discussing some more research that we did.
- On the slides I talked about:
   - OPP Inheritance
   - Protocols