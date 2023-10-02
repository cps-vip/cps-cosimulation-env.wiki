# Week 2: 8/27- 9/2

-Sub Team meeting has been finalized for Mondays @  7 p.m.
We were introduced to Github and the instructions for setting up our devices to work on the project located in a Read.me file on git. 

# Week 3: 9/3-9/9

### Substations: Basic Principles

Voltage Transformer/Current Transformer: measures voltage and currents in substation. Also passes info to relay to determine if fault condition is present.

Fault Condition: Irregular patterns that indicate substation should stop

Merging Units: Converts voltage measurement into digital form that gets passed onto IEC 61850 and protection system

IEC 61850: communication protocol for handling digital info inside a substation


Disconnector: Mechanical switch inside substation
- allows circuit breakers to be isolated 
-Cannot break load current and fault current??

Circuit Breaker- Has job of breaking load current and fault current. Has critical role in protection system of the substation.

Transformer: performs function of "step up" and "step down" of voltage.
-Contains Buckhold Relay which detects failure in transformer. 

Relay House: monitors voltage and current to see if there's a fault. If fault is present it sends a message to circuit breaker. 
-Contains a battery that powers equipment if there's an outage. 

Protection System of Substation: Protects grid from faults and responds if faults are presents
-Made up of (VT/CT, Disconnectors, Circuit Breakers, Relay)

Surge Arrester: Protects transformer and other components of substation from high frequency surges such as lightning strikes.

# Week 4: 9/10-9/16

9/11- Group Meeting Notes

Go through HELICS tutorials

Continue research on substation & network protocols

Share research: videos/docs when you find it useful/appropriate

Will primarily use Python over C++


# Week 5: 9/17 -9/23

# Week 6: 9/24-9/30

Successfully finished setting up the nix develop environments along with building HELICS and Gridlab-D

# Week 7: 10/1-10/7