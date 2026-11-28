Imports System
Imports System.Web.UI
Imports DevExpress.Data
Imports DevExpress.Web.Demos
Imports DevExpress.Web
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class PopupMenu
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Utils.RegisterCssLink(Me, "~/Menu/CSS/PopupMenu.css")
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 332, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            ASPxPopupMenu1.PopupAction = DirectCast(System.Enum.Parse(GetType(PopupAction), ddlPopupAction.SelectedItem.Value.ToString()), PopupAction)
            ASPxPopupMenu1.PopupHorizontalAlign = DirectCast(System.Enum.Parse(GetType(PopupHorizontalAlign), ddlHorizontalAlign.SelectedItem.Value.ToString()), PopupHorizontalAlign)
            ASPxPopupMenu1.PopupVerticalAlign = DirectCast(System.Enum.Parse(GetType(PopupVerticalAlign), ddlVerticalAlign.SelectedItem.Value.ToString()), PopupVerticalAlign)
        End Sub

        Protected Sub ASPxPopupMenu1_ItemClick(ByVal sender As Object, ByVal e As MenuItemEventArgs)
            If e.Item Is Nothing Then
                Return
            End If
            GridView1.ClearSort()
            Dim clickedColumn As GridViewDataColumn = CType(GridView1.Columns(e.Item.Name), GridViewDataColumn)
            GridView1.SortBy(clickedColumn, ColumnSortOrder.Ascending)
        End Sub

        Protected Sub GridView1_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            For Each column As GridViewColumn In GridView1.Columns
                Dim dataColumn As GridViewDataColumn = TryCast(column, GridViewDataColumn)
                column.CellStyle.Font.Bold = dataColumn.SortOrder <> ColumnSortOrder.None
            Next column
        End Sub
    End Class
End Namespace
