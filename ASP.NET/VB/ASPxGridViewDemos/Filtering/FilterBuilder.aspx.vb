Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Collections.Generic
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterBuilder
        Inherits Page

        Private columnsToRemove As New List(Of String)() From {"CategoryID", "ProductID", "SupplierID", "Supplier.SupplierID", "Supplier.HomePage", "Category.CategoryID", "EAN13"}

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400)
            grid.SettingsFilterControl.ViewMode = If(cbEnableTextTab.Checked, FilterControlViewMode.VisualAndText, FilterControlViewMode.Visual)
            grid.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked
            grid.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked

            If Not IsPostBack Then
                grid.FilterExpression = "Category.CategoryName = 'Beverages'"
            End If

            cbEnableTextTab.Theme = DemoHelper.Instance.Theme
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub grid_FilterControlColumnsCreated(ByVal source As Object, ByVal e As FilterControlColumnsCreatedEventArgs)
            For Each col As String In columnsToRemove
                e.Columns.Remove(col)
            Next col
        End Sub
    End Class
End Namespace
