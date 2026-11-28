using System;
using System.Web.UI.WebControls;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_LargeDatabase : Page {

        static DataBinding_LargeDatabase() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450);
            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            Demo.Visible = ready;
            DemoTopOptions.Visible = ready;
        }

        protected void Page_Load(object sender, EventArgs e) {
            grid.DataSourceID = rbEntityDevExpress.Checked ? "EntityServerModeDataSource" : "EntityDataSource";
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme;
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme;
        }

        protected void grid_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e) {
            if(e.Column.FieldName == "Size")
                e.DisplayText = Utils.FormatSize(e.Value);
        }

        protected void grid_SummaryDisplayText(object sender, ASPxGridViewSummaryDisplayTextEventArgs e) {
            if(e.Item.FieldName == "Size")
                e.Text = string.Format("Sum = {0}", Utils.FormatSize(e.Value));
        }
    }
}
