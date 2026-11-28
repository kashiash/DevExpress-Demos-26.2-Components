using System;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FileManager_GridViewMode : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 250,
                RightBlockWidth = 270,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            if(IsPostBack) {
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnResize = allowColumnResize.Checked;
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnDragDrop = allowColumnDragDrop.Checked;
                fileManager.SettingsFileList.DetailsViewSettings.AllowColumnSort = allowColumnSort.Checked;
                fileManager.SettingsFileList.DetailsViewSettings.ShowHeaderFilterButton = showHeaderFilterButton.Checked;
            }
        }
    }
}
