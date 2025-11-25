import random
import os

import graph_interface
from test_graph_functionalities import test_functionalities
from graph_interface import Graph


def mainMenu(cap):
    prefixes = {0: "5.txt", 1: "1k.txt", 2: "10k.txt", 3: "100k.txt", 4: "1m.txt", 5: "_random1.txt", 6: "_random2.txt",
                7: "example.txt"}
    print(f"CURRENT FILE: graph{prefixes[cap]}")
    print("----------MAIN MENU----------")
    print("0. CHANGE CURRENT FILE")
    print("1. Get the current number of vertices, and all vertices inside the graph.")
    print("2. Get the current number of edges, and all the edges inside the graph")
    print("3. Check if 2 vertices have an edge that connects them (unidirectional)")
    print("4. Get the in-degree of a vertex, alongside the inbound edges for said vertex")
    print("5. Get the out-degree of a vertex, alongside the outbound edges for said vertex")
    print("6. Modify the cost of an edge")
    print("7. Add a vertex")
    print("8. Add an edge")
    print("9. Remove a vertex")
    print("10. Remove an edge")
    print("11. Create a copy of the current graph")
    print("12. Write the current graph into a text file")
    print("13. TEST MODIFICATION FUNCTIONALITIES FOR CURRENT FILE")
    print("14. Check if a given number is a vertex")
    print("15. Exit")
    print("16. PRINT DICTIONARIES")
    print("17. PRINT GRAPH")

def getParamsFromFile(textfile):
    fin = open(textfile, "rt")
    lines = fin.readlines()
    vrt, edg = int(lines[0].split(" ")[0].strip()), int(lines[0].split(" ")[1].strip())
    lines.remove(lines[0])
    return vrt, edg, lines

