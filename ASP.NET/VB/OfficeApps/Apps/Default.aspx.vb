Imports DevExpress.Web
Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Home
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Title = Utils.GetPageTitle("")
            LoadingContainer.Title = "Office Apps"
            LoadingContainer.ImageUrl = "~/Content/Icons/office-apps.svg"
            homeLink.InnerText = Utils.DemoTitle

            If Utils.IsSiteMode Then
                fileManager.Settings.ThumbnailFolder = SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ThumbnailsTempFolder)
            End If

            fileManager.CustomFileSystemProvider = DocumentsUtils.CreateDocumentsFileSystemProvider()
            fileManager.FileListCustomFilter = "Recent"
        End Sub

        Protected Sub fileManager_CustomThumbnail(ByVal source As Object, ByVal e As FileManagerThumbnailCreateEventArgs)
            Dim file = TryCast(e.Item, FileManagerFile)
            If file Is Nothing Then
                Return
            End If

            Dim url As String = DocumentsUtils.GetThumbnailUrl(file.Extension, True)

            If Not String.IsNullOrEmpty(url) Then
                e.ThumbnailImage.Url = ResolveUrl(url)
            End If
        End Sub

        Protected Sub fileManager_CustomFileInfoDisplayText(ByVal source As Object, ByVal e As FileManagerCustomFileInfoDisplayTextEventArgs)
            DocumentsUtils.FileManagerFormatDisplayTextEvent(source, e)
        End Sub
    End Class
End Namespace
