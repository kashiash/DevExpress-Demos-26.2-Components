Imports System
Imports System.IO
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.ASPxSpreadsheet
Imports DevExpress.Web.Office
Imports DevExpress.XtraSpreadsheet.Services.Implementation

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Documents_SpreadSheet
        Inherits PageBase

        Public Overrides ReadOnly Property UseResourceManager() As Boolean
            Get
                Return False
            End Get
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/worksheet_menu_orange.svg"
            loadingContainer.Title = "Spreadsheet"

            SpreadsheetRibbonUtils.HideFileTab(spreadSheet)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Title = Utils.GetPageTitle("Spreadsheet")
            ' View Mode emulation
            If Master.IsViewMode Then
                spreadSheet.SettingsView.Mode = SpreadsheetViewMode.Reading
                spreadSheet.ShowFormulaBar = False
            End If
            If Not IsPostBack Then
                Dim documentID = Request.QueryString("id")
                If Not OpenDocument(documentID) Then
                    Response.Redirect("DocumentErrorPage.aspx")
                End If
            End If
        End Sub

        Protected Function OpenDocument(ByVal documentID As String) As Boolean
            Dim itemID As Integer = -1
            If Not Integer.TryParse(documentID, itemID) Then
                Return False
            End If
            Dim item = DataHelper.FindDocument(itemID)
            If item Is Nothing Then
                Return False
            End If
            Dim data = item.Content.Data
            Dim documentFormat = (New FormatDetectorService()).DetectFormat(New MemoryStream(data))
            If documentFormat.Equals(DevExpress.Spreadsheet.DocumentFormat.Undefined) Then
                documentFormat = DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name)
            End If
            spreadSheet.Open(documentID & "&" & Guid.NewGuid().ToString(), documentFormat, Function() data)

            Return True
        End Function

        Protected Sub spreadSheet_Saving(ByVal source As Object, ByVal e As DocumentSavingEventArgs)
            Dim idStrs() As String = e.DocumentID.Split("&"c)
            Dim currentDocumentId As String = idStrs(0)

            Dim id_Renamed As Long = Long.Parse(currentDocumentId)

            Dim item = DataHelper.FindDocument(id_Renamed)
            If item IsNot Nothing Then
                DataHelper.UpdateDocumentItemBinaryContent(item, spreadSheet.SaveCopy(DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name)))
            End If
            e.Handled = True
        End Sub
    End Class

    Public NotInheritable Class SpreadsheetRibbonUtils

        Private Sub New()
        End Sub

        Public Shared Sub HideFileTab(ByVal spreadsheet As ASPxSpreadsheet.ASPxSpreadsheet)
            spreadsheet.CreateDefaultRibbonTabs(True)
            spreadsheet.RibbonTabs.RemoveAt(0)

            Dim gr As New SRFileCommonGroup()
            gr.Items.Add(New SRFileSaveCommand())
            gr.Items.Add(New SRFilePrintCommand())
            spreadsheet.RibbonTabs(0).Groups.Insert(0, gr)
            spreadsheet.ActiveTabIndex = 0
        End Sub
    End Class
End Namespace
