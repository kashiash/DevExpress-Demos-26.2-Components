using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ServerModeDemo : Page {

        static ServerModeDemo() {
            PivotGridServerModeDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            Demo.Visible = ready;
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ASPxLabel3.Theme = DemoHelper.Instance.Theme;
            ASPxLabel4.Theme = DemoHelper.Instance.Theme;
        }

        protected void ASPxPivotGrid1_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e) {
            ASPxPivotGrid1.ReloadData();
        }

        protected void EntityServerModeDataSource_Selecting(object sender, DevExpress.Data.Linq.LinqServerModeDataSourceSelectEventArgs e) {
            e.KeyExpression = "SaleID";
        }
    }
}
