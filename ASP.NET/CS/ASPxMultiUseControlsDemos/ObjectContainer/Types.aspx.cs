using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ObjectContainer_Types : Page {
        string UserControlName {
            get {
                string name = Request.QueryString["Name"];
                return name == null ? string.Empty : name;
            }
        }
        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(460);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 280,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            DataBind();
            string itemName = "ObjectTypes/" + UserControlName + ".ascx";
            var selectedItem = mSelector.Items.FindByName(itemName);
            if (selectedItem == null)
                selectedItem = mSelector.Items[0];
            phAppearances.Controls.Add(LoadControl(selectedItem.Name));
        }
    }
}
