using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Shaping_Sorting : Page {
        protected void Page_Load(object sender, EventArgs e) {
            ASPxButton1.Theme = DemoHelper.Instance.Theme;
            ASPxButton2.Theme = DemoHelper.Instance.Theme;
            ASPxButton3.Theme = DemoHelper.Instance.Theme;
            ASPxLabel1.Theme = DemoHelper.Instance.Theme;
        }
    }
}
