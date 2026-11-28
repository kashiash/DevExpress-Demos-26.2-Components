Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Documents_Document
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not String.IsNullOrEmpty(Request.QueryString("new")) Then
                Dim docType As String = Request.QueryString("new")

                Dim parentId? As Long = Nothing
                If Not String.IsNullOrEmpty(Request.QueryString("parentid")) Then
                    parentId = Long.Parse(Request.QueryString("parentid"))
                End If
                If docType = DocumentsUtils.RtfDocType Then

                    Dim id_Renamed = DocumentsUtils.CreateNewRtf(parentId)
                    Response.Redirect("RichEdit.aspx?id=" & id_Renamed.ToString() & "&edit=true")
                End If
                If docType = DocumentsUtils.SheetDocType Then

                    Dim id_Renamed = DocumentsUtils.CreateNewSheet(parentId)
                    Response.Redirect("Spreadsheet.aspx?id=" & id_Renamed.ToString() & "&edit=true")
                Else
                    Response.Redirect("Default.aspx")
                End If
            ElseIf Not String.IsNullOrEmpty(Request.QueryString("id")) Then

                Dim id_Renamed As Long = Long.Parse(Request.QueryString("id"))
                Dim docType = DocumentsUtils.GetDocumentTypeById(id_Renamed)
                If docType = DocumentsUtils.RtfDocType Then
                    Response.Redirect("RichEdit.aspx?id=" & id_Renamed.ToString())
                ElseIf docType = DocumentsUtils.SheetDocType Then
                    Response.Redirect("Spreadsheet.aspx?id=" & id_Renamed.ToString())
                Else
                    DocumentsUtils.DownloadDocumentById(Me, id_Renamed)
                End If
            End If
        End Sub
    End Class
End Namespace
