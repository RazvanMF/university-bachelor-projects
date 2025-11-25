import copy
import random

class Graph:
    def __init__(self, vrt, edg):
        self.vertices = vrt
        self.edges = edg
        self.out_vrt = dict()
        self.in_vrt = dict()
        self.edgesandcosts = dict()

    def getVertices(self):
        return [len(self.out_vrt), list(self.out_vrt.keys())]

    def getEdges(self):
        return [len(self.edgesandcosts), list(self.edgesandcosts.keys())]

    def addVertex(self, vrt):
        if (vrt not in self.out_vrt or vrt not in self.in_vrt):
            self.out_vrt[vrt] = list()
            self.in_vrt[vrt] = list()
            self.vertices += 1

    def addEdge(self, edge: tuple, cost: int):
        if (edge not in self.edgesandcosts and edge[0] in self.out_vrt and edge[1] in self.out_vrt):
            self.edgesandcosts[edge] = cost
            self.in_vrt[edge[1]].append(edge[0])
            self.out_vrt[edge[0]].append(edge[1])
            self.edges += 1

    def isVertex(self, vrt):
        return (vrt in self.in_vrt) or (vrt in self.out_vrt)

    def isEdge(self, edg):
        return edg in self.edgesandcosts

    def modifyEdge(self, edg, new_cost):
        if edg in self.edgesandcosts:
            self.edgesandcosts[edg] = new_cost

    def infoEdge(self, edg):
        return self.edgesandcosts[edg]

    def removeVertex(self, vrt):
        if (vrt in self.in_vrt or vrt in self.out_vrt):
            for key in self.in_vrt:
                if (vrt in self.in_vrt[key]):
                    self.in_vrt[key].remove(vrt)
            self.in_vrt.pop(vrt)
            for key in self.out_vrt:
                if (vrt in self.out_vrt[key]):
                    self.out_vrt[key].remove(vrt)
            self.out_vrt.pop(vrt)
            self.vertices -= 1

            edge_removal = []
            for edge in self.edgesandcosts:
                if edge[0] == vrt or edge[1] == vrt:
                    edge_removal.append(edge)
            for rmv in edge_removal:
                self.edgesandcosts.pop(rmv)
                self.edges -= 1

    def removeEdge(self, edg):
        if (edg in self.edgesandcosts):
            self.edgesandcosts.pop(edg)
            self.out_vrt[edg[0]].remove(edg[1])
            self.in_vrt[edg[1]].remove(edg[0])
            self.edges -= 1

    def getInbounds(self, vrt):
        return [len(self.in_vrt[vrt]), self.in_vrt[vrt]]

    def getOutbounds(self, vrt):
        return [len(self.out_vrt[vrt]), self.out_vrt[vrt]]

    def getInboundEdges(self, vrt):
        req = []
        for edge in self.edgesandcosts:
            if (edge[1] == vrt):
                req.append(edge)
        return req

    def getOutboundEdges(self, vrt):
        req = []
        for edge in self.edgesandcosts:
            if (edge[0] == vrt):
                req.append(edge)
        return req

    def printGraph(self):
        print(len(self.out_vrt), len(self.edgesandcosts))
        for vertex in self.out_vrt:
            if self.out_vrt[vertex] == []:
                print(vertex, -1)
            else:
                for neighbors in self.out_vrt[vertex]:
                    print(vertex, neighbors, self.edgesandcosts[(vertex, neighbors)])

        # for missing in range(0, max(self.out_vrt)):
        #     if (missing not in self.out_vrt or missing not in self.in_vrt):
        #         print(missing, "NULL")

    def returnCopy(self):
        return copy.deepcopy(self)

    def destroy(self):
        self.vertices = 0
        self.edges = 0
        self.out_vrt.clear()
        self.in_vrt.clear()
        self.edgesandcosts.clear()

    def NEW_PRINTDICTIONARIES(self):
        print("vertex_out dictionary:")
        for key in sorted(self.out_vrt):
            print(" ", key, ":", self.out_vrt[key])
        print()

        print("vertex_in dictionary:")
        for key in sorted(self.in_vrt):
            print(" ", key, ":", self.in_vrt[key])
        print()

        print("edges dictionary:")
        for edge in sorted(self.edgesandcosts):
            print(" ", edge, ":", self.edgesandcosts[edge])
        print()

def readGraph(graph, params):
    for line in params:
        tokens = line.split(" ")

        if (len(tokens) == 2):
            vertex = int(tokens[0].strip())
            graph.addVertex(vertex)
        elif(len(tokens) == 3):
            outvrt, invrt, cost = int(tokens[0].strip()), int(tokens[1].strip()), int(tokens[2].strip())
            edge = (outvrt, invrt)

            graph.addVertex(outvrt)
            graph.addVertex(invrt)
            graph.addEdge(edge, cost)

def writeGraph(graph, textfile):
    fout = open(textfile, "wt")
    fout.write(f"{len(graph.out_vrt)} {len(graph.edgesandcosts)}\n")
    for key in graph.out_vrt:
        if (len(graph.out_vrt[key]) == 0):
            fout.write(f"{key} -1\n")
        else:
            for neighbor in graph.out_vrt[key]:
                fout.write(f"{key} {neighbor} {graph.edgesandcosts[(key, neighbor)]}\n")

    # for missing in range(0, max(graph.out_vrt)):
    #     if (missing not in graph.out_vrt or missing not in graph.in_vrt):
    #         fout.write(f"{missing} NULL\n")

def RandomGeneration(vrt_nr, edg_nr):
    graph = Graph(vrt_nr, edg_nr)

    # Vertex generation
    for i in range(vrt_nr):
        graph.addVertex(i)

    all_possible_edges = []
    for vrt1 in range(vrt_nr):
        for vrt2 in range(vrt_nr):
            all_possible_edges.append((vrt1, vrt2))

    # Edge generation
    for i in range(edg_nr):
        if (len(all_possible_edges) == 0):
            break
        edge = random.choice(all_possible_edges)
        all_possible_edges.remove(edge)
        cost = random.randint(1, 100)
        graph.addEdge(edge, cost)

    return graph

