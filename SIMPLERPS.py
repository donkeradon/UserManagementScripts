
#ROCK paper Scisor Mockup 

#Intro: RPS game that saves player data into a file. player data consists of playername and ID, as well as move statistics for R,P and S
#       respectively. Game plays based on player move statistics where the determined move is given by the % of times it was played


import sys, os, string, io


filepath = "C:\Users\AlexandreAlves\OneDrive - DGPC\Desktop\CODE" #pode ter q ser mudado based on th PC its ran on
filename = "RPSsavefile.txt"


#playerSavefileStructure: playername$value$value$value$value  where $ is the delimiter for the variables. loading the
#                         loading the variables will require this delimiter to know what is what!

class Player:
    
    def pname():
        print("insert your player name:")
        return(input+'$')
    name = pname()
    #Add statistics after file creation!
   


def load(file):
    #checks if file exists, if not prompt new file location
    return



def welcome():
    print("WELCOME TO SIMPLE RPS!\n\n\n")
    print("Menu:\n1 - New player\n2 - Continue\n3 - Statistics")


def saveplayer():
    #saves new player
    return 

def register():
    os.system("cls")
    print("Enter a playername or #b to go back")
    if input() == "#b" or input() == "#B":
        welcome()
    else:
        newplayer = Player()
        return newplayer
    
def login():
    os.system("cls")

def gamemenu():
    load()
    welcome()
    op = input()
    match op:
        case '1': register()
        case '2': 
\