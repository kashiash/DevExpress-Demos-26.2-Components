Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Editing_BatchEditing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            StartEditActionCombo.Theme = DemoHelper.Instance.Theme
            cbHighlightDeletedItems.Theme = DemoHelper.Instance.Theme
            VerticalGrid.Settings.HeaderAreaWidth = If(Utils.IsLargeTheme, 170, 150)
            VerticalGrid.SettingsEditing.BatchEditSettings.StartEditAction = DirectCast(System.Enum.Parse(GetType(GridViewBatchStartEditAction), StartEditActionCombo.Text, True), GridViewBatchStartEditAction)
            VerticalGrid.SettingsEditing.BatchEditSettings.HighlightDeletedRecords = cbHighlightDeletedItems.Checked
        End Sub
    End Class
End Namespace
