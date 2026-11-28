using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FloatingActionButton_FloatingActionButtonForGridViewPage : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                GridView.FocusedRowIndex = -1;
        }
    }
}
