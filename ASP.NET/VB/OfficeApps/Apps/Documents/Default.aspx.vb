Imports DevExpress.Web
Imports System
Imports System.Linq
Imports System.Web.UI.WebControls
Imports OfficeApps.Model

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Documents_Default
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Master.GetMobileSearchBox().NullText = "Search in Documents"
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/bar-docs-selected.svg"
            loadingContainer.Title = "Documents"
            Title = Utils.GetPageTitle("Documents")

            If Utils.IsSiteMode Then
                fileManager.Settings.ThumbnailFolder = SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ThumbnailsTempFolder)
            End If

            fileManager.CustomFileSystemProvider = DocumentsUtils.CreateDocumentsFileSystemProvider()
            fileManager.StylesDetailsView.CommandColumn.Width = Unit.Pixel(5)
            Dim dropDownItem = CType(fileManager.SettingsToolbar.Items(0), FileManagerToolbarCustomDropDownButton)
            dropDownItem.Items(1).CommandName = DocumentsUtils.RtfDocType
            dropDownItem.Items(2).CommandName = DocumentsUtils.SheetDocType
        End Sub

        Protected Function GetFilesCountByFilterName(ByVal filterName As String) As Integer
            Return CType(fileManager.CustomFileSystemProvider, DatabaseFileSystemProvider(Of DocumentItem)).GetDataItemsByFilter(filterName, Nothing).Count() ' TODO use DataHelper and bind menu to model
        End Function

        Protected Sub fileManager_CustomThumbnail(ByVal source As Object, ByVal e As FileManagerThumbnailCreateEventArgs)
            Dim file = TryCast(e.Item, FileManagerFile)
            If file Is Nothing Then
                Return
            End If

            Dim url As String = DocumentsUtils.GetThumbnailUrl(file.Extension)

            If Not String.IsNullOrEmpty(url) Then
                e.ThumbnailImage.Url = ResolveUrl(url)
            End If
        End Sub

        Protected Function GetItemUrl(ByVal item As FileManagerItem) As String
            If TypeOf item Is FileManagerFolder Then
                Return "javascript:app.openCurrentFolder();"
            Else
                Return "Document.aspx?id=" & item.Id
            End If
        End Function

        Protected Sub fileManager_CustomFileInfoDisplayText(ByVal source As Object, ByVal e As FileManagerCustomFileInfoDisplayTextEventArgs)
            DocumentsUtils.FileManagerFormatDisplayTextEvent(source, e)
        End Sub

        Protected Sub fileManager_CustomCallback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            If String.IsNullOrEmpty(e.Parameter) Then
                fileManager.FileListCustomFilter = String.Empty
                fileManager.FileListCustomFilterBreadcrumbsText = String.Empty
                fileManager.FilterBoxText = String.Empty
            Else
                Dim filterArgs = e.Parameter.Split("|"c)
                Dim isFilterNotReset = filterArgs(0) = "DONOTRESET"
                Dim customFilter = If(isFilterNotReset, fileManager.FileListCustomFilter, filterArgs(0))

                fileManager.FileListCustomFilter = customFilter
                fileManager.FileListCustomFilterBreadcrumbsText = filterArgs(1)
                fileManager.FilterBoxText = If(isFilterNotReset, filterArgs(1), String.Empty)
            End If
        End Sub

        Protected Sub fileManager_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            e.Properties("cpHasFilter") = (Not String.IsNullOrEmpty(fileManager.FileListCustomFilter)) OrElse Not String.IsNullOrEmpty(fileManager.FilterBoxText)
        End Sub

        Protected Sub FilterCountersCallback_Callback(ByVal source As Object, ByVal e As CallbackEventArgs)
            Dim filters = { "Recent", "Docs", "Sheets", "Images", "Pdfs" }
            Dim counters = filters.Select(AddressOf GetFilesCountByFilterName)
            e.Result = String.Join("|", counters)
        End Sub

    End Class
End Namespace
