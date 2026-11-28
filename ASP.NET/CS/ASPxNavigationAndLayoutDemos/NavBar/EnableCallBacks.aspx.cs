using System;
using DevExpress.Web;
using System.Threading;
using System.Web.UI;
using System.Xml;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class NavBar_EnableCallBacks : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(560);
            if(IsCallback) {
                // Intentionally pauses server-side processing, 
                // to demonstrate the Loading Panel functionality.
                Thread.Sleep(1000);
            }
            if(!IsPostBack) {
                ASPxNavBar1.DataBind();
                ASPxNavBar1.Groups.CollapseAll();
                ASPxNavBar1.Groups[0].Expanded = true;
            }
        }
    }
}
