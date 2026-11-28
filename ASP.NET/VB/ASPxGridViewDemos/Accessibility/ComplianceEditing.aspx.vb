Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Accessibility_ComplianceEditing
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200)
            rblEditMode.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub rblEditMode_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            grid.SettingsEditing.Mode = DirectCast(System.Enum.Parse(GetType(GridViewEditingMode), rblEditMode.SelectedItem.Text), GridViewEditingMode)
        End Sub

        Protected Overrides Sub OnPreRender(ByVal e As EventArgs)
            MyBase.OnPreRender(e)
            Dim commandColumn = TryCast(grid.Columns(0), GridViewCommandColumn)
            commandColumn.Visible = Not Object.Equals(grid.SettingsEditing.Mode, GridViewEditingMode.Batch)
            grid.StartEdit(1)
        End Sub
    End Class
End Namespace
