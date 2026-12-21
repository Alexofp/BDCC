extends PanelContainer

onready var repo_list_panel = $"%RepoListPanel"
onready var add_new_repo_panel = $"%AddNewRepoPanel"

onready var add_name_line_edit = $"%AddNameLineEdit"
onready var add_path_line_edit = $"%AddPathLineEdit"
onready var repo_list = $"%RepoList"

signal onClosePressed

var repos:ModBrowserRepoList
var RepoEntryScene = preload("res://UI/ModBrowser/ModBrowserRepo/ModBrowserRepoListEntry.tscn")
func setRepos(_repos:ModBrowserRepoList):
	repos = _repos
	updateList()

func _ready():
	repo_list_panel.visible = true
	add_new_repo_panel.visible = false

func _on_CancelAddButton_pressed():
	repo_list_panel.visible = true
	add_new_repo_panel.visible = false

func _on_AddButton_pressed():
	repo_list_panel.visible = false
	add_new_repo_panel.visible = true
	add_name_line_edit.text = ""
	add_path_line_edit.text = ""

func _on_ConfirmAddButton_pressed():
	if(!repos):
		return
	var theNameStripped:String = add_name_line_edit.text.strip_edges()
	var thePathStripped:String = add_path_line_edit.text.strip_edges()
	if(theNameStripped.empty() || thePathStripped.empty()):
		return
	while(repos.repos.has(theNameStripped)):
		theNameStripped += "+"
	var newRepo:ModBrowserRepo = ModBrowserRepo.new()
	newRepo.repoName = theNameStripped
	newRepo.path = thePathStripped
	repos.repos[theNameStripped] = newRepo
	repo_list_panel.visible = true
	add_new_repo_panel.visible = false
	
	updateList()

func updateList():
	Util.delete_children(repo_list)
	if(!repos):
		return
	
	for theName in repos.repos:
		var theRepo:ModBrowserRepo = repos.repos[theName]
		
		var newEntryScene = RepoEntryScene.instance()
		repo_list.add_child(newEntryScene)
		newEntryScene.setRepo(theRepo)
		newEntryScene.connect("onDeletePressed", self, "onRepoEntryDeletePressed")
		newEntryScene.connect("onMakeMeDefault", self, "onRepoEntryMakeMeDefault")

func onRepoEntryMakeMeDefault(_repo:ModBrowserRepo):
	for theName in repos.repos:
		var theRepo:ModBrowserRepo = repos.repos[theName]
		theRepo.default = _repo == theRepo
	updateList()
	
func onRepoEntryDeletePressed(_repo:ModBrowserRepo):
	if(!_repo || _repo.builtIn):
		return
	repos.repos.erase(_repo.repoName)
	updateList()

func _on_CloseButton_pressed():
	if(repos):
		repos.saveToFile()
	emit_signal("onClosePressed")
