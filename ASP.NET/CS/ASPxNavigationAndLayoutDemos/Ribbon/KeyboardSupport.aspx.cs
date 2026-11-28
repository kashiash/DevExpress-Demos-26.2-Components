using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Ribbon_KeyboardSupport : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            ShowKeyTipsButton.Theme = DemoHelper.Instance.Theme;
        }
    }
}
