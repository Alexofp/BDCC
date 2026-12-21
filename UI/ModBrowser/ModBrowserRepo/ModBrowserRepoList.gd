extends Reference
class_name ModBrowserRepoList

var repos:Dictionary #Dict[repo name, ModBrowserRepo]

const ModBrowserRepoFile = "user://modRepos.json"

func addBuiltIn():
	var defRepo:ModBrowserRepo = ModBrowserRepo.new()
	defRepo.builtIn = true
	defRepo.default = true
	defRepo.repoName = "Official mod repository"
	defRepo.path = "https://raw.githubusercontent.com/Alexofp/BDCCMods/main/allmods.json"
	repos[defRepo.repoName] = defRepo
	
#	var defRepo2:ModBrowserRepo = ModBrowserRepo.new()
#	defRepo2.builtIn = true
#	defRepo2.repoName = "Official mod repository 2"
#	defRepo2.path = "C:/web/BDCCMods/allmods.json"
#	repos[defRepo2.repoName] = defRepo2
#
#	var defRepo3:ModBrowserRepo = ModBrowserRepo.new()
#	defRepo3.builtIn = true
#	defRepo3.repoName = "Official mod repository 3"
#	defRepo3.path = "https://github.com/Selinoccino/RatTestBDCCMods/raw/refs/heads/main/allmods.json"
#	repos[defRepo3.repoName] = defRepo3

func loadFromFile():
	repos.clear()
	
	addBuiltIn()
	
	var theText:String = Util.readFile(ModBrowserRepoFile)
	if(theText.empty()):
		return
	var jsonResult = JSON.parse(theText)
	if(jsonResult.error != OK):
		Log.printerr("[ModBrowserRepoList] Failed to parse mod repos file. Bad json?")
		return
	var reposData = jsonResult.result
	if(!(reposData is Dictionary) || !reposData.has("repos") || !(reposData["repos"] is Array)):
		Log.printerr("[ModBrowserRepoList] Failed to parse mod repos file. Bad json!")
		return
	var theRepos:Array = reposData["repos"]
	for theRepoData in theRepos:
		if(!(theRepoData is Dictionary)):
			continue
		var theName:String = readStrSafe(theRepoData, "name")
		var thePath:String = readStrSafe(theRepoData, "path")
		if(!theName || !thePath):
			continue
		var theEnabled:bool = readBoolSafe(theRepoData, "enabled")
		var theDefault:bool = readBoolSafe(theRepoData, "default")
		
		if(repos.has(theName)):
			var theExistingRepo:ModBrowserRepo = repos[theName]
			theExistingRepo.enabled = theEnabled
			theExistingRepo.default = theDefault
		else:
			var newRepo:ModBrowserRepo = ModBrowserRepo.new()
			newRepo.repoName = theName
			newRepo.path = thePath
			newRepo.enabled = theEnabled
			newRepo.default = theDefault
			repos[theName] = newRepo
	
func saveToFile():
	var theSaveData:Dictionary = {}
	var theRepos:Array = []
	for theName in repos:
		var theRepo:ModBrowserRepo = repos[theName]
		theRepos.append({
			name = theRepo.repoName,
			path = theRepo.path,
			enabled = theRepo.enabled,
			default = theRepo.default,
		})
	theSaveData["repos"] = theRepos
	Util.writeFile(ModBrowserRepoFile, JSON.print(theSaveData, "\t"))

func readStrSafe(_dict:Dictionary, _key:String, _default:String = "") -> String:
	if(!_dict.has(_key) || !(_dict[_key] is String)):
		return _default
	return _dict[_key]

func readBoolSafe(_dict:Dictionary, _key:String, _default:bool = false) -> bool:
	if(!_dict.has(_key) || !(_dict[_key] is bool)):
		return _default
	return _dict[_key]

func getDefault() -> ModBrowserRepo:
	var foundPossible:ModBrowserRepo = null
	for theName in repos:
		var theRepo:ModBrowserRepo = repos[theName]
		if(!theRepo.enabled):
			continue
		if(theRepo.default):
			return theRepo
		if(!foundPossible):
			foundPossible = theRepo
	return foundPossible
