Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports OfficeApps.Model

Namespace DevExpress.Web.Demos
    Public Class DocumentsProviderConfiguration
        Inherits FileSystemProviderConfiguration(Of DocumentItem)

        Private Property DataProvider() As DataProvider

        Public Sub New(ByVal dataProvider As DataProvider)
            Me.DataProvider = dataProvider
            InitializeFieldNames()
        End Sub

        Public Overrides ReadOnly Property Items() As IQueryable(Of DocumentItem)
            Get
                Return DataProvider.Documents
            End Get
        End Property

        Public Overrides Sub AddItem(ByVal item As DocumentItem, ByVal content() As Byte)
            item.CreationTime = Date.UtcNow
            If Not item.IsFolder Then
                Dim contentItem = DataProvider.CreateDocumentBinaryContentItem()
                contentItem.Data = content
                DataProvider.AddDocumentBinaryContentItem(contentItem)
                item.Content = contentItem
            End If
            DataProvider.AddDocumentItem(item)
        End Sub
        Public Overrides Sub DeleteItem(ByVal item As DocumentItem)
            If item.IsFolder Then
                For Each childItem In item.ChildItems.ToList()
                    DeleteItem(childItem)
                Next childItem
            Else
                DataProvider.DeleteDocumentBinaryContentItem(item.Content)
            End If
            DataProvider.DeleteDocumentItem(item)
        End Sub
        Public Overrides Sub SaveChanges()
            DataProvider.SaveChanges()
        End Sub

        Private Sub InitializeFieldNames()
            KeyFieldName = "ID"
            ParentFolderFieldName = "ParentItem"
            NameFieldName = "Name"
            IsFolderFieldName = "IsFolder"
            FileBinaryContentFieldName = "Content.Data"
            LastWriteTimeFieldName = "LastWriteTime"
            FileSizeFieldName = "ContentSize"
        End Sub
    End Class
End Namespace
