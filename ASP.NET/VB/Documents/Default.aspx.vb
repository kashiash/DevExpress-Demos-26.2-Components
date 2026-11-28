Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class _Default
        Inherits System.Web.UI.Page

        Private ReadOnly Property DocumentsApp() As DocumentsApp
            Get
                Return DocumentsApp.Instance
            End Get
        End Property

        Private ReadOnly Property SelectedFilter() As DocumentSource
            Get
                Dim result As DocumentSource = DocumentSource.All
                System.Enum.TryParse(Request.QueryString("filter"), result)
                Return result
            End Get
        End Property
        Private ReadOnly Property SelectedFilterText() As String
            Get
                Select Case SelectedFilter
                    Case DocumentSource.My
                        Return "My documents"
                    Case DocumentSource.Recent
                        Return "Recent documents"
                    Case DocumentSource.RTFDocs
                        Return "Rich text documents"
                    Case DocumentSource.Sheets
                        Return "Worksheet documents"
                End Select
                Return FilterMenu.SelectedItem.Text
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            PrepareUserMenu()
            Dim docBrowser As UserControls_DocumentBrowser = CType(LoadControl("~/UserControls/DocumentBrowser.ascx"), UserControls_DocumentBrowser)
            docBrowser.ID = "DocumentBrowserAll"
            docBrowser.FileSystemProvider = CreateFileSystemProvider()
            docBrowser.IsFilterApplied = SelectedFilter <> DocumentSource.All
            docBrowser.PanelName = SelectedFilterText
            docBrowser.SourceName = SelectedFilter
            CallbackPanel.Controls.Add(docBrowser)
        End Sub
        Protected Function CreateFileSystemProvider() As FileSystemProviderBase
            If SelectedFilter <> DocumentSource.All Then
                Dim queryProvider As New FilteredFileSystemProvider(DocumentsApp, "")
                queryProvider.FileQuery = DocumentsApp.FileSystem.GetFilesFromSource(SelectedFilter)
                Return queryProvider
            End If
            Return New GeneralFileSystemProvider(DocumentsApp, "Files")
        End Function
        Protected Sub PrepareUserMenu()
            If Not IsPostBack Then
                Dim userItem As DevExpress.Web.MenuItem = UserMenu.Items.FindByName("User")
                userItem.Text = DocumentsApp.User.CurrentUser.Name
                userItem.Image.Url = DocumentsApp.GetCurrentUserAvatarVirtPath()
            End If
        End Sub
        Protected Sub UserMenu_ItemClick(ByVal source As Object, ByVal e As MenuItemEventArgs)
            DocumentsApp.User.SignOut()
        End Sub
    End Class
End Namespace
