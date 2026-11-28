using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FileManager_MultipleFileSelection : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            if(IsPostBack) {
                FileListView selectedViewMode = (FileListView)Enum.Parse(typeof(FileListView),
                    ddlViewMode.SelectedItem.Value.ToString());
                if(!ASPxFileManager1.SettingsFileList.View.Equals(selectedViewMode))
                    ASPxFileManager1.SettingsFileList.View = selectedViewMode;
            }
        }   
    }
}
