function go {
    Connect-AzureAD

    $filepath = "C:\Users\AlexandreAlves\OneDrive - DGPC\Desktop\CODE\files\users_email.xlsx"
    $global:groups = Get-Content -Path $filepath    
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


function AddCSVGroups {

    foreach ($name in $groups){
        try {
            $name = '#' + $name
            Write-Output("_A_")
            Write-Output($name)

    #New-AzureADGroup -DisplayName $name -MailEnabled $false -SecurityEnabled $true -MailNickName $name
        }
        catch {
            $check = Get-AzureADGroup -All $true | Where-Object {$_.DisplayName -match $name} 
            if ($check.Lenght -ge 1) {
                Write-Output("Group Already Exists")
               break
            }
         Write-Output("Unknown Error")
        }
    }
    return
}

function RemoveCSVGroups {
    
    foreach ($name in $groups){
        try {
            $name = '#' + $name
            Write-Output("_A_")
            Write-Output($name)

    #Get-AzureADGroup -All $true | Where-Object {$_.DisplayName -match $name}
        }
        catch {
            $check = Get-AzureADGroup -All $true | Where-Object {$_.DisplayName -match $name} 
            if ($check.Lenght -lt 1) {
                Write-Output("Group Does not Exists")
               break
            }
         Write-Output("Unknown Error")
        }
    }
    
}

function Menu {
    Write-Output("'Ctrl+C' to exit loop")
    while($true){
        if(Read-Host("A - Create Groups from CSV`nB - Delete Groups from CSV") -like 'A'){
            AddCSVGroups
            break
            Clear-Host
        }
    RemoveCSVGroups
    }
}


function Main {
    Write-Host("Test")
   go
   Menu    
}

Main

