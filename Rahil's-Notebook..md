# Entry 1 - 9/21/2023<br>

Today, I mainly spent in understanding the GridLAB-D model<br>

Understanding the GridLAB-D model:


1. GridLab-D has its own clock. Each of its simulation steps is time-synchronized. Flow, Residential, etc...
2. There are 3 main things in GridLabD - Clock, modules, and objects. 

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/d3bd1189-858d-4053-a5dd-45d583eb5740)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/2fce0b9d-aebc-4214-a4c7-47f5ba7cf827)

1. Each line in GridLab-D has different objects. This has information like: If they are underground, or overground. It takes care of the physics as well. 
2. This is why it is written in an object-oriented programming language (C++). All of these objects work together in a co-simulation while being time-synchronized as well. 
3. Objects provide tremendous modularity as well. It makes the code to easy to edit, as well as deal with. 

<img width="452" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/3861e007-ffae-4e54-beae-9745c28c5fd8">

1. You can have Direct objects, and you can have supporting objects
   - Examples of Direct objects: A load, a node, an overhead line, etc...
   - Examples of supporting objects: A line configuration. 
2. Supporting objects complete the definition of other objects. 
   - Example: We need a line configuration object in order to complete a line. If we don't use a line spacing 
   object as a supporting object, we might run into several errors. 

<img width="452" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/cc2a3d39-e0bc-4c91-964b-cbdbbf1f142e">

1. Child objects cannot exist without a parent object. 

Citation: 
YouTube. (2017). YouTube. Retrieved October 4, 2023, from https://www.youtube.com/watch?v=_B0q_Fj0A_E

# Entry 2 - 9/28/2023<br>

While using the cps-cosimulation-env README file, I found it important to understand the workings of the NIX package manager, since we use it. Hence, here is the research that I did:
 





