using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GettingStarted : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GettingStartedSections.DataSource = BootstrapDemosModel.Instance.GettingsStarted.Sections;
            GettingStartedSections.DataBind();
        }
        public string GetProcessedDescription(object dataItem) {
            return ((GettingStartedSectionModel)dataItem).GetProcessedDescription();
        }
    }
}
