extends HBoxContainer

var repo:ModBrowserRepo
onready var enabled_check_box = $"%EnabledCheckBox"
onready var name_line_edit = $"%NameLineEdit"
onready var path_line_edit = $"%PathLineEdit"
onready var default_check_box = $"%DefaultCheckBox"
onready var delete_button = $"%DeleteButton"

signal onDeletePressed(_repo)
signal onMakeMeDefault(_repo)

func setRepo(_repo:ModBrowserRepo):
	repo = _repo

	enabled_check_box.set_pressed_no_signal(repo.enabled)
	default_check_box.set_pressed_no_signal(repo.default)
	name_line_edit.text = repo.repoName
	path_line_edit.text = repo.path
	delete_button.disabled = repo.builtIn

func _on_DeleteButton_pressed():
	if(!repo || repo.builtIn):
		return
	emit_signal("onDeletePressed", repo)

func _on_EnabledCheckBox_pressed():
	if(!repo):
		return
	repo.enabled = enabled_check_box.pressed

func _on_DefaultCheckBox_pressed():
	if(!repo):
		return
	emit_signal("onMakeMeDefault", repo)
	#repo.default = default_check_box.pressed
