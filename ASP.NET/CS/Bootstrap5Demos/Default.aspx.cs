using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class _Default : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
        }

        protected string GetProductUrl(string key) {
            return ResolveClientUrl(BootstrapUtils.GenerateDemoPageUrl(BootstrapDemosModel.Instance.FindGroup(key)));
        }
    }
}
