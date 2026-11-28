using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_BarsAndDialogs : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                GridViewCustomToolbar.DataBind();
                GridViewCustomToolbar.ExpandRow(1);
                GridViewContextMenu.DataBind();
                GridViewContextMenu.ExpandRow(1);
            }
        }
    }
}
