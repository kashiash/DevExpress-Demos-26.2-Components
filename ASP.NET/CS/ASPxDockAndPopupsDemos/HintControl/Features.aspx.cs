using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class HintControl_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(700);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            ASPxHint[] hints = { hintBottom, hintLeft, hintRight, hintTop };

            foreach(var hint in hints) {
                hint.Animation = chAnimation.Checked;
                hint.ShowCallout = chShowCallout.Checked;
                hint.Title = chShowTitle.Checked ? "Hint title" : "";
                hint.AppearAfter = int.Parse(tbAppearAfter.Text);
                hint.DisappearAfter = int.Parse(tbDisappearAfter.Text);
                hint.TriggerAction = (HintTriggerAction)Enum.Parse(typeof(HintTriggerAction), ddlTrigger.SelectedItem.Value.ToString());
            }
        }
    }
}
