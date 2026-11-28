Imports DevExpress.Web
Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Editing_BatchEditing
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.SettingsEditing.BatchEditSettings.EditMode = DirectCast(System.Enum.Parse(GetType(CardViewBatchEditMode), EditModeCombo.Text, True), CardViewBatchEditMode)
            CardView.SettingsEditing.BatchEditSettings.StartEditAction = DirectCast(System.Enum.Parse(GetType(GridViewBatchStartEditAction), StartEditActionCombo.Text, True), GridViewBatchStartEditAction)
            CardView.SettingsEditing.BatchEditSettings.HighlightDeletedCards = cbHighlightDeletedCards.Checked
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            StartEditActionCombo.Theme = DemoHelper.Instance.Theme
            EditModeCombo.Theme = DemoHelper.Instance.Theme
            cbHighlightDeletedCards.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class

End Namespace
