Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Mvc

Namespace DevExpress.Web.Demos
    Partial Public Class CustomerReports
        Inherits Page

        Public Enum CustomerReportKind
            Customers
            Top2Products
            Top10Customers
        End Enum

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            pivotGrid.DataSource = NorthwindDataProvider.GetCustomerReports()
            If Not IsPostBack Then
                pivotGrid.CollapseAll()
                UpdatePivotGridLayout()
            End If
            tblDemoKind.Theme = DemoHelper.Instance.Theme
        End Sub
        Private Sub UpdatePivotGridLayout()
            Dim index As Integer = If(tblDemoKind.SelectedIndex > -1, tblDemoKind.SelectedIndex, 0)
            ChangePivotGridFieldLayout(CType(index, CustomerReportKind))
        End Sub
        Private Sub ChangePivotGridFieldLayout(ByVal kind As CustomerReportKind)
            pivotGrid.BeginUpdate()
            fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
            fieldYear.AreaIndex = 0
            fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
            fieldQuarter.AreaIndex = 1
            fieldProductAmount.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea
            fieldCompanyName.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
            fieldCompanyName.AreaIndex = 0
            fieldCompanyName.SortOrder = If(kind = CustomerReportKind.Top10Customers, DevExpress.XtraPivotGrid.PivotSortOrder.Descending, DevExpress.XtraPivotGrid.PivotSortOrder.Ascending)
            fieldCompanyName.TopValueCount = 0
            fieldCompanyName.SortBySummaryInfo.FieldName = ""
            fieldProductName.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea
            fieldProductName.SortOrder = If(kind = CustomerReportKind.Top2Products, DevExpress.XtraPivotGrid.PivotSortOrder.Descending, DevExpress.XtraPivotGrid.PivotSortOrder.Ascending)
            fieldProductName.TopValueCount = 0
            fieldProductName.SortBySummaryInfo.FieldName = ""


            Select Case kind
                Case CustomerReportKind.Customers
                Case CustomerReportKind.Top2Products
                    fieldProductName.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                    fieldProductName.TopValueCount = 2
                    fieldProductName.SortBySummaryInfo.Field = fieldProductAmount
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea
                    fieldYear.Area = fieldQuarter.Area
                Case CustomerReportKind.Top10Customers
                    fieldCompanyName.TopValueCount = 10
                    fieldCompanyName.SortBySummaryInfo.Field = fieldProductAmount
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea
                    fieldYear.Area = fieldQuarter.Area
            End Select
            pivotGrid.EndUpdate()
        End Sub

        Protected Sub pivotGrid_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            If e.Parameters = "UpdatePivotLayout" Then
                UpdatePivotGridLayout()
            End If
        End Sub
    End Class
End Namespace
