Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ProductReports
        Inherits Page

        Public Enum ProductReportKind
            CategorySales
            IntervalGrouping
            AverageSales
            ProductSales
            MultipleSubtotals
            Top3Products
        End Enum

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                UpdatePivotGridFieldLayout()
            End If
            tblDemoKind.Theme = DemoHelper.Instance.Theme
            ddlIntervalGrouping.Theme = DemoHelper.Instance.Theme
            cbProductSales.Theme = DemoHelper.Instance.Theme
            cbShowOthers.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub pivotGrid_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            If e.Parameters = "UpdateLayout" Then
                UpdatePivotGridFieldLayout()
            End If
        End Sub
        Private Sub UpdatePivotGridFieldLayout()
            Dim index As Integer = If(tblDemoKind.SelectedIndex > -1, tblDemoKind.SelectedIndex, 0)
            ChangePivotGridFieldLayout(CType(index, ProductReportKind))
        End Sub
        Private Sub ChangePivotGridFieldLayout(ByVal kind As ProductReportKind)
            pivotGrid.BeginUpdate()
            For Each field As PivotGridField In pivotGrid.Fields
                field.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea
                field.SortOrder = DevExpress.XtraPivotGrid.PivotSortOrder.Ascending
            Next field
            ddlIntervalGrouping.ClientVisible = kind = ProductReportKind.IntervalGrouping
            pivotGrid.JSProperties("cp_ddlIntervalGroupingVisible") = kind = ProductReportKind.IntervalGrouping
            cbProductSales.ClientVisible = kind = ProductReportKind.ProductSales
            pivotGrid.JSProperties("cp_cbProductSalesVisible") = kind = ProductReportKind.ProductSales
            cbShowOthers.ClientVisible = kind = ProductReportKind.Top3Products
            pivotGrid.JSProperties("cp_cbShowOthersVisible") = kind = ProductReportKind.Top3Products

            fieldSales.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea
            fieldCategory.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
            fieldCategory.AreaIndex = 0
            fieldCategory.TotalsVisibility = DevExpress.XtraPivotGrid.PivotTotalsVisibility.AutomaticTotals
            fieldAvgSale.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea
            fieldMinSale.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea
            fieldAvgSale.Visible = kind = ProductReportKind.AverageSales
            fieldMinSale.Visible = kind = ProductReportKind.AverageSales
            fieldProduct.SortBySummaryInfo.FieldName = ""
            fieldProduct.TopValueCount = 0

            Select Case kind
                Case ProductReportKind.CategorySales
                Case ProductReportKind.IntervalGrouping
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                    fieldProduct.AreaIndex = 1
                    ApplyIntervalGrouping()
                Case ProductReportKind.AverageSales
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                    fieldQuarter.AreaIndex = 0
                Case ProductReportKind.ProductSales
                    If Not cbProductSales.Checked Then
                        fieldCategory.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea
                    End If
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                Case ProductReportKind.MultipleSubtotals
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                    fieldProduct.AreaIndex = 1
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                    fieldYear.AreaIndex = 0
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                    fieldQuarter.AreaIndex = 1
                    fieldCategory.TotalsVisibility = DevExpress.XtraPivotGrid.PivotTotalsVisibility.CustomTotals
                Case ProductReportKind.Top3Products
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea
                    fieldProduct.AreaIndex = 1
                    fieldProduct.SortBySummaryInfo.FieldName = "ProductSales"
                    fieldProduct.SortBySummaryInfo.SummaryType = DevExpress.Data.PivotGrid.PivotSummaryType.Sum
                    fieldProduct.SortOrder = DevExpress.XtraPivotGrid.PivotSortOrder.Descending
                    fieldProduct.TopValueCount = 3
                    fieldProduct.TopValueShowOthers = cbShowOthers.Checked
            End Select
            pivotGrid.Width = If(kind = ProductReportKind.AverageSales, Unit.Empty, Unit.Percentage(100))
            pivotGrid.EndUpdate()
        End Sub
        Private Sub ApplyIntervalGrouping()
            fieldMonth.Visible = ddlIntervalGrouping.SelectedIndex > 1
            Select Case ddlIntervalGrouping.SelectedIndex
                Case 0
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                Case 1
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                Case 2
                    fieldMonth.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                Case 3
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
                    fieldMonth.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea
            End Select
        End Sub
    End Class
End Namespace
