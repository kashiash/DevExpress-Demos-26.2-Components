Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Dialogs_ImageSelector
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .RightBlockWidth = 400})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Dialogs/ImageSelector.html")
                SetEditorsState()
            End If
        End Sub

        Protected Sub cbEnableEditing_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim editingEnabled As Boolean = DirectCast(sender, ASPxCheckBox).Checked
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDelete = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowRename = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCreate = editingEnabled
        End Sub
        Protected Sub cbEnableUpload_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim uploadEnabled As Boolean = DirectCast(sender, ASPxCheckBox).Checked
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled = uploadEnabled
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.ShowLockedFolderIcons = uploadEnabled
        End Sub
        Protected Sub cbMoreOptions_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.ShowMoreOptionsButton = DirectCast(sender, ASPxCheckBox).Checked
        End Sub
        Protected Sub cbShowToolbar_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.ToolbarSettings.Visible = DirectCast(sender, ASPxCheckBox).Checked
        End Sub
        Protected Sub cbShowFoldersArea_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.Visible = DirectCast(sender, ASPxCheckBox).Checked
        End Sub
        Protected Sub cbFileListView_ValueChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim value As Object = DirectCast(sender, ASPxComboBox).Value
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FileListSettings.View = CType(DirectCast(value, Integer), FileListView)
        End Sub
        Protected Sub cbShowBreadcrumbs_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.BreadcrumbsSettings.Visible = DirectCast(sender, ASPxCheckBox).Checked
        End Sub

        Protected Sub SetEditorsState()
            cbEnableEditing.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove
            cbEnableUpload.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled
            cbMoreOptions.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.ShowMoreOptionsButton
            cbShowToolbar.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.ToolbarSettings.Visible
            cbShowFoldersArea.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.Visible
            cbFileListView.Value = CInt((DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FileListSettings.View))
            cbShowBreadcrumbs.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.BreadcrumbsSettings.Visible
        End Sub
    End Class
End Namespace
