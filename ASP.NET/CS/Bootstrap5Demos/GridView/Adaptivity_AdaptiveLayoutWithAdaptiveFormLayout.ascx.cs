using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Adaptivity_AdaptiveLayoutWithAdaptiveFormLayout : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                GridViewAdaptiveLayoutWithAFL.ExpandRow(0);
        }
    }
}
