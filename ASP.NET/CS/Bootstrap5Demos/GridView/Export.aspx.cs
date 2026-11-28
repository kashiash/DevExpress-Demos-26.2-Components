using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_Export : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                GridViewExportDataAware.ExpandRow(0);
        }
    }
}
