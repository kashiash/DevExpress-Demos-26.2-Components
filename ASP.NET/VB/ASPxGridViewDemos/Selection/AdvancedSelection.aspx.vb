Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Selection_AdvancedSelection
        Inherits Page

        Private ReadOnly Property ComandColumn() As GridViewCommandColumn
            Get
                Return CType(grid.Columns(0), GridViewCommandColumn)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                selectAllMode.DataSource = System.Enum.GetValues(GetType(GridViewSelectAllCheckBoxMode))
                selectAllMode.DataBind()
                selectAllMode.SelectedIndex = 1
            End If
            selectAllMode.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub GridView_CustomJSProperties(ByVal sender As Object, ByVal e As ASPxGridViewClientJSPropertiesEventArgs)
            e.Properties("cpVisibleRowCount") = grid.VisibleRowCount
            e.Properties("cpFilteredRowCountWithoutPage") = GetFilteredRowCountWithoutPage()
        End Sub
        Protected Sub SelectAllMode_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            grid.Selection.UnselectAll()
            ComandColumn.SelectAllCheckboxMode = DirectCast(System.Enum.Parse(GetType(GridViewSelectAllCheckBoxMode), selectAllMode.Text), GridViewSelectAllCheckBoxMode)
        End Sub

        Protected Function GetFilteredRowCountWithoutPage() As Integer
            Dim selectedRowsOnPage As Integer = 0
            For Each key In grid.GetCurrentPageRowValues("CustomerID")
                If grid.Selection.IsRowSelectedByKey(key) Then
                    selectedRowsOnPage += 1
                End If
            Next key
            Return grid.Selection.FilteredCount - selectedRowsOnPage
        End Function
    End Class
End Namespace
