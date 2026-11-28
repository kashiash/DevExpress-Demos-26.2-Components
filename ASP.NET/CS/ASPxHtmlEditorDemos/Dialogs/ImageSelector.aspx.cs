using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Dialogs_ImageSelector : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups,
                RightBlockWidth = 400
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Dialogs/ImageSelector.html");
                SetEditorsState();
            }
        }

        protected void cbEnableEditing_CheckedChanged(object sender, EventArgs e) {
            bool editingEnabled = ((ASPxCheckBox)sender).Checked;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove = editingEnabled;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowDelete = editingEnabled;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowRename = editingEnabled;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowCreate = editingEnabled;
        }
        protected void cbEnableUpload_CheckedChanged(object sender, EventArgs e) {
            bool uploadEnabled = ((ASPxCheckBox)sender).Checked;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled = uploadEnabled;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.ShowLockedFolderIcons = uploadEnabled;
        }
        protected void cbMoreOptions_CheckedChanged(object sender, EventArgs e) {
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.ShowMoreOptionsButton = ((ASPxCheckBox)sender).Checked;
        }
        protected void cbShowToolbar_CheckedChanged(object sender, EventArgs e) {
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.ToolbarSettings.Visible = ((ASPxCheckBox)sender).Checked;
        }
        protected void cbShowFoldersArea_CheckedChanged(object sender, EventArgs e) {
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.Visible = ((ASPxCheckBox)sender).Checked;
        }
        protected void cbFileListView_ValueChanged(object sender, EventArgs e) {
            object value = ((ASPxComboBox)sender).Value;
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FileListSettings.View = (FileListView)(int)value;
        }
        protected void cbShowBreadcrumbs_CheckedChanged(object sender, EventArgs e) {
            DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.BreadcrumbsSettings.Visible = ((ASPxCheckBox)sender).Checked;
        }

        protected void SetEditorsState() {
            cbEnableEditing.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.EditingSettings.AllowMove;
            cbEnableUpload.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.UploadSettings.Enabled;
            cbMoreOptions.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.ShowMoreOptionsButton;
            cbShowToolbar.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.ToolbarSettings.Visible;
            cbShowFoldersArea.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FoldersSettings.Visible;
            cbFileListView.Value = (int)DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.FileListSettings.View;
            cbShowBreadcrumbs.Checked = DemoHtmlEditor.SettingsDialogs.InsertImageDialog.SettingsImageSelector.BreadcrumbsSettings.Visible;
        }
    }
}
