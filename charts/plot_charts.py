import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

# Chart 1
q1 = pd.read_csv("q1.tsv", sep="\t",
                 names=["item", "area", "value", "rn"])

crops = q1["item"].unique()

fig, axes = plt.subplots(1, len(crops), figsize=(15, 5))

for ax, c in zip(axes, crops):
    d = q1[q1.item == c].sort_values("value")
    ax.barh(d["area"], d["value"] / 1e6)
    ax.set_title(f"{c}: top 10 producers")
    ax.set_xlabel("Million tonnes")

plt.tight_layout()
plt.savefig("chart1_top_producers.png", dpi=150)
plt.close()

# Chart 2
q2 = pd.read_csv("q2_v2.tsv", sep="\t",
                 names=["year", "item", "india", "world"])

for c in q2["item"].unique():
    d = q2[q2.item == c]

    plt.figure(figsize=(8, 4.5))
    plt.plot(d["year"], d["india"], label="India")
    plt.plot(d["year"], d["world"], label="World")

    plt.title(f"Yield of {c}: India vs world")
    plt.xlabel("Year")
    plt.ylabel("t/ha")

    plt.legend()

    plt.tight_layout()
    plt.savefig(
        f"chart2_yield_{c.split()[0].lower()}.png",
        dpi=150
    )
    plt.close()

# Chart 3
import textwrap
q3 = pd.read_csv("q3.tsv", sep="\t", names=["item", "start", "end", "cagr"])
q3["item"] = q3["item"].apply(lambda s: textwrap.fill(s, 30))
q3 = q3.sort_values("cagr")
plt.figure(figsize=(9, 7)); plt.barh(q3["item"], q3["cagr"] * 100)
plt.xlabel("Compound annual growth, %")
plt.title("Fastest growing crops, last 20 years", loc="left")
plt.tight_layout(); plt.savefig("chart3_growth.png", dpi=150); plt.close()

# Chart 4
pts = pd.read_csv(
    "q5_points_v2.tsv",
    sep="\t",
    names=["area", "ha", "yield"]
)

plt.figure(figsize=(7, 5))
plt.scatter(pts["ha"], pts["yield"], s=12)
plt.xscale("log")

plt.xlabel("Area harvested (ha, log scale)")
plt.ylabel("Yield (t/ha)")
plt.title("Rice: yield vs area harvested, latest year")

plt.tight_layout()
plt.savefig("chart4_scatter.png", dpi=150)
plt.close()

# Chart 5
times = {
    "MR-a sample": 43.389,
    "MR-a x30": 41.544,
    "MR-a full": 38.350,
    "MR-b sample": 33.832,
    "MR-b x30": 38.495,
    "MR-b full": 36.503
}

plt.figure(figsize=(8, 4.5))
plt.bar(list(times), list(times.values()))

plt.ylabel("Seconds")
plt.xticks(rotation=30)

plt.title("MapReduce run time vs data size")

plt.tight_layout()
plt.savefig("chart5_runtime.png", dpi=150)
plt.close()

print("charts written")
