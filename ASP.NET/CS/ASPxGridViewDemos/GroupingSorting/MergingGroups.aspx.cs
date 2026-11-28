using System;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class GroupingSorting_MergingGroups : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            Grid.SettingsBehavior.MergeGroupsMode = hMergedGroupsCheckBox.Checked ? GridViewMergeGroupsMode.Always : GridViewMergeGroupsMode.Disabled;

            hMergedGroupsCheckBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
