using System;
using System.Linq;
using System.Web.UI;
using DevExpress.Data;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Summary_BatchEditClientSummary : Page {

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
        }
    }
}
