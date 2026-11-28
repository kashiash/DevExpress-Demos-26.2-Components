using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Modules_Standard_Editors : Page {
        protected void ASPxSpellChecker1_CheckedElementResolve(object sender, ControlResolveEventArgs e) {
            e.ResolvedControl = TextBox1;
        }
        protected void Page_PreInit(object sender, EventArgs e) {
            checkButton.Theme = DemoHelper.Instance.Theme;
        }
    }
}
