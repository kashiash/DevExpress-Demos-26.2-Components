Imports System
Imports DevExpress.Utils
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_BatchEditing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 410, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            Grid.SettingsPager.Mode = DirectCast(System.Enum.Parse(GetType(GridViewPagerMode), PagerModeCombo.Text, True), GridViewPagerMode)
            Grid.SettingsEditing.BatchEditSettings.EditMode = DirectCast(System.Enum.Parse(GetType(GridViewBatchEditMode), EditModeCombo.Text, True), GridViewBatchEditMode)
            Grid.SettingsEditing.BatchEditSettings.StartEditAction = DirectCast(System.Enum.Parse(GetType(GridViewBatchStartEditAction), StartEditActionCombo.Text, True), GridViewBatchStartEditAction)
            Grid.SettingsEditing.BatchEditSettings.HighlightDeletedRows = cbHighlightDeletedRows.Checked
            Grid.SettingsEditing.BatchEditSettings.KeepChangesOnCallbacks = If(cbKeepChanges.Checked, DefaultBoolean.True, DefaultBoolean.False)
        End Sub
    End Class
End Namespace
