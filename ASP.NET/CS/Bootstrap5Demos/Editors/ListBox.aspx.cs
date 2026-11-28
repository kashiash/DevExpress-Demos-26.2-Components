using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Editors_ListBox : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(ListBoxCallbacks.IsCallback)
                Thread.Sleep(500);
        }
    }
}
