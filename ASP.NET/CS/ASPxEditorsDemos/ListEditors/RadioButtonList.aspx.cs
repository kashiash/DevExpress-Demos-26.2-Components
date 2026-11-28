using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ListEditors_RadioButtonList : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            radioButtonList.RepeatLayout = (RepeatLayout)Enum.Parse(typeof(RepeatLayout), cmbRepeatLayout.Text);
            radioButtonList.RepeatDirection = (RepeatDirection)Enum.Parse(typeof(RepeatDirection), cmbDirection.Text);
            radioButtonList.RepeatColumns = (int)spnColumnCount.Number;
        }
    }
}
