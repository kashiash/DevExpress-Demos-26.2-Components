Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Dialogs_DocumentSelector
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .RightBlockWidth = 350})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Dialogs/DocumentSelector.html")
                SetEditorsState()
            End If
        End Sub

        Protected Sub cbEnableEditing_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim editingEnabled As Boolean = DirectCast(sender, ASPxCheckBox).Checked
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.EditingSettings.AllowMove = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.EditingSettings.AllowDelete = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.EditingSettings.AllowRename = editingEnabled
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.EditingSettings.AllowCreate = editingEnabled
        End Sub
        Protected Sub cbEnableUpload_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim uploadEnabled As Boolean = DirectCast(sender, ASPxCheckBox).Checked
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.Enabled = uploadEnabled
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.FoldersSettings.ShowLockedFolderIcons = uploadEnabled
        End Sub
        Protected Sub cbFileListView_ValueChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim value As Object = DirectCast(sender, ASPxComboBox).Value
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.FileListSettings.View = CType(DirectCast(value, Integer), FileListView)
        End Sub
        Protected Sub cbShowToolbar_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.ToolbarSettings.Visible = DirectCast(sender, ASPxCheckBox).Checked
        End Sub
        Protected Sub cbShowBreadcrumbs_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.BreadcrumbsSettings.Visible = DirectCast(sender, ASPxCheckBox).Checked
        End Sub

        Protected Sub cbShowOpenInNewWindowButton_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.ShowOpenInNewWindowButton = DirectCast(sender, ASPxCheckBox).Checked
        End Sub
        Protected Sub cbShowEmailAddressSection_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.ShowEmailAddressSection = DirectCast(sender, ASPxCheckBox).Checked
        End Sub

        Protected Sub SetEditorsState()
            cbEnableEditing.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.EditingSettings.AllowMove
            cbEnableUpload.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.Enabled
            cbShowToolbar.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.ToolbarSettings.Visible
            cbShowBreadcrumbs.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.BreadcrumbsSettings.Visible
            cbFileListView.Value = CInt((DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.SettingsDocumentSelector.FileListSettings.View))
            cbShowOpenInNewWindowButton.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.ShowOpenInNewWindowButton
            cbShowEmailAddressSection.Checked = DemoHtmlEditor.SettingsDialogs.InsertLinkDialog.ShowEmailAddressSection
        End Sub
    End Class
End Namespace
