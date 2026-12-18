extends Control

onready var reposTree : Tree = $vb/pc/hb/repos

var savePath : String = "user://repositories.json"

const defaultRepos : Array = [
	{
		name="BDCC",
		path="Alexofp/BDCCMods/main",
		enabled=true,
		isRepo=true
	}
]

var repositories : Array = [
	# dicts : {name:String, path:String(local/link), enabled:bool}
]

func getAllRepositories() -> Array:
	var rs : Array = []
	
	rs.append_array(defaultRepos)
	rs.append_array(repositories)
	
	return rs

func _ready() -> void:
	var t : PoolStringArray = ["Title", "Path", "Enabled", "Type"]
	for i in t.size():
		reposTree.set_column_title(i, t[i])
	
	var s : PoolIntArray = [15, 30, 5, 8]
	for i in s.size():
		reposTree.set_column_expand(i, true)
		reposTree.set_column_min_width(i, s[i])
	
	loadFromFile()
	populate()

func clear() -> void:
	reposTree.clear()
	reposTree.create_item()

func makeTreeItemFor(dict:Dictionary, existing:TreeItem=null) -> TreeItem:
	if !dict.has("path"):
		return null
	
	var ti : TreeItem = existing if existing else reposTree.create_item()
	ti.set_text(0, dict.get("name", "Repository"))
	ti.set_text(1, dict["path"])
	updateEnabled(ti, dict.get("enabled", false))
	ti.set_text(3, "Git" if dict.get("isRepo", false) else "Local")
	
	return ti

func updateEnabled(item:TreeItem, state:bool=false) -> void:
	item.set_text(2, "Yes" if state else "No")

func populate() -> void:
	clear()
	
	var defSize : int = defaultRepos.size()
	for i in defSize:
		var repo : Dictionary = defaultRepos[i]
		var it : TreeItem = makeTreeItemFor(repo)
		it.set_text(2, "Always")
		for k in reposTree.columns:
			it.set_custom_color(k, Color.gold)
		it.set_metadata(0, i)
	
	for i in repositories.size():
		var repo : Dictionary = repositories[i]
		makeTreeItemFor(repo).set_metadata(0, i+defSize)
	
	

func addRepo(repoName:String, repoPath:String, repoEnabled:bool=true, isGitRepo:bool=true) -> Dictionary:
	return {
		name=repoName,
		path=repoPath,
		enabled=repoEnabled,
		isRepo=isGitRepo
	}


func _on_add_pressed() -> void:
	$add.show()


func _on_addFinal_pressed() -> void:
	$add.hide()
	
	var finalDict : Dictionary = addRepo($add/cc/pc/vb/name.text, $add/cc/pc/vb/path.text, $add/cc/pc/vb/enabled.pressed, $add/cc/pc/vb/repo.pressed)
	
	repositories.append(finalDict)
	makeTreeItemFor(finalDict, null)
	
	


func _on_delete_pressed() -> void:
	var sel : TreeItem = reposTree.get_selected()
	if !sel:
		return
	
	var idx = sel.get_metadata(0)
	if typeof(idx)!=TYPE_INT or idx<defaultRepos.size():
		return
	
	repositories.remove(idx-defaultRepos.size())
	populate()

func saveToFile() -> bool:
	var f := File.new()
	
	if f.open(savePath, File.WRITE)==OK:
		var finalData : String = JSON.print(repositories, "\t")
		f.store_string(finalData)
		f.close()
		return true
	
	Log.printerr("[Mod Repository] Error saving JSON data: %s" % f.get_error())
	
	return false

func loadFromFile() -> bool:
	var f := File.new()
	
	if f.open(savePath, File.READ)!=OK:
		return false
	
	var res : JSONParseResult = JSON.parse(f.get_as_text())
	f.close()
	if res.error:
		Log.printerr("[Mod Repository] Error parsing saved JSON data at path '%s', error %s at line %s, message: %s" % [savePath, res.error, res.error_line, res.error_string])
		return false
	
	if typeof(res.result)!=TYPE_ARRAY:
		Log.printerr("[Mod Repository] Saved JSON data at path '%s' returned unexpected data type; expected %s, received %s" % [savePath, TYPE_ARRAY, typeof(res.result)])
		return false
	
	repositories = res.result
	
	return true


func _on_close_pressed() -> void:
	hide()
	saveToFile()


func _on_repos_item_activated() -> void:
	var sel : TreeItem = reposTree.get_selected()
	if !sel:
		return
	
	var idx = sel.get_metadata(0)
	if typeof(idx)!=TYPE_INT or idx<defaultRepos.size():
		return
	
	var repo : Dictionary = repositories[idx-defaultRepos.size()]
	repo["enabled"] = !repo.get("enabled", false)
	updateEnabled(sel, repo["enabled"])
