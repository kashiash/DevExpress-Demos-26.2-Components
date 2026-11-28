Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web
Imports DevExpress.Data
Imports DevExpress.Data.Filtering
Imports DevExpress.Data.Filtering.Helpers
Imports DevExpress.Data.Linq
Imports DevExpress.Data.Linq.Helpers
Imports DevExpress.Web
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Public Class DatabaseFileSystemProvider(Of TModel As {Class, New})
        Inherits FileSystemProviderBase

        Private Property Config() As FileSystemProviderConfiguration(Of TModel)
        Private Property Data() As FileSystemDataProvider(Of TModel)

        Public Sub New(ByVal config As FileSystemProviderConfiguration(Of TModel))
            MyBase.New(String.Empty)
            Me.Config = config
            Data = New FileSystemDataProvider(Of TModel)(config)
        End Sub

        Public Overrides ReadOnly Property RootFolderDisplayName() As String
            Get
                Return Config.GetNameFieldValue(Data.RootItem)
            End Get
        End Property

        Public Overrides Function GetFiles(ByVal folder As FileManagerFolder) As IEnumerable(Of FileManagerFile)
            Dim folderId As Object = GetItemId(folder)
            Return Data.GetDocumentsInFolder(folderId).ToList().Select(Function(item) CreateFileManagerFile(item, folder))
        End Function
        Public Overrides Function GetFolders(ByVal parentFolder As FileManagerFolder) As IEnumerable(Of FileManagerFolder)
            Dim parentId As Object = TryGetItemId(parentFolder)
            Return Data.GetFolders(parentId, parentFolder.RelativeName).Select(Function(item) CreateFileManagerFolder(item, parentFolder))
        End Function

        Public Overrides Sub GetFilteredItems(ByVal args As FileManagerGetFilteredItemsArgs)
            args.Items = GetItemsByFilter(args.FileListCustomFilter, args.FilterBoxText)
        End Sub
        Private Function GetItemsByFilter(ByVal filterName As String, ByVal filterBoxFilter As String) As IEnumerable(Of FileManagerItem)
            Return GetDataItemsByFilter(filterName, filterBoxFilter).ToList().Select(Function(item) CreateFileManagerFile(item))
        End Function
        Public Function GetDataItemsByFilter(ByVal filterName As String, ByVal filterBoxFilter As String) As IQueryable(Of TModel) ' TODO remove public
            Select Case filterName
                Case "Recent"
                    Return Data.GetRecentDocuments(filterBoxFilter)
                Case "Docs"
                    Return Data.GetTextDocuments(filterBoxFilter)
                Case "Sheets"
                    Return Data.GetSheetDocuments(filterBoxFilter)
                Case "Images"
                    Return Data.GetImageDocuments(filterBoxFilter)
                Case "Pdfs"
                    Return Data.GetPdfDocuments(filterBoxFilter)
                Case Else
                    Return Data.GetDocumentsByName(filterBoxFilter)
            End Select
        End Function

        Public Overrides Function Exists(ByVal file As FileManagerFile) As Boolean
            Dim id As Object = TryGetItemId(file)
            Return Data.IsFileExists(id, file.RelativeName)
        End Function
        Public Overrides Function Exists(ByVal folder As FileManagerFolder) As Boolean
            Dim id As Object = TryGetItemId(folder)
            Return Data.IsFolderExists(id, folder.RelativeName)
        End Function

        Public Overrides Function ReadFile(ByVal file As FileManagerFile) As Stream
            Dim id As Object = GetItemId(file)
            Return Data.GetDocumentContent(id)
        End Function

        Public Overrides Sub CreateFolder(ByVal parent As FileManagerFolder, ByVal name As String)
            Dim parentId As Object = GetItemId(parent)
            Data.CreateNewFolder(parentId, name)
        End Sub

        Public Overrides Sub UploadFile(ByVal folder As FileManagerFolder, ByVal fileName As String, ByVal fileContent As Stream)
            Dim folderId As Object = GetItemId(folder)
            Data.CreateNewFile(folderId, fileName, fileContent)
        End Sub

        Public Overrides Sub DeleteFile(ByVal file As FileManagerFile)
            Dim fileId As Object = GetItemId(file)
            Data.DeleteFile(fileId)
        End Sub
        Public Overrides Sub DeleteFolder(ByVal folder As FileManagerFolder)
            Dim folderId As Object = GetItemId(folder)
            Data.DeleteFolder(folderId)
        End Sub

        Public Overrides Sub MoveFile(ByVal file As FileManagerFile, ByVal newParentFolder As FileManagerFolder)
            Dim fileId As Object = GetItemId(file)
            Dim newParentId As Object = GetItemId(newParentFolder)
            Data.MoveFile(fileId, newParentId)
        End Sub
        Public Overrides Sub MoveFolder(ByVal folder As FileManagerFolder, ByVal newParentFolder As FileManagerFolder)
            Dim folderId As Object = GetItemId(folder)
            Dim newParentId As Object = GetItemId(newParentFolder)
            Data.MoveFolder(folderId, newParentId)
        End Sub

        Public Overrides Sub RenameFile(ByVal file As FileManagerFile, ByVal name As String)
            Dim fileId As Object = GetItemId(file)
            Data.RenameFile(fileId, name)
        End Sub
        Public Overrides Sub RenameFolder(ByVal folder As FileManagerFolder, ByVal name As String)
            Dim folderId As Object = GetItemId(folder)
            Data.RenameFolder(folderId, name)
        End Sub

        Public Overrides Sub CopyFile(ByVal file As FileManagerFile, ByVal newParentFolder As FileManagerFolder)
            Dim fileId As Object = GetItemId(file)
            Dim newParentFolderId As Object = GetItemId(newParentFolder)
            Data.CopyFile(fileId, newParentFolderId)
        End Sub
        Public Overrides Sub CopyFolder(ByVal folder As FileManagerFolder, ByVal newParentFolder As FileManagerFolder)
            Dim folderId As Object = GetItemId(folder)
            Dim newParentFolderId As Object = GetItemId(newParentFolder)
            Data.CopyFolder(folderId, newParentFolderId)
        End Sub

        Private Function TryGetItemId(ByVal fileManagerItem As FileManagerItem) As Object
            If fileManagerItem.Id Is Nothing Then
                Return Nothing
            End If
            Return GetItemId(fileManagerItem)
        End Function
        Private Function GetItemId(ByVal fileManagerItem As FileManagerItem) As Object
            If String.IsNullOrEmpty(fileManagerItem.RelativeName) Then
                Return Config.GetKeyFieldValue(Data.RootItem)
            End If
            Return Convert.ChangeType(fileManagerItem.Id, Config.KeyFieldType)
        End Function

        Private Function CreateFileManagerFile(ByVal dataItem As TModel) As FileManagerFile
            Return CreateFileManagerFile(dataItem, CreateParentFileManagerFolder(dataItem))
        End Function
        Private Function CreateFileManagerFile(ByVal dataItem As TModel, ByVal folder As FileManagerFolder) As FileManagerFile
            Return New FileManagerFile(Me, folder, Config.GetNameFieldValue(dataItem), GetKeyFiledValueString(dataItem), New FileManagerFileProperties() With {.LastWriteTime = Config.GetLastWriteTimeFieldValue(dataItem), .Length = Config.GetFileSizeFieldValue(dataItem)})
        End Function
        Private Function CreateFileManagerFolder(ByVal dataItem As TModel, ByVal parentFolder As FileManagerFolder) As FileManagerFolder
            Return New FileManagerFolder(Me, parentFolder, Config.GetNameFieldValue(dataItem), GetKeyFiledValueString(dataItem), New FileManagerFolderProperties() With {.LastWriteTime = Config.GetLastWriteTimeFieldValue(dataItem)})
        End Function
        Private Function CreateParentFileManagerFolder(ByVal item As TModel) As FileManagerFolder
            Dim parentItem As TModel = Config.GetParentFolderFieldValue(item)
            Dim parentRelativeName As String = Data.GetFolderRelativeName(parentItem)
            Return If(String.IsNullOrEmpty(parentRelativeName), New FileManagerFolder(Me, String.Empty), New FileManagerFolder(Me, parentRelativeName, GetKeyFiledValueString(parentItem)))
        End Function

        Private Function GetKeyFiledValueString(ByVal item As TModel) As String
            Dim key As Object = Config.GetKeyFieldValue(item)
            Return If(key Is Nothing, Nothing, key.ToString())
        End Function
    End Class

    Public Class FileSystemDataProvider(Of TModel As {Class, New})
        Private ReadOnly TextDocsExtensions() As String = { ".rtf", ".doc", ".docx", ".txt" }
        Private ReadOnly SheetDocsExtensions() As String = { ".xlsx", ".xls" }
        Private ReadOnly ImageDocsExtensions() As String = { ".png", ".gif", ".jpg", ".jpeg", ".ico", ".bmp" }
        Private ReadOnly PdfDocsExtensions() As String = { ".pdf" }

        Private privateRootItem As TModel
        Public Property RootItem() As TModel
            Get
                Return privateRootItem
            End Get
            Private Set(ByVal value As TModel)
                privateRootItem = value
            End Set
        End Property

        Private Property Config() As FileSystemProviderConfiguration(Of TModel)
        Private ReadOnly Property Items() As IQueryable(Of TModel)
            Get
                Return Config.Items
            End Get
        End Property
        Private Property FolderCache() As Dictionary(Of Object, TModel)
        Private ReadOnly Property Converter() As ICriteriaToExpressionConverter
            Get
                Return New CriteriaToExpressionConverter()
            End Get
        End Property

        Public Sub New(ByVal config As FileSystemProviderConfiguration(Of TModel))
            Me.Config = config
            RefreshFolderCache()
        End Sub

        Public Sub RefreshFolderCache()
            FolderCache = FilterItemsByType(Items, True).Cast(Of TModel)().ToDictionary(Function(item) Config.GetKeyFieldValue(item))

            RootItem = FolderCache.Values.First(AddressOf IsRootItem)
        End Sub
        Public Function GetDocumentsInFolder(ByVal folderId As Object) As IQueryable(Of TModel)

            Dim items_Renamed As IQueryable = GetItemsInFolder(folderId)
            Return FilterItemsByType(items_Renamed, False).Cast(Of TModel)()
        End Function
        Public Function GetFolders(ByVal parentId As Object, ByVal parentRelativeName As String) As IEnumerable(Of TModel)
            Dim parentFolder As TModel = FindFolder(parentId, parentRelativeName)
            Return GetFolders(parentFolder)
        End Function
        Private Function FilterItemsByType(ByVal items As IQueryable, ByVal isFolder As Boolean) As IQueryable
            Dim criteria = New BinaryOperator(Config.IsFolderFieldName, isFolder, BinaryOperatorType.Equal)
            Return items.AppendWhere(Converter, criteria)
        End Function
        Private Function GetItemsInFolder(ByVal folderId As Object) As IQueryable
            Dim criteria = GroupOperator.And(New BinaryOperator(Config.ParentFolderFieldName, DirectCast(Nothing, TModel), BinaryOperatorType.NotEqual), New BinaryOperator(Config.ParentFolderFieldName & "." & Config.KeyFieldName, folderId, BinaryOperatorType.Equal))
            Return Items.AppendWhere(Converter, criteria)
        End Function
        Private Function GetFolders(ByVal parentFolder As TModel) As IEnumerable(Of TModel)
            Return FolderCache.Values.Where(Function(i) Config.GetParentFolderFieldValue(i) Is parentFolder AndAlso Config.GetIsFolderFieldValue(i))
        End Function

        Public Function IsFileExists(ByVal id As Object, ByVal relativeName As String) As Boolean
            Return FindFile(id, relativeName) IsNot Nothing
        End Function
        Public Function IsFolderExists(ByVal id As Object, ByVal relativeName As String) As Boolean
            Return FindFolder(id, relativeName) IsNot Nothing
        End Function

        Public Function GetRecentDocuments(ByVal nameFilter As String) As IQueryable(Of TModel)
            Dim orderDescriptor = New ServerModeOrderDescriptor(New OperandProperty(Config.LastWriteTimeFieldName), True)
            Return GetDocumentsByName(nameFilter).MakeOrderBy(Converter, orderDescriptor).Take(10).Cast(Of TModel)()
        End Function
        Public Function GetTextDocuments(ByVal nameFilter As String) As IQueryable(Of TModel)
            Return GetDocumentsByExtension(TextDocsExtensions, nameFilter)
        End Function
        Public Function GetSheetDocuments(ByVal nameFilter As String) As IQueryable(Of TModel)
            Return GetDocumentsByExtension(SheetDocsExtensions, nameFilter)
        End Function
        Public Function GetImageDocuments(ByVal nameFilter As String) As IQueryable(Of TModel)
            Return GetDocumentsByExtension(ImageDocsExtensions, nameFilter)
        End Function
        Public Function GetPdfDocuments(ByVal nameFilter As String) As IQueryable(Of TModel)
            Return GetDocumentsByExtension(PdfDocsExtensions, nameFilter)
        End Function
        Private Function GetDocumentsByExtension(ByVal extensions() As String, ByVal nameFilter As String) As IQueryable(Of TModel)
            Dim criteria = GroupOperator.Or(extensions.Select(Function(ext) New FunctionOperator(FunctionOperatorType.EndsWith, New FunctionOperator(FunctionOperatorType.Lower, New OperandProperty(Config.NameFieldName)), New OperandValue(ext))))
            Return GetDocumentsByName(nameFilter).AppendWhere(Converter, criteria).Cast(Of TModel)()
        End Function
        Public Function GetDocumentsByName(ByVal nameFilter As String) As IQueryable(Of TModel)
            Dim documents As IQueryable = FilterItemsByType(Items, False)

            If String.IsNullOrEmpty(nameFilter) Then
                Return documents.Cast(Of TModel)()
            End If

            nameFilter = nameFilter.ToLower()
            Dim criteria = New FunctionOperator(FunctionOperatorType.Contains, New FunctionOperator(FunctionOperatorType.Lower, New OperandProperty(Config.NameFieldName)), New OperandValue(nameFilter))
            Return documents.AppendWhere(Converter, criteria).Cast(Of TModel)()
        End Function

        Public Function GetDocumentContent(ByVal id As Object) As Stream
            Dim fileItem As TModel = FindFileById(id)
            Dim content() As Byte = Config.GetFileBinaryContentFieldValue(fileItem)
            Return New MemoryStream(content)
        End Function

        Public Sub CreateNewFolder(ByVal parentId As Object, ByVal name As String)
            Dim parentItem As TModel = FindFolderById(parentId)
            Dim newItem As New TModel()
            Config.SetFolderFields(newItem, name, Date.UtcNow, parentItem)
            Config.AddItem(newItem, Nothing)
            SaveChanges()
            RefreshFolderCache()
        End Sub
        Public Sub CreateNewFile(ByVal folderId As Object, ByVal fileName As String, ByVal fileContent As Stream)
            Dim folder As TModel = FindFolderById(folderId)
            Dim data() As Byte = ReadAllBytes(fileContent)
            Dim file = New TModel()
            Config.SetFileFields(file, fileName, Date.UtcNow, folder, data.LongLength)
            Config.AddItem(file, data)
            SaveChanges()
        End Sub

        Public Sub DeleteFile(ByVal fileId As Object)
            Dim file As TModel = FindFileById(fileId)
            DeleteItemInternal(file)
            SaveChanges()
        End Sub
        Public Sub DeleteFolder(ByVal folderId As Object)
            Dim folder As TModel = FindFolderById(folderId)
            DeleteItemInternal(folder)
            SaveChanges()
            RefreshFolderCache()
        End Sub
        Private Sub DeleteItemInternal(ByVal item As TModel)
            If Config.GetIsFolderFieldValue(item) Then
                Dim id As Object = Config.GetKeyFieldValue(item)
                Dim childItems = GetItemsInFolder(id).Cast(Of TModel)().ToList()

                For Each childItem As TModel In childItems
                    DeleteItemInternal(childItem)
                Next childItem
            End If
            Config.DeleteItem(item)
        End Sub

        Public Sub RenameFile(ByVal fileId As Object, ByVal newName As String)
            Dim file As TModel = FindFileById(fileId)
            EnsureItemExists(file, False)
            Config.SetNameFieldValue(file, newName)
            SaveChanges()
        End Sub
        Public Sub RenameFolder(ByVal folderId As Object, ByVal newName As String)
            Dim folder As TModel = FindFolderById(folderId)
            EnsureItemExists(folder, True)
            Config.SetNameFieldValue(folder, newName)
            SaveChanges()
            RefreshFolderCache()
        End Sub

        Public Sub MoveFile(ByVal fileId As Object, ByVal newParentFolderId As Object)
            Dim file As TModel = FindFileById(fileId)
            Dim folder As TModel = FindFolderById(newParentFolderId)
            EnsureItemExists(folder, True)
            If file IsNot Nothing Then
                Config.SetParentFolderFieldValue(file, folder)
                SaveChanges()
            End If
        End Sub
        Public Sub MoveFolder(ByVal folderId As Object, ByVal newParentFolderId As Object)
            Dim folder As TModel = FindFolderById(folderId)
            Dim newParentFolder As TModel = FindFolderById(newParentFolderId)
            EnsureItemExists(newParentFolder, True)
            If folder IsNot Nothing Then
                Config.SetParentFolderFieldValue(folder, newParentFolder)
                SaveChanges()
            End If
            RefreshFolderCache()
        End Sub

        Public Sub CopyFile(ByVal fileId As Object, ByVal newParentFolderId As Object)
            Dim file As TModel = FindFileById(fileId)
            Dim newParentFolder As TModel = FindFolderById(newParentFolderId)
            EnsureItemExists(newParentFolder, True)
            If file IsNot Nothing Then
                CopyItemInternal(file, newParentFolder)
                SaveChanges()
            End If
        End Sub
        Public Sub CopyFolder(ByVal folderId As Object, ByVal newParentFolderId As Object)
            Dim folder As TModel = FindFileById(folderId)
            Dim newParentFolder As TModel = FindFolderById(newParentFolderId)
            EnsureItemExists(newParentFolder, True)
            If folder IsNot Nothing Then
                CopyFolderInternal(folder, newParentFolder)
                SaveChanges()
            End If
            RefreshFolderCache()
        End Sub
        Private Sub CopyFolderInternal(ByVal folder As TModel, ByVal newParentFolder As TModel)
            Dim folderId As Object = Config.GetKeyFieldValue(folder)
            Dim copiedFolder As TModel = CopyItemInternal(folder, newParentFolder)

            Dim files As List(Of TModel) = GetDocumentsInFolder(folderId).ToList()
            For Each file As TModel In files
                CopyItemInternal(file, copiedFolder)
            Next file

            Dim subFolders As List(Of TModel) = GetFolders(folder).ToList()
            For Each subFolder As TModel In subFolders
                CopyFolderInternal(subFolder, copiedFolder)
            Next subFolder
        End Sub
        Private Function CopyItemInternal(ByVal item As TModel, ByVal newParentItem As TModel) As TModel
            Dim newFile = New TModel()
            Dim isFolder As Boolean = Config.GetIsFolderFieldValue(item)
            Dim fileSize As Long = If(isFolder, 0, Config.GetFileSizeFieldValue(item))
            Dim data() As Byte = If(isFolder, Nothing, Config.GetFileBinaryContentFieldValue(item))
            Config.SetItemFields(newFile, isFolder, Config.GetNameFieldValue(item), Date.UtcNow, newParentItem, fileSize)
            Config.AddItem(newFile, data)
            Return newFile
        End Function

        Public Function GetFolderRelativeName(ByVal folderItem As TModel) As String
            If folderItem Is Nothing Then
                Throw New ArgumentNullException("folderItem")
            End If
            If IsRootItem(folderItem) Then
                Return String.Empty
            End If
            Dim parentItem As TModel = Config.GetParentFolderFieldValue(folderItem)
            Dim folderName As String = Config.GetNameFieldValue(folderItem)
            If IsRootItem(parentItem) Then
                Return folderName
            End If
            Dim parentRelativeName As String = GetFolderRelativeName(parentItem)
            Return Path.Combine(parentRelativeName, folderName)
        End Function

        Private Sub SaveChanges()
            Config.SaveChanges()
        End Sub

        Private Function FindFile(ByVal id As Object, ByVal relativeName As String) As TModel
            If id Is Nothing Then
                Return FindFileByRelativeName(relativeName)
            End If
            Return FindFileById(id)
        End Function
        Private Function FindFileByRelativeName(ByVal relativeName As String) As TModel
            Dim relativePath As String = Path.GetDirectoryName(relativeName)
            Dim name As String = Path.GetFileName(relativeName)
            Dim parentItem As TModel = FindFolderByRelativeName(relativePath)
            Dim parentItemKey As Object = Config.GetKeyFieldValue(parentItem)
            Dim criteria = New BinaryOperator(Config.NameFieldName, name, BinaryOperatorType.Equal)
            Return GetDocumentsInFolder(parentItemKey).AppendWhere(Converter, criteria).Cast(Of TModel)().FirstOrDefault()
        End Function
        Private Function FindFileById(ByVal id As Object) As TModel
            Dim criteria = New BinaryOperator(Config.KeyFieldName, id, BinaryOperatorType.Equal)
            Return Items.AppendWhere(Converter, criteria).Cast(Of TModel)().FirstOrDefault()
        End Function
        Private Function FindFolder(ByVal id As Object, ByVal relativeName As String) As TModel
            Return If(id IsNot Nothing, FindFolderById(id), FindFolderByRelativeName(relativeName))
        End Function
        Private Function FindFolderById(ByVal id As Object) As TModel
            Return FolderCache(id)
        End Function
        Private Function FindFolderByRelativeName(ByVal relativeName As String) As TModel
            Return FolderCache.Values.Where(Function(item) Config.GetIsFolderFieldValue(item) AndAlso GetFolderRelativeName(item) = relativeName).FirstOrDefault()
        End Function

        Private Function IsRootItem(ByVal item As TModel) As Boolean
            Return Config.GetParentFolderFieldValue(item) Is Nothing
        End Function

        Private Sub EnsureItemExists(ByVal item As TModel, ByVal isFolder As Boolean)
            If item Is Nothing Then
                Dim message As String = (If(isFolder, "Folder", "File")) & " not found"
                Throw New Exception(message)
            End If
        End Sub

        Private Function ReadAllBytes(ByVal stream As Stream) As Byte()
            Dim buffer((16 * 1024) - 1) As Byte
            Dim readCount As Integer
            Using ms As New MemoryStream()
                readCount = stream.Read(buffer, 0, buffer.Length)
                Do While readCount > 0
                    ms.Write(buffer, 0, readCount)
                    readCount = stream.Read(buffer, 0, buffer.Length)
                Loop
                Return ms.ToArray()
            End Using
        End Function
    End Class

    Public MustInherit Class FileSystemProviderConfiguration(Of TModel As {Class, New})

        Private keyFieldType_Renamed As Type

        Public Property KeyFieldName() As String
        Public Property ParentFolderFieldName() As String
        Public Property NameFieldName() As String
        Public Property IsFolderFieldName() As String
        Public Property FileBinaryContentFieldName() As String
        Public Property LastWriteTimeFieldName() As String
        Public Property FileSizeFieldName() As String

        Public ReadOnly Property KeyFieldType() As Type
            Get
                If Me.keyFieldType_Renamed Is Nothing Then
                    Me.keyFieldType_Renamed = GetKeyFieldType()
                End If
                Return Me.keyFieldType_Renamed
            End Get
        End Property

        Public MustOverride ReadOnly Property Items() As IQueryable(Of TModel)

        Public MustOverride Sub AddItem(ByVal item As TModel, ByVal content() As Byte)
        Public MustOverride Sub DeleteItem(ByVal item As TModel)
        Public MustOverride Sub SaveChanges()

        Public Overridable Sub SetParentFolderFieldValue(ByVal model As TModel, ByVal value As TModel)
            SetModelFieldValue(model, ParentFolderFieldName, value)
        End Sub
        Public Overridable Sub SetNameFieldValue(ByVal model As TModel, ByVal value As String)
            SetModelFieldValue(model, NameFieldName, value)
        End Sub
        Public Overridable Sub SetIsFolderFieldValue(ByVal model As TModel, ByVal value As Boolean)
            SetModelFieldValue(model, IsFolderFieldName, value)
        End Sub
        Public Overridable Sub SetLastWriteTimeFieldValue(ByVal model As TModel, ByVal value As Date)
            SetModelFieldValue(model, LastWriteTimeFieldName, value)
        End Sub
        Public Overridable Sub SetFileSizeFieldValue(ByVal model As TModel, ByVal value As Long)
            SetModelFieldValue(model, FileSizeFieldName, value)
        End Sub

        Public Overridable Function GetKeyFieldValue(ByVal model As TModel) As Object
            Return GetModelFieldValue(model, KeyFieldName)
        End Function
        Public Overridable Function GetParentFolderFieldValue(ByVal model As TModel) As TModel
            Return DirectCast(GetModelFieldValue(model, ParentFolderFieldName), TModel)
        End Function
        Public Overridable Function GetNameFieldValue(ByVal model As TModel) As String
            Return DirectCast(GetModelFieldValue(model, NameFieldName), String)
        End Function
        Public Overridable Function GetIsFolderFieldValue(ByVal model As TModel) As Boolean
            Return DirectCast(GetModelFieldValue(model, IsFolderFieldName), Boolean)
        End Function
        Public Overridable Function GetFileBinaryContentFieldValue(ByVal model As TModel) As Byte()
            Return DirectCast(GetModelFieldValue(model, FileBinaryContentFieldName), Byte())
        End Function
        Public Overridable Function GetLastWriteTimeFieldValue(ByVal model As TModel) As Date
            Return DirectCast(GetModelFieldValue(model, LastWriteTimeFieldName), Date)
        End Function
        Public Overridable Function GetFileSizeFieldValue(ByVal model As TModel) As Long
            Return DirectCast(GetModelFieldValue(model, FileSizeFieldName), Long)
        End Function

        Public Sub SetFileFields(ByVal item As TModel, ByVal name As String, ByVal lastWriteTime As Date, ByVal parentItem As TModel, ByVal size As Long)
            SetItemFields(item, False, name, lastWriteTime, parentItem, size)
        End Sub
        Public Sub SetFolderFields(ByVal item As TModel, ByVal name As String, ByVal lastWriteTime As Date, ByVal parentItem As TModel)
            SetItemFields(item, True, name, lastWriteTime, parentItem, 0)
        End Sub
        Public Sub SetItemFields(ByVal item As TModel, ByVal isFolder As Boolean, ByVal name As String, ByVal lastWriteTime As Date, ByVal parentItem As TModel, ByVal size As Long)
            SetIsFolderFieldValue(item, isFolder)
            SetLastWriteTimeFieldValue(item, lastWriteTime)
            SetFileSizeFieldValue(item, size)
            SetNameFieldValue(item, name)
            SetParentFolderFieldValue(item, parentItem)
            If Not isFolder Then
                SetFileSizeFieldValue(item, size)
            End If
        End Sub

        Protected Overridable Function GetKeyFieldType() As Type
            Dim propertyInfo = ReflectionUtils.GetProperty(GetType(TModel), KeyFieldName)
            Return propertyInfo.PropertyType
        End Function
        Protected Overridable Function GetModelFieldValue(ByVal model As TModel, ByVal fieldName As String) As Object
            Return ReflectionUtils.GetPropertyValue(model, fieldName)
        End Function
        Protected Overridable Sub SetModelFieldValue(ByVal model As TModel, ByVal fieldName As String, ByVal value As Object)
            ReflectionUtils.SetPropertyValue(model, fieldName, value)
        End Sub
    End Class
End Namespace
