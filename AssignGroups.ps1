function go {
    Import-Module -Name ImportExcel
    Import-Module Microsoft.Graph.Authentication
    Connect-MgGraph -Scopes "User.ReadWrite.All" -NoWelcome

    $filepath = "C:\Users\AlexandreAlves\OneDrive - DGPC\Desktop\CODE\files\users_email.xlsx"
    $global:excelData = Import-Excel -Path $filepath -WorksheetName "allusers" # Specify worksheet if needed
    #$global:excelDataCloud = Import-Excel -Path $filepath -WorksheetName "Cloud"
    #$global:groups = Get-Content -Path $filepath    
    Write-Output("_______Current File Path: $filepath")
    $op = Read-Host("Change? [Y]es/[N]o")
    $lock = $false
    while ($lock) {
    
        if ($op -like 'Y') {
    
            $newpath = Read-Host("New path:")
            Write-Output("New path -->  $newpath")
            if((Read-Host("Confirm? [Y]es/[N]o")) -like 'Y') {
                $lock = $false
                break
            }
            $lock = $true
        }
    }

}


function userdistr {
    
    foreach($user in $excelData){
        if([String]::IsNullOrEmpty($($user.'Nome principal de utilizador'))){
            Write-Host -ForegroundColor Yellow ("UPN is empty... Skipping $upn")
            continue
        }else {
            Write-Host -ForegroundColor Blue ("UPN is not empty... Continuing $upn")
        } #SKIPS EMPTY UPN

        $usergroup = $user.'GS'
        $upn = $user.'Nome principal de utilizador'
        $uid = Get-AzureADUser -ObjectID "$upn" | Select-Object 'ObjectId'
        $uid = $uid.ObjectID
        #$gid = Get-AzureADGroup -ObjectID "$usergroup" | Select-Object 'ObjectId'
        $g = Get-MgGroup -All | Where-Object { $_.DisplayName -like $usergroup }

        $gid = $g.ObjectID

        #Add-AzureADGroupMember -ObjectId $gid -RefObjectId $uid

       try{
        Add-AzureADGroupMember -ObjectId $gid -RefObjectId $uid
        Write-Host -ForegroundColor Green ("Added $upn | ($uid) to $($g.DisplayName) | ($gid)")
       }catch{
        Write-Host -ForegroundColor Red ("User $upn was not added to $($g.DisplayName)")
        Write-Host -ForegroundColor Yellow ("$($($_.Exception.Message).Exception)")
       }
        
    }
}


function UpdateUserProps { #somente para users em cloud
    #Import-Module Microsoft.Graph.Authentication
    #Connect-MgGraph -Scopes "User.ReadWrite.All" -NoWelcome

    foreach($user in $excelData){

        $usergroup = $user.'GS'
        $upn = $user.'Nome principal de utilizador'
        $uid = $uid.ObjectID
        $jtitle = $user.'Cargo /categoria'
        $employeeID = $user.'Nº Trabalhador'
        $dpt = $user.'Local de Afetação'

        if([String]::IsNullOrEmpty($upn)){
            Write-Host -ForegroundColor Yellow ("UPN is empty... Skipping $upn")
            continue
        }
        Write-Host -ForegroundColor Blue ("UPN is not empty... Continuing $upn")
          #SKIPS EMPTY UPN
        $uid = Get-AzureADUser -ObjectID "$upn" | Select-Object 'ObjectId'
        if($user.'ONPREM2' -like "False"){

            try{
                #Get-MgUser -UserId $upn
                Update-MgUser -UserId $upn -JobTitle $jtitle -Department $dpt -EmployeeId $employeeID
                Write-Host -ForegroundColor Green ("Success! User $upn had it's properties updated!")
        
            }catch{
                Write-Host -ForegroundColor Red ("User $upn was not updated :( error is underneath)")
                Write-Host -ForegroundColor Yellow ("$($_.Exception.Message)")
            }  
            
        }if ($user.'ONPREM2' -like "True") {
            
            try{
                #Get-MgUser -UserId $upn
                #Update-MgUser -UserId $upn -JobTitle $jtitle -Department $dpt -EmployeeId $employeeID
                #Write-Host -ForegroundColor Green ("Success! User $upn had it's properties updated!")
                Get-ADUser -Filter {UserPrincipalName -eq $upn} | Set-AdUser -Department $dpt -EmployeeId $employeeID -JobTitle $jtitle
                #return
        
            }catch{
                Write-Host -ForegroundColor Red ("User $upn was not updated :( error is underneath)")
                Write-Host -ForegroundColor Yellow ("$($_.Exception.Message)")
            }  

        }
        #return  #failsafe to only run on one user
        return
    }
}

go
UpdateUserProps
#userdistr