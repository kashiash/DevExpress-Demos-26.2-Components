using System;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Columns_DataCellBands : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            Grid.SettingsBehavior.ColumnMoveMode = (GridColumnMoveMode)ColumnMoveMode.Value;
            ColumnMoveMode.Theme = DemoHelper.Instance.Theme;
        }
    }
}
