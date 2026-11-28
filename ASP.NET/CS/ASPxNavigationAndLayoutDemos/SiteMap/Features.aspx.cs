using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class SiteMap_Features : Page {
        RepeatDirection CurrentRepeatDirection {
            get {
                return (RepeatDirection)Enum.Parse(typeof(RepeatDirection),
                    RepeatDirectionComboBox.SelectedItem.Value.ToString());
            }
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 322,
                RightBlockWidth = 342,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            ApplyButton.Theme = DemoHelper.Instance.Theme;
        }

        protected void ApplyButton_Click(object sender, EventArgs e) {
            SetProperties();
        }

        protected void RepeatDirectionComboBox_SelectedIndexChanged(object sender, EventArgs e) {
            SetProperties();
        }

        protected void SetProperties() {
            SiteMapControl.ColumnCount = Convert.ToByte(ColumnCountSpinEdit.Value);
            SiteMapControl.MaximumDisplayLevels = Convert.ToByte(MaximumDisplayLevelsSpinEdit.Value);
            SiteMapControl.RepeatDirection = CurrentRepeatDirection;
        }
    }
}
