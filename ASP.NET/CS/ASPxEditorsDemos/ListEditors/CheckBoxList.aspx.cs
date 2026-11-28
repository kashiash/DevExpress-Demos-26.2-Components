using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ListEditors_CheckBoxList : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(530);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            checkBoxList.RepeatLayout = (RepeatLayout)Enum.Parse(typeof(RepeatLayout), cmbRepeatLayout.Text);
            checkBoxList.RepeatDirection = (RepeatDirection)Enum.Parse(typeof(RepeatDirection), cmbDirection.Text);
            checkBoxList.RepeatColumns = (int)spnColumnCount.Number;
        }
    }
}
