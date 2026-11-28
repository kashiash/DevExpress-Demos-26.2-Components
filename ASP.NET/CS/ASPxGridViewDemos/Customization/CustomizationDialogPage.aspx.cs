using System;

namespace DevExpress.Web.Demos {
    public partial class Customization_CustomizationDialogPage : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            if(!IsPostBack)
                Grid.FilterExpression = "Contains([ProductName], 'an')";
        }
    }
}
