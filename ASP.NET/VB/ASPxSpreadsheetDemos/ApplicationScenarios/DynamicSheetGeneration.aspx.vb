Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ApplicationScenarios_DynamicSheetGeneration
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            btnApply.Theme = DemoHelper.Instance.Theme

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 430, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            Dim isDocumentLoaded As Boolean = Not Page.IsPostBack
            If isDocumentLoaded Then
                InitializeReportParameters()
            End If

            Dim loanHelper As LoanAmortizationScheduleDemoHelper = New LoanAmortizationScheduleDemoHelper With {.LoanAmount = CDbl(LoanAmount.Number), .AnnualInterestRate = AnnualInterestRate.Number, .LoanPeriodInYears = CInt((LoanPeriodInYears.Number)), .NumberOfPayments = CInt((NumberOfPayments.Number)), .StartDate = CDate(StartDate.Value), .OptionalExtraPayments = CDbl(OptionalExtraPayments.Number)}
            loanHelper.PrepareSpreadsheetDocument(Spreadsheet.Document)
            SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
        End Sub
        Private Sub InitializeReportParameters()
            LoanAmount.Value = 19900
            AnnualInterestRate.Value = 0.055
            LoanPeriodInYears.Value = 2
            NumberOfPayments.Value = 12
            StartDate.Value = Date.Now
            OptionalExtraPayments.Value = 200
        End Sub
    End Class
End Namespace
