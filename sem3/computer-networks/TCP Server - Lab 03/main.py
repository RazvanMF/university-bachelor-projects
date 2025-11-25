import os
import socket
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.connect(("172.30.114.42", 7777))

print(s.recv(10))
s.send(("Budașu Răzvan-Fabian").encode())
s.close()