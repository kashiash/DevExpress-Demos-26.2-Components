using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class CloudControl_Appearance : Page {
        string UserControlName {
            get {
                string name = Request.QueryString["Name"];
                return name == null ? string.Empty : name;
            }
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(560);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 280,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            DataBind();
            string itemName = "Appearances/" + UserControlName + ".ascx";
            MenuItem selectedItem = OptionsMenu.Items.FindByName(itemName);
            if(selectedItem == null)
                selectedItem = OptionsMenu.Items[0];
            AppearancesPlaceHolder.Controls.Add(LoadControl(selectedItem.Name));
        }
    }
}
