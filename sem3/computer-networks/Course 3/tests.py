import pyttsx3
engine = pyttsx3.Engine()

rate = engine.getProperty('rate')   # getting details of current speaking rate
print (rate)                        #printing current voice rate
engine.setProperty('rate', 125)     # setting up new voice rate

engine.say("Player 1 was hanged")
engine.runAndWait()


import pyfiglet
result = pyfiglet.figlet_format("Competitive\nHANGMAN")
print(result)