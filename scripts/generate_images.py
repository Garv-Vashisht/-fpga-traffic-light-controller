import matplotlib.pyplot as plt
import pandas as pd
import networkx as nx
import os

os.makedirs("images", exist_ok=True)
os.makedirs("waveforms", exist_ok=True)

# ==========================================
# FSM DIAGRAM
# ==========================================

G = nx.DiGraph()

G.add_edge("NS Green", "NS Yellow")
G.add_edge("NS Yellow", "EW Green")
G.add_edge("EW Green", "EW Yellow")
G.add_edge("EW Yellow", "NS Green")

plt.figure(figsize=(8,6))
nx.draw(
    G,
    with_labels=True,
    node_size=3000
)

plt.title("Traffic Light FSM")

plt.savefig("images/fsm_diagram.png")
plt.close()

# ==========================================
# ARCHITECTURE DIAGRAM
# ==========================================

fig, ax = plt.subplots(figsize=(10,3))

ax.axis("off")

ax.text(
    0.1,
    0.5,
    "Clock",
    bbox=dict(boxstyle="round")
)

ax.text(
    0.35,
    0.5,
    "Clock Divider",
    bbox=dict(boxstyle="round")
)

ax.text(
    0.60,
    0.5,
    "FSM",
    bbox=dict(boxstyle="round")
)

ax.text(
    0.85,
    0.5,
    "Traffic Lights",
    bbox=dict(boxstyle="round")
)

plt.savefig("images/architecture.png")
plt.close()

# ==========================================
# STATE TABLE
# ==========================================

df = pd.DataFrame({
    "Current State":[
        "NS Green",
        "NS Yellow",
        "EW Green",
        "EW Yellow"
    ],
    "Next State":[
        "NS Yellow",
        "EW Green",
        "EW Yellow",
        "NS Green"
    ]
})

fig, ax = plt.subplots(figsize=(8,3))

ax.axis("off")

table = ax.table(
    cellText=df.values,
    colLabels=df.columns,
    loc="center"
)

table.scale(1,2)

plt.savefig("images/state_table.png")
plt.close()

# ==========================================
# WAVEFORM IMAGE
# ==========================================

time = [0,1,2,3,4,5,6,7]

ns_green = [1,1,1,1,0,0,0,0]
ns_yellow = [0,0,0,0,1,0,0,0]
ew_green = [0,0,0,0,0,1,1,1]

plt.figure(figsize=(10,4))

plt.step(time,ns_green,label="NS Green")
plt.step(time,ns_yellow,label="NS Yellow")
plt.step(time,ew_green,label="EW Green")

plt.legend()

plt.grid()

plt.title("Traffic Controller Waveform")

plt.savefig("waveforms/waveform.png")
plt.close()

print("Images Generated Successfully")