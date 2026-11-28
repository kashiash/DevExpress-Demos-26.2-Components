using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FileManager_SubfolderSearching : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                SetEditorsInitialState();
                fileManager.FilterBoxText = "g";
            }

            ApplyFileManagerSettings();
            cbFileListViewMode.Theme = DemoHelper.Instance.Theme;
            cbSearchViewMode.Theme = DemoHelper.Instance.Theme;
            cbSearchFilesInSubfolders.Theme = DemoHelper.Instance.Theme;
        }

        void SetEditorsInitialState() {
            cbSearchViewMode.DataSource = Enum.GetValues(typeof(FileManagerFilteredFileListViewMode));
            cbSearchViewMode.SelectedIndex = 0;
            cbSearchViewMode.DataBind();

            cbFileListViewMode.DataSource = Enum.GetValues(typeof(FileListView));
            cbFileListViewMode.SelectedIndex = 0;
            cbFileListViewMode.DataBind();
        }
        void ApplyFileManagerSettings() {
            fileManager.SettingsFiltering.FilterBoxMode = cbSearchFilesInSubfolders.Checked ? FileManagerFilterBoxMode.Subfolders : FileManagerFilterBoxMode.CurrentFolder;
            fileManager.SettingsFiltering.FilteredFileListView = (FileManagerFilteredFileListViewMode)Enum.Parse(typeof(FileManagerFilteredFileListViewMode), cbSearchViewMode.SelectedItem.Text);
            fileManager.SettingsFileList.View = (FileListView)Enum.Parse(typeof(FileListView), cbFileListViewMode.SelectedItem.Text);
        }
    }
}
