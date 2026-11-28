Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class FileManager_CustomFilterAPI
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            FileManager.CustomFileSystemProvider = New CustomFileSystemProvider(FileManager.Settings.RootFolder)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)

        End Sub
        Protected Sub FileManager_FileUploading(ByVal sender As Object, ByVal e As FileManagerFileUploadEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub FileManager_ItemRenaming(ByVal sender As Object, ByVal e As FileManagerItemRenameEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub FileManager_ItemMoving(ByVal sender As Object, ByVal e As FileManagerItemMoveEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub FileManager_ItemDeleting(ByVal sender As Object, ByVal e As FileManagerItemDeleteEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub FileManager_FolderCreating(ByVal sender As Object, ByVal e As FileManagerFolderCreateEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub FileManager_ItemCopying(ByVal sender As Object, ByVal e As FileManagerItemCopyEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Private Sub ValidateSiteEdit(ByVal e As FileManagerActionEventArgsBase)
            e.Cancel = Utils.IsSiteMode
            e.ErrorText = Utils.GetReadOnlyMessageText()
        End Sub

        Protected Sub FileManager_CustomCallback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            FileManager.FilterBoxText = String.Empty
            If String.IsNullOrEmpty(e.Parameter) Then
                FileManager.FileListCustomFilter = String.Empty
                FileManager.FileListCustomFilterBreadcrumbsText = String.Empty
            Else
                Dim filterArgs() As String = e.Parameter.Split("|"c)
                FileManager.FileListCustomFilter = filterArgs(0)
                FileManager.FileListCustomFilterBreadcrumbsText = filterArgs(1)
            End If
        End Sub
    End Class
End Namespace
