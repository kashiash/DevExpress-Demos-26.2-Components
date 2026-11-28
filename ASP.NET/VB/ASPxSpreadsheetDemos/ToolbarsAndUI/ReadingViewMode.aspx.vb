Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.ASPxSpreadsheet
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ToolbarsAndUI_ReadingViewMode
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not Page.IsPostBack Then
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "ViewMode.xlsx")
                Spreadsheet.Open(filePath)
                PrepareSpreadsheetControl(Spreadsheet.SettingsView.Mode)
            End If
        End Sub

        Protected Sub Spreadsheet_ViewModeChanging(ByVal sender As Object, ByVal e As ViewModeChangingEventArgs)
            PrepareSpreadsheetControl(e.NewMode)
        End Sub

        Private Sub PrepareSpreadsheetControl(ByVal mode As SpreadsheetViewMode)
            Dim readingViewIsOn As Boolean = mode.Equals(SpreadsheetViewMode.Reading)

            Spreadsheet.ShowFormulaBar = Not readingViewIsOn
            Spreadsheet.ShowSheetTabs = Not readingViewIsOn

            If readingViewIsOn Then
                Spreadsheet.CreateDefaultRibbonTabs(True)
                Dim readingViewTab As RibbonTab = Spreadsheet.RibbonTabs.Find(Function(tab) tab.GetType() Is GetType(SRReadingViewTab))
                If readingViewTab IsNot Nothing Then
                    readingViewTab.Groups(0).Items.Add(New SRFullScreenCommand())
                End If
            Else
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
                Spreadsheet.ActiveTabIndex = 6
            End If
        End Sub
    End Class
End Namespace
