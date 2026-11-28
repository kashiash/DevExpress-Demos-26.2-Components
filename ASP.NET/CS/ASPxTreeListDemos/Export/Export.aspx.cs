using System;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Shaping_Export : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                treeList.DataBind();
                treeList.ExpandToLevel(1);
            }
            treeList.SettingsExport.AutoWidth = chkAutoWidth.Checked;
            treeList.SettingsExport.ExpandAllNodes = chkExpandAll.Checked;
            treeList.SettingsExport.ShowTreeButtons = chkShowTreeButtons.Checked;

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 250,
                RightBlockWidth = 270,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
    }
}
