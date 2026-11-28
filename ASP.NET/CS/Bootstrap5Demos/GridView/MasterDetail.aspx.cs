using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_MasterDetail : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                MasterGridView.DataBind();
                MasterGridView.DetailRows.ExpandRow(0);
            }
        }
    }
}
