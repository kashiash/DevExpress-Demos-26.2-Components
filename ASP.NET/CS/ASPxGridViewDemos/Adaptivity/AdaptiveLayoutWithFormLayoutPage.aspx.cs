using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Adaptivity_AdaptiveLayoutWithFormLayoutPage : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                ((GridViewDataColumn)ASPxGridView1.Columns["CategoryID"]).GroupBy();
                ASPxGridView1.ExpandRow(0);
            }
        }
    }
}
