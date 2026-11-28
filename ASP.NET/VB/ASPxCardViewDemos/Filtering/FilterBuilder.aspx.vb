Imports System
Imports DevExpress.Web
Imports System.Web.UI
Imports System.Collections.Generic
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterBuilder
        Inherits Page

        Private columnsToRemove As New List(Of String)() From {"CategoryID", "ProductID", "SupplierID", "Supplier.SupplierID", "Supplier.HomePage", "Category.CategoryID", "EAN13"}

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.SettingsFilterControl.ViewMode = If(cbEnableTextTab.Checked, FilterControlViewMode.VisualAndText, FilterControlViewMode.Visual)
            CardView.SettingsFilterControl.AllowHierarchicalColumns = cbAllowHierarchicalColumns.Checked
            CardView.SettingsFilterControl.ShowAllDataSourceColumns = cbShowAddDataSourceColumns.Checked

            If Not IsPostBack Then
                CardView.FilterExpression = "Category.CategoryName = 'Beverages'"
            End If
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            cbShowAddDataSourceColumns.Theme = DemoHelper.Instance.Theme
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme
            cbAllowHierarchicalColumns.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub CardView_FilterControlColumnsCreated(ByVal source As Object, ByVal e As FilterControlColumnsCreatedEventArgs)
            For Each col As String In columnsToRemove
                e.Columns.Remove(col)
            Next col
        End Sub
    End Class
End Namespace
