using System;
using DevExpress.Utils;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class GridEditing_BatchEditing : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 410,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            Grid.SettingsPager.Mode = (GridViewPagerMode)Enum.Parse(typeof(GridViewPagerMode), PagerModeCombo.Text, true);
            Grid.SettingsEditing.BatchEditSettings.EditMode = (GridViewBatchEditMode)Enum.Parse(typeof(GridViewBatchEditMode), EditModeCombo.Text, true);
            Grid.SettingsEditing.BatchEditSettings.StartEditAction = (GridViewBatchStartEditAction)Enum.Parse(typeof(GridViewBatchStartEditAction), StartEditActionCombo.Text, true);
            Grid.SettingsEditing.BatchEditSettings.HighlightDeletedRows = cbHighlightDeletedRows.Checked;
            Grid.SettingsEditing.BatchEditSettings.KeepChangesOnCallbacks = cbKeepChanges.Checked ? DefaultBoolean.True : DefaultBoolean.False;
        }
    }
}
