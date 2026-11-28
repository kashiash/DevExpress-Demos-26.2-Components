using System;
using System.Web.UI.WebControls;
using System.Web.UI;
using DevExpress.Web.Demos;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_XPOLargeDB : Page {

        static DataBinding_XPOLargeDB() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            GridContainer.Visible = ready;
            OptionsFormLayout.Visible = ready;
            XpoDataSource1.Session = XpoHelper.GetNewSession();

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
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
