Imports System
Imports System.Web.UI
Imports System.Linq
Imports DevExpress.Web
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_EditForm
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                grid.StartEdit(2)
            End If

            chkNewRowLocation.Theme = DemoHelper.Instance.Theme
            chkMemoLocation.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub chkMemoLocation_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim layoutItem = FindNotesLayoutItem()
            If chkMemoLocation.Checked Then
                layoutItem.VisibleIndex = 5
                layoutItem.Width = Unit.Percentage(100)
            Else
                layoutItem.VisibleIndex = 2
                layoutItem.Width = Unit.Empty
            End If
        End Sub
        Private Function FindNotesLayoutItem() As GridViewColumnLayoutItem
            Return grid.EditFormLayoutProperties.Items.OfType(Of GridViewColumnLayoutItem)().First(Function(item) item.ColumnName = "Notes")
        End Function
        Protected Sub chkNewRowLocation_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            grid.SettingsEditing.NewItemRowPosition = If(chkNewRowLocation.Checked, GridViewNewItemRowPosition.Bottom, GridViewNewItemRowPosition.Top)
        End Sub
    End Class
End Namespace
