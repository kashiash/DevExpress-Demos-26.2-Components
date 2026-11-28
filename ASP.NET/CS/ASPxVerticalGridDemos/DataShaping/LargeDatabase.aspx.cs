using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_LargeDatabase : Page {

        static DataBinding_LargeDatabase() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme;
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme;
            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            Demo.Visible = ready;
            DemoTopOptions.Visible = ready;
        }

        protected void Page_Load(object sender, EventArgs e) {
            VerticalGrid.Settings.HeaderAreaWidth = Utils.IsLargeTheme ? 130 : 100;
            VerticalGrid.DataSourceID = rbEntityDevExpress.Checked ? "EntityServerModeDataSource" : "EntityDataSource";
        }

        protected void grid_CustomRowDisplayText(object sender, ASPxVerticalGridRowDisplayTextEventArgs e) {
            if(e.Row.FieldName == "Size")
                e.DisplayText = Utils.FormatSize(e.Value);
        }
    }
}
