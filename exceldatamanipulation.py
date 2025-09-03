import pandas as pd 
import os

def import_sheet(): #importa folha e separa as colunas
    filepath = "C:\\Users\\AlexandreAlves\\OneDrive - DGPC\\Desktop\\CODE\\files\\FuncionariosMMPXLSX.xlsx"

    sheet = pd.read_excel(filepath,usecols="A,H")

    #print(sheet)

    names = sheet["names"].dropna().tolist()
    upn = sheet["userPrincipalName"].tolist()
    #print(type(upn))
    #print(len(upn))
    cfiltering(names,upn,0.75)
   
        
    
def cfiltering(n,u,accuracy):
    #print("_________________________1_________________\n",n)
    #print("filter starts")
    counter = 1
    n_idx = 0
    remove_name_from_pool = []
    #remove_u_from_pool = []
    matched_entries = []
    #while counter < len(u):
        
    for usr in u:
            #n_idx+=1
            #u_idx = 0
        subtract_already_matched(remove_name_from_pool,n)
        #print(len(n))
        for nm in n:
                #u_idx+=1
                #print(u_idx)
            if check(nm,usr,accuracy,counter):
                matched_entries.append(check(nm,usr,accuracy,counter))
                counter+=1
                if nm not in remove_name_from_pool:
                    remove_name_from_pool.append(nm)
                    #print(nm,": ",usr," --- ",counter)
                    #surv = n.drop((str(n_idx)))
            if accuracy > 0.2:
                accuracy -=0.01
    #showmatchedentries(matched_entries)
    
    #print(len(remove_from_pool))   
    #a = [n,u]
    #return
""" def shownewlist(lista):
    for a in lista:
        print(a)   """      


def subtract_already_matched(a,b):

    c  = [x for x in a if not x in b or b.remove(x)]
    #os.system('CLS')
    #print(c)
    #print("\n\n",len(c))
    


def check(name,upn,accuracy,counter):
    
    name_arrayx = name.split()
    name_array = [(a.lower()) for a in name_arrayx]
    #print(name_array)
    prefix = upn.split('@')[0].split('.')  #separa o prefixo do dominio do UPN, e depois guarda no array os nomes separados pelo ponto
  
    matchcount = 0
    matchcap = len(name_array)
 
    for word in prefix:
        #print(type(word))
        if word in name_array: #para ignorar nomes com palavras pequenas (dos, das, do...)
           
            matchcount+=1
    matchrate = matchcount/matchcap
    if matchrate > accuracy:
            print(name, ":  ",upn, "---matches: ",matchrate,matchcount," ----   ",accuracy, "---- counter = ",counter)
            return [name,upn]       
    else: return       

import_sheet()