import random
import graph_interface
from graph_interface import Graph


def test_functionalities(textfile):
    fin = open(textfile, "rt")
    lines = fin.readlines()
    vrt, edg = int(lines[0].split(" ")[0].strip()), int(lines[0].split(" ")[1].strip())
    lines.remove(lines[0])

    # get new graph
    test_graph = Graph(vrt, edg)
    graph_interface.readGraph(test_graph, lines)
    print(f"Read graph from file - valid (Read from {textfile})")

    # copy graph
    copy_graph = test_graph.returnCopy()

    # modify edge of graph
    test_edge = random.choice(test_graph.getEdges()[1])
    new_cost = random.randint(0, 1000)
    old_cost = test_graph.infoEdge(test_edge)
    test_graph.modifyEdge(test_edge, new_cost)
    assert(test_graph.infoEdge(test_edge) == new_cost)
    print(f"Modify edge - valid (Modified edge's {test_edge} initial value of {old_cost} to {new_cost})")

    # add new vertex
    new_vertex = max(test_graph.getVertices()[1]) + 1
    old_size = test_graph.getVertices()[0]
    test_graph.addVertex(new_vertex)
    new_size = test_graph.getVertices()[0]
    assert(new_size == old_size + 1)
    assert(test_graph.isVertex(new_vertex) == True)
    print(f"Add vertex - valid (Added vertex {new_vertex} to the list)")

    # remove vertex
    vertex_remove = random.choice(test_graph.getVertices()[1])
    old_size = test_graph.getVertices()[0]
    test_graph.removeVertex(vertex_remove)
    new_size = test_graph.getVertices()[0]
    assert(new_size == old_size - 1)
    assert(test_graph.isVertex(vertex_remove) == False)
    print(f"Remove vertex - valid (Removed vertex {vertex_remove} from the list)")

    # add edge
    vertex_1 = random.choice(test_graph.getVertices()[1])
    vertex_2 = random.choice(test_graph.getVertices()[1])
    while (test_graph.isEdge((vertex_1, vertex_2))):
        vertex_1 = random.choice(test_graph.getVertices()[1])
        vertex_2 = random.choice(test_graph.getVertices()[1])
    cost = random.randint(0, 1000)

    old_edge_size = test_graph.getEdges()[0]
    test_graph.addEdge((vertex_1, vertex_2), cost)
    new_edge_size = test_graph.getEdges()[0]
    assert(new_edge_size == old_edge_size + 1)
    assert(test_graph.isEdge((vertex_1, vertex_2)) == True)
    print(f"Add edge - valid (Added edge {(vertex_1, vertex_2)} to the list)")

    # remove edge
    edge = random.choice(test_graph.getEdges()[1])
    old_edge_size = test_graph.getEdges()[0]
    test_graph.removeEdge(edge)
    new_edge_size = test_graph.getEdges()[0]
    assert(new_edge_size == old_edge_size - 1)
    assert(test_graph.isEdge(edge) == False)
    print(f"Remove edge - valid, (Removed edge {edge} from the list)")

    # check if copy is unchanged
    vertex_remove = random.choice(test_graph.getVertices()[1])
    test_graph.removeVertex(vertex_remove)
    assert(copy_graph.getVertices()[0] != test_graph.getVertices()[0])
    assert(sorted(copy_graph.getVertices()[1]) != sorted(test_graph.getVertices()[1]))

    edge = random.choice(test_graph.getEdges()[1])
    test_graph.removeEdge(edge)
    assert(copy_graph.getEdges()[0] != test_graph.getEdges()[0])
    assert(sorted(copy_graph.getEdges()[1]) != sorted(test_graph.getEdges()[1]))
    print(f"Untouched copy - valid (Removed vertex {vertex_remove} and edge {edge} from the test graph)")

    graph_interface.writeGraph(test_graph, textfile[:-4] + "_test.txt")

    suffix = "_test.txt"
    print(f"Writing graph to file - valid (Wrote to {textfile[:-4]+suffix})")
    print()