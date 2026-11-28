using System;
using System.Web.UI;
using DevExpress.Web;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Docking_ClientSideAPI : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 250,
                RightBlockWidth = 320,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            foreach(ASPxDockPanel panel in dockManager.Panels) {
                panel.Height = 100;
                panel.Width = 250;
                panel.Styles.Content.HorizontalAlign = HorizontalAlign.Center;
                panel.ShowFooter = true;
            }

            foreach(ASPxDockZone zone in dockManager.Zones) {
                zone.PanelSpacing = 11;
                zone.Width = 250;
                zone.Height = 385;
            }
        }
    }
}
