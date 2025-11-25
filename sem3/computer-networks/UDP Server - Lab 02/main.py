#import socket

#s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
#s.bind(("192.168.244.209", 3489))

#while (True):
#    buff, addr = s.recvfrom(128)
#    print(buff)

import socket
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.bind(("192.168.244.209", 1234))
s.listen(5)
cs, addr = s.accept()
b = cs.recv(128)
print(b)
cs.send("Hello")
cs.close()
