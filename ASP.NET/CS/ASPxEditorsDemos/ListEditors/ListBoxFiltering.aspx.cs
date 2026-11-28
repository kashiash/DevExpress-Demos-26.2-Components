using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ListEditors_ListBoxFiltering: System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(340);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 318,
                RightBlockWidth = 390,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            bool useCustomFilteringEditor = useCustomFilteringEditorCheckBox.Checked;
            ListEditSelectionMode selectionMode = (ListEditSelectionMode)Enum.Parse(typeof(ListEditSelectionMode), selectionModeComboBox.Value.ToString());
            bool enableSelectAll = enableSelectAllCheckBox.Checked;
            bool enableCallbackMode = enableCallbackModeCheckBox.Checked;

            enableSelectAllCheckBox.Enabled = selectionMode.Equals(ListEditSelectionMode.CheckColumn);
            enableCallbackModeCheckBox.Enabled = selectionMode.Equals(ListEditSelectionMode.Single);
            if(!enableSelectAllCheckBox.Enabled)
                enableSelectAllCheckBox.Checked = false;
            if(!enableCallbackModeCheckBox.Enabled)
                enableCallbackModeCheckBox.Checked = false;

            listBox.FilteringSettings.CustomEditorID = useCustomFilteringEditor ? "customFilteringEditor" : "";
            listBox.SelectionMode = selectionMode;
            listBox.EnableSelectAll = enableSelectAll;
            listBox.EnableCallbackMode = enableCallbackMode;
            customFilteringEditor.Visible = useCustomFilteringEditor;
        }
    }
}
