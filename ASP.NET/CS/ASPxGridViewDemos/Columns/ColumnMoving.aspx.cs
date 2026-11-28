using System;
using System.Threading;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Columns_ColumnMoving : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            Grid.SettingsBehavior.ColumnMoveMode = (GridColumnMoveMode)cpColumnMoveMode.Value;
            Grid.SettingsBehavior.ProcessColumnMoveOnClient = cbProcessColumnMoveOnClient.Checked;
            if(IsCallback && !cbProcessColumnMoveOnClient.Checked)
                Thread.Sleep(1500); // Extend the callback delay for demonstration purposes.

            cpColumnMoveMode.Theme = DemoHelper.Instance.Theme;
            cbProcessColumnMoveOnClient.Theme = DemoHelper.Instance.Theme;
        }
    }
}
