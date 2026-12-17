# DEMO Diagram

The **DEMO Diagram** (Design & Engineering Methodology for Organizations — Organization Construction Diagram) models enterprise actor roles, transactions, facts banks, links, and the organizational scope of interest.

![DEMO Diagram Procurement Process example](../images/notation-demo.png)

## Palette and Key Elements

| Group | Palette Tools | Key Properties |
| --- | --- | --- |
| **Actors** | **Internal Actor**, **Composite Actor** | **ID** (for example, `A1`, `CA1`) and **Name** (role label such as `buyer`). |
| **Transactions** | **Transaction**, **Composite Transaction**, **Multiple Transaction**, **Multiple Composite Transaction** | **ID** (for example, `T1`), **Type** (`Ontological`, `Informational`, `Documental`, `Material`), and **Product Kind**. |
| **Facts** | **Facts** | **ID** and **Name** for shared production fact banks. |
| **Links** | **Initiator Link**, **Executor Link**, **Access Link**, **Waiting Link** | Connect actors, transactions, and facts to define who initiates, executes, inspects, or waits on each transaction. |
| **Boundary** | **Scope of interest** | **Name**; encloses the internal actors and transactions belonging to the organization under study. |

## Modeling Tips

- Place internal actors and transactions inside a **Scope of interest** frame, and keep external **Composite Actor** roles outside the frame.
- Use **Initiator Link** and **Executor Link** to distinguish the actor role that requests a transaction from the actor role responsible for completing it (marked with the filled diamond).
- Use **Working with Diagrams** tools (waypoints, drag snapping, colors, **Show/Hide Elements**, and PNG/SVG/PDF export) to keep large construction diagrams clear; see [Working with Diagrams](../working-with-diagrams.md) and [Saving and Exporting](../saving-and-exporting.md).

## Built-In Examples

Open an example directly inside OpenPonk, or select **DEMO Diagram** under **Quick Start** in **OpenPonk Project Browser**:

- [Open Car Rental](openponk://template/OPDemoPlugin/Car%20Rental) — Complete car-rental organization with internal and composite actors, transactions, facts, and links.
- [Open Procurement Process](openponk://template/OPDemoPlugin/Procurement%20Process) — Compact purchasing department scope with buyer, warehouse clerk, supplier, and multiple/composite transactions.
