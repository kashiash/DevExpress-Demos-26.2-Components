using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Data_LargeDatabase: System.Web.UI.Page {
        static Data_LargeDatabase() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            Demo.Visible = ready;
            DemoTopOptions.Visible = ready;
        }

        protected void Page_Load(object sender, EventArgs e) {
            CardView.DataSourceID = rbEntityDevExpress.Checked ? "EntityServerModeDataSource" : "EntityDataSource";
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme;
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme;
        }
    }
}
