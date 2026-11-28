Imports System
Imports System.Web
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Layout_Document
        Inherits MasterPage

        Public ReadOnly Property IsViewMode() As Boolean
            Get
                Return DocumentEditLink.Visible
            End Get
        End Property

        Public Function GetLoadingContainer() As LoadingContainer
            Return LoadingContainer
        End Function
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Dim currentDocumentId = Request.QueryString("id")

                Dim id_Renamed As Integer = -1
                If Integer.TryParse(currentDocumentId, id_Renamed) Then
                    Dim item = DataHelper.FindDocument(id_Renamed)
                    If item IsNot Nothing Then
                        DocumentTitleLabel.Text = item.Name
                        Dim queryParams = HttpUtility.ParseQueryString(Request.Url.Query)
                        If String.IsNullOrEmpty(queryParams("edit")) Then
                            queryParams.Add("edit", "true")
                            DocumentEditLink.NavigateUrl = Request.Url.AbsolutePath & "?" & queryParams.ToString()
                            DocumentEditLink.Visible = True
                        Else
                            queryParams.Remove("edit")
                            DocumentBackLink.NavigateUrl = Request.Url.AbsolutePath & "?" & queryParams.ToString()
                        End If
                    End If
                End If
            End If
        End Sub
    End Class
End Namespace
