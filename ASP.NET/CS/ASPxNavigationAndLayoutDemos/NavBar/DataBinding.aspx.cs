using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class NavBar_DataBinding : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500);
            XmlDataSource1.XPath = (string)ddlXPath.SelectedItem.Value;
            lblXPath.Text = XmlDataSource1.XPath;
            ddlXPath.Theme = DemoHelper.Instance.Theme;
        }
    }
}
