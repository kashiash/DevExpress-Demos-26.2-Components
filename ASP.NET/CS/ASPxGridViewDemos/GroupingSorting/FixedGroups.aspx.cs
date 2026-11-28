using System;

namespace DevExpress.Web.Demos {
    public partial class GroupingSorting_FixedGroups: System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            if(!IsPostBack)
                Grid.ExpandAll();
        }
    }
}
