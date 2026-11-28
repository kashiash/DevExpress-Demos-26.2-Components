using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Modules_CustomDictionary : Page {
        protected void Page_PreInit(object sender, EventArgs e) {
            checkButton.Theme = DemoHelper.Instance.Theme;
        }
    }
}