if (__name__ == "__main__"):
    prefixes = {0: "5.txt", 1: "1k.txt", 2: "10k.txt", 3: "100k.txt", 4: "1m.txt", 5: "_random1.txt", 6: "_random2.txt",
                7: "example.txt"}
    prefixes_write = {0: "5", 1: "1k", 2: "10k", 3: "100k", 4: "1m", 5: "_random1", 6: "_random2", 7: "example"}

    graph_random1 = graph_interface.RandomGeneration(7, 20)
    graph_interface.writeGraph(graph_random1, "graph_random1.txt")
    graph_random2 = graph_interface.RandomGeneration(6, 40)
    graph_interface.writeGraph(graph_random2, "graph_random2.txt")

    cap = 7
    vertices, edges, params = getParamsFromFile(f"graph{prefixes[cap]}")

    main_graph = Graph(vertices, edges)
    graph_interface.readGraph(main_graph, params)

    copy_graph = Graph(0, 0)

    while True:
        mainMenu(cap)
        userinput = int(input(">"))
        if (userinput == 0):
            print("\nEnter the key for the file you wish to access:"
                  "\n0: graph5.txt\n1: graph1k.txt\n2: graph10k.txt\n"
                  "3: graph100k.txt\n4: graph1m.txt\n5: graph_random1.txt, 6: graph_random2.txt\n7: graphexample.txt")
            desired_file = int(input(">"))
            if (desired_file in range(0, 8)):
                cap = desired_file
                main_graph.destroy()
                vertices, edges, params = getParamsFromFile(f"graph{prefixes[cap]}")
                main_graph.vertices = vertices
                main_graph.edges = edges
                graph_interface.readGraph(main_graph, params)
            print()

        elif (userinput == 1):
            print("Do you also want to see all the vertices inside? (Y/N)")
            req = input(">")

            print("\nNumber of vertices: ", main_graph.getVertices()[0])
            if (req.lower() == "y"):
                print(sorted(main_graph.getVertices()[1]))
            print()

        elif (userinput == 2):
            print("Do you also want to see all the edges inside? (Y/N)")
            req = input(">")

            print("\nNumber of edges: ", main_graph.getEdges()[0])
            if (req.lower() == "y"):
                print(sorted(main_graph.getEdges()[1]))
            print()

        elif (userinput == 3):
            vrt1 = int(input("Enter vertex 1: "))
            vrt2 = int(input("Enter vertex 2: "))
            print(f"The edge {(vrt1, vrt2)} exists, and it has a cost of {main_graph.infoEdge((vrt1, vrt2))}"
                  if main_graph.isEdge((vrt1, vrt2)) else f"The edge {(vrt1, vrt2)} does not exist")
            print()

        elif (userinput == 4):
            vertex = int(input("Enter the vertex: "))
            if (vertex in main_graph.getVertices()[1]):
                print(f"In-degree for {vertex}: {main_graph.getInbounds(vertex)[0]}")
            print("Do you also want to see all the inbound edges of the vertex? (Y/N)")
            req = input(">")
            if (req.lower() == "y"):
                print(f"Inbound edges for {vertex}: {main_graph.getInboundEdges(vertex)}")
            print()

        elif (userinput == 5):
            vertex = int(input("Enter the vertex: "))
            if (vertex in main_graph.getVertices()[1]):
                print(f"Out-degree for {vertex}: {main_graph.getOutbounds(vertex)[0]}")
            print("Do you also want to see all the outbound edges of the vertex? (Y/N)")
            req = input(">")
            if (req.lower() == "y"):
                print(f"Outbound edges for {vertex}: {main_graph.getOutboundEdges(vertex)}")
            print()

        elif (userinput == 6):
            vrt1 = int(input("Enter vertex 1: "))
            vrt2 = int(input("Enter vertex 2: "))
            if (main_graph.isEdge((vrt1, vrt2))):
                new_cost = int(input("Enter the new cost: "))
                main_graph.modifyEdge((vrt1, vrt2), new_cost)
            else:
                print("This is not an edge inside the graph")
            print()

        elif (userinput == 7):
            vertex = int(input("Enter the new vertex: "))
            if (main_graph.isVertex(vertex)):
                print("This vertex is already inside the graph")
            else:
                main_graph.addVertex(vertex)
            print()

        elif (userinput == 8):
            vrt1 = int(input("Enter vertex 1: "))
            vrt2 = int(input("Enter vertex 2: "))
            cost = int(input("Enter the cost: "))
            if (main_graph.isVertex(vrt1) and main_graph.isVertex(vrt2)):
                edge = (vrt1, vrt2)
                if (not main_graph.isEdge(edge)):
                    main_graph.addEdge(edge, cost)
                else:
                    print("Edge already exists")
            else:
                print("Not all given vertices are inside the graph")
            print()

        elif (userinput == 9):
            vertex = int(input("Enter the vertex you want to delete: "))
            if (main_graph.isVertex(vertex)):
                main_graph.removeVertex(vertex)
            else:
                print("This vertex is not in the graph")
            print()

        elif (userinput == 10):
            vrt1 = int(input("Enter vertex 1: "))
            vrt2 = int(input("Enter vertex 2: "))
            edge = (vrt1, vrt2)
            if (main_graph.isEdge(edge)):
                main_graph.removeEdge(edge)
            else:
                print("This edge is not in the graph")
            print()

        elif (userinput == 11):
            copy_graph = main_graph.returnCopy()
            graph_interface.writeGraph(copy_graph, f"graph{prefixes_write[cap]}_copy.txt")
            print("Graph copied successfully")

        elif (userinput == 12):
            graph_interface.writeGraph(main_graph, f"graph{prefixes_write[cap]}_modify.txt")
            print()

        elif (userinput == 13):
            test_functionalities(f"graph{prefixes[cap]}")

        elif (userinput == 14):
            vertex = int(input("Enter the vertex: "))
            if (main_graph.isVertex(vertex)):
                print(f"Vertex {vertex} exists inside the graph.")
            else:
                print(f"Vertex {vertex} does not exist inside the graph.")

        elif (userinput == 15):
            break

        elif (userinput == 16):
            main_graph.NEW_PRINTDICTIONARIES()

        elif (userinput == 17):
            main_graph.printGraph()

    #os.rename("graph_random1.txt", "random_graph1.txt")
    #os.rename("graph_random2.txt", "random_graph2.txt")







