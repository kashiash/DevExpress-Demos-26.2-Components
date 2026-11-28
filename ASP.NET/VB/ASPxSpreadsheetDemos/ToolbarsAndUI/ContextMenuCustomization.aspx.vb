Imports System
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.Office
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ToolbarsAndUI_ContextMenuCustomization
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not Page.IsPostBack Then
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "ContextMenu.xlsx")
                Spreadsheet.Open(filePath)
            End If
        End Sub
        Protected Sub Callback_Callback(ByVal source As Object, ByVal e As CallbackEventArgs)
            Dim activeWorksheet As Worksheet = Spreadsheet.Document.Worksheets.ActiveWorksheet
            Dim rowIndex As Integer = activeWorksheet.Selection.TopRowIndex + 1
            Dim discountInfoRange As CellRange = activeWorksheet.Range("J" & rowIndex & ":N" & rowIndex)
            Dim resultFormat As String = "{0} to {4} units - {1}, <br /> {2} units or more - {3}"
            Dim cellValues() As String = discountInfoRange.ExistingCells.Select(Function(c, index)If(index Mod 2 = 0, c.Value.ToString(), c.DisplayText)).ToArray()
            e.Result = String.Format(resultFormat, cellValues)
        End Sub
    End Class
End Namespace
