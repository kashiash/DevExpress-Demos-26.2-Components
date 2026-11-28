using System;
using System.Web.UI;
using System.Threading;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Docking_Callbacks : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            if(IsCallback) {
                // Intentionally pauses server-side processing,
                // to demonstrate the Loading Panel functionality.
                Thread.Sleep(500);
            }
        }

        protected void employeesPanel_Load(object sender, EventArgs e) {
            string controlUrl = "~/Docking/Callbacks/FloatModeContent.ascx";
            if(employeesPanel.OwnerZone != null) {
                if(employeesPanel.OwnerZone.Equals(designDepartmentZone))
                    controlUrl = "~/Docking/Callbacks/DesignDepartmentEmployees.ascx";
                else if(employeesPanel.OwnerZone.Equals(developmentDepartmentZone))
                    controlUrl = "~/Docking/Callbacks/DevelopmentDepartmentEmployees.ascx";
            }

            employeesPanel.Controls.Clear();
            employeesPanel.Controls.Add(LoadControl(controlUrl));
        }
    }
}
