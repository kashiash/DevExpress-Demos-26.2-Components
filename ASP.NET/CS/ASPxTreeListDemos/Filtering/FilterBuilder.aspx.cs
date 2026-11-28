using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_FilterBuilder : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            TreeList.SettingsFilterControl.ViewMode = cbEnableTextTab.Checked ? FilterControlViewMode.VisualAndText : FilterControlViewMode.Visual;
            if(!IsPostBack)
                TreeList.FilterExpression = "Contains([DepartmentName], 'ea')";
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme;
        }
    }
}
