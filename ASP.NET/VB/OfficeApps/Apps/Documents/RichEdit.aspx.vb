Imports System
Imports System.IO
Imports DevExpress.Web.ASPxRichEdit
Imports DevExpress.Web.Office
Imports DevExpress.XtraRichEdit
Imports DevExpress.XtraRichEdit.Services

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Documents_RichEdit
        Inherits PageBase

        Public Overrides ReadOnly Property UseResourceManager() As Boolean
            Get
                Return False
            End Get
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/rich_menu_orange.svg"
            loadingContainer.Title = "RichEdit"

            RichEditRibbonUtils.HideFileTab(richEdit)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Title = Utils.GetPageTitle("RichEdit")
            If Not IsPostBack Then
                Dim documentID As String = Request.QueryString("id")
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
            Dim documentFormat = GetDocumentFormat(data, item.Name)
            ' View Mode emulation
            If Master.IsViewMode Then
                Using ms As New MemoryStream()
                    ms.Write(data, 0, data.Length)
                    ms.Position = 0

                    Dim documentPreviewFilesFolder As String = DocumentsUtils.GetDocumentPreviewFilesFolderById(itemID)
                    Dim documentPreviewFileName As String = Path.Combine(documentPreviewFilesFolder, "preview")
                    Dim html As String
                    If Directory.Exists(documentPreviewFilesFolder) AndAlso File.Exists(documentPreviewFileName) Then
                        html = File.ReadAllText(documentPreviewFileName)
                    Else
                        Using server As New RichEditDocumentServer()
                            server.LoadDocument(ms, documentFormat)
                            html = server.HtmlText
                        End Using
                        If Not Directory.Exists(documentPreviewFilesFolder) Then
                            Directory.CreateDirectory(documentPreviewFilesFolder)
                        End If
                        File.WriteAllText(documentPreviewFileName, html)
                    End If
                    viewer.InnerHtml = html
                End Using

                viewerWrapper.Visible = True
                richEdit.Visible = False
            Else
                richEdit.Open(documentID & "&" & Guid.NewGuid().ToString(), documentFormat, Function() data)
                viewerWrapper.Visible = False
            End If
            Return True
        End Function

        Private Function GetDocumentFormat(ByVal data() As Byte, ByVal fileName As String) As DocumentFormat
            Using ms = New MemoryStream(data)
                Dim documentFormat As DocumentFormat = DevExpress.XtraRichEdit.DocumentFormat.Undefined
                Using server As New RichEditDocumentServer()
                    documentFormat = server.GetService(Of IFormatDetectorService)().DetectFormat(ms)
                End Using
                If documentFormat.Equals(DevExpress.XtraRichEdit.DocumentFormat.Undefined) Then
                    documentFormat = DocumentsUtils.GetRichEditDocumentFormatByExtension(fileName)
                End If
                Return documentFormat
            End Using
        End Function

        Protected Sub richEdit_Saving(ByVal source As Object, ByVal e As DocumentSavingEventArgs)
            Dim idStrs() As String = e.DocumentID.Split("&"c)
            Dim currentDocumentId As String = idStrs(0)

            Dim id_Renamed As Long = Long.Parse(currentDocumentId)

            Dim item = DataHelper.FindDocument(id_Renamed)
            If item IsNot Nothing Then
                DataHelper.UpdateDocumentItemBinaryContent(item, richEdit.SaveCopy(DocumentsUtils.GetRichEditDocumentFormatByExtension(item.Name)))
            End If
            e.Handled = True
        End Sub
    End Class

    Public NotInheritable Class RichEditRibbonUtils

        Private Sub New()
        End Sub

        Public Shared Sub HideFileTab(ByVal richEdit As ASPxRichEdit.ASPxRichEdit)
            richEdit.CreateDefaultRibbonTabs(True)
            richEdit.RibbonTabs.RemoveAt(0)
            Dim gr As New RERFileCommonGroup()
            gr.Items.Add(New RERSaveCommand())
            gr.Items.Add(New RERPrintCommand())
            richEdit.RibbonTabs(0).Groups.Insert(0, gr)
            richEdit.ActiveTabIndex = 0
        End Sub
    End Class
End Namespace
