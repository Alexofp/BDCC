extends Reference
class_name ModBrowserRepo

var repoName:String = "Unknown"
var enabled:bool = true # Should show up in the list?
var default:bool = false # Gets selected first
var path:String = "https://raw.githubusercontent.com/Alexofp/BDCCMods/main/allmods.json"

var builtIn:bool = false # Can't be removed
