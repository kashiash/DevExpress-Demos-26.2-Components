using System;

namespace DevExpress.Web.Demos {
    public partial class GridEditing_BinaryImageColumnEditing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(GridView);

            if(!IsPostBack)
                GridView.StartEdit(0);
        }
    }
}
