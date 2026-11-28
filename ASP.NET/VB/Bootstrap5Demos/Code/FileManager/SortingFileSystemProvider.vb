Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Linq.Expressions
Imports System.Web
Imports System.Web.Hosting
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class FileManagerSortOptions
        Public Sub New()
            ItemProperty = "Name"
            IsAscendingOrder = True
        End Sub
        Public Property ItemProperty() As String
        Public Property IsAscendingOrder() As Boolean
    End Class

    Public Class SortingFileSystemProvider
        Inherits PhysicalFileSystemProvider

        Public Sub New(ByVal rootFolder As String)
            MyBase.New(rootFolder)
        End Sub

        Protected ReadOnly Property SortOptions() As FileManagerSortOptions
            Get
                Dim options = HttpContext.Current.Session("FileManagerSortOptions")
                Return If(options IsNot Nothing, DirectCast(options, FileManagerSortOptions), New FileManagerSortOptions())
            End Get
        End Property

        Public Overrides Function GetFiles(ByVal folder As FileManagerFolder) As IEnumerable(Of FileManagerFile)
            Return GetSortedItems(MyBase.GetFiles(folder))
        End Function
        Public Overrides Function GetFolders(ByVal parentFolder As FileManagerFolder) As IEnumerable(Of FileManagerFolder)
            Dim folders As IEnumerable(Of FileManagerFolder) = MyBase.GetFolders(parentFolder)
            Dim sortExpression As Func(Of FileManagerFolder, Object) = Nothing
            If SortOptions.ItemProperty.Equals("Length") Then
                sortExpression = Function(folder) GetFolderSize(folder)
            End If
            Return GetSortedItems(folders, sortExpression)
        End Function

        Private Function GetSortedItems(Of T)(ByVal items As IEnumerable(Of T), Optional ByVal sortExpression As Func(Of T, Object) = Nothing) As IEnumerable(Of T)
            If sortExpression Is Nothing Then
                sortExpression = GetSortByItemPropertyExpression(Of T)(SortOptions.ItemProperty)
            End If
            Return If(SortOptions.IsAscendingOrder, items.OrderBy(sortExpression), items.OrderByDescending(sortExpression))
        End Function
        Private Function GetSortByItemPropertyExpression(Of T)(ByVal propertyName As String) As Func(Of T, Object)
            Dim item = Expression.Parameter(GetType(T), "item")
            Dim prop = Expression.Property(item, propertyName)
            Return Expression.Lambda(Of Func(Of T, Object))(Expression.Convert(prop, GetType(Object)), item).Compile()
        End Function
        Private Function GetFolderSize(ByVal folder As FileManagerFolder) As Long
            Dim directoryInfo As New DirectoryInfo(HostingEnvironment.MapPath(folder.FullName))
            Dim filesInfo() As FileInfo = directoryInfo.GetFiles("*", SearchOption.AllDirectories)
            Dim folderSize As Long = 0
            For Each info As FileInfo In filesInfo
                folderSize += info.Length
            Next info
            Return folderSize
        End Function
    End Class
End Namespace
