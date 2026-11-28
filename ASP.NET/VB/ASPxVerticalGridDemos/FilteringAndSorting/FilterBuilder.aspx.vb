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
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1516)
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme
            VerticalGrid.SettingsFilterControl.ViewMode = If(cbEnableTextTab.Checked, FilterControlViewMode.VisualAndText, FilterControlViewMode.Visual)
            VerticalGrid.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked
            VerticalGrid.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked

            If Not IsPostBack Then
                VerticalGrid.FilterExpression = "UnitsInStock > 40"
            End If
        End Sub
        Protected Sub VerticalGrid_FilterControlColumnsCreated(ByVal source As Object, ByVal e As FilterControlColumnsCreatedEventArgs)
            For Each col As String In columnsToRemove
                e.Columns.Remove(col)
            Next col
        End Sub
    End Class
End Namespace
