using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_Summary : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                GridViewGroupSummary.ExpandRow(1);
                GridViewCustomSummary.ExpandRow(2);
            }
        }

    }
}
