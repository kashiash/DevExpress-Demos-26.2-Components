Imports System.Collections.Generic
Imports System.Diagnostics
Imports System.IO
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class MetadataFileSystemProvider
        Inherits PhysicalFileSystemProvider

        Public Sub New(ByVal rootFolder As String)
            MyBase.New(rootFolder)
        End Sub
        Protected Friend Overridable Function MapPath(ByVal virtualPath As String) As String
            Return System.Web.Hosting.HostingEnvironment.MapPath(virtualPath)
        End Function
        Private ReadOnly Property ExtensionsDisplayName() As Dictionary(Of String, String)
            Get
                Return New Dictionary(Of String, String)() From {
                    { ".txt", "Text Document (.txt)" },
                    { ".rtf", "Rich Text Format (.rtf)" },
                    { ".xml", "XML Document (.xml)" },
                    { ".zip", "Compressed (zipped) Folder (.zip)" }
                }
            End Get
        End Property
        Public Overrides Function GetFiles(ByVal folder As FileManagerFolder) As IEnumerable(Of FileManagerFile)
            Dim result As New List(Of FileManagerFile)()
            For Each file As FileManagerFile In MyBase.GetFiles(folder)
                Dim fileInfo = New FileInfo(MapPath(file.FullName))
                Dim fileProperties As New FileManagerFileProperties() With {.Metadata = New Dictionary(Of String, Object)()}
                Dim myFileVersionInfo As FileVersionInfo = FileVersionInfo.GetVersionInfo(MapPath(file.FullName))
                Dim version = myFileVersionInfo.FileVersion
                Dim description As String = myFileVersionInfo.FileDescription
                fileProperties.Metadata.Add("Name", file.Name)
                fileProperties.Metadata.Add("Type",If(ExtensionsDisplayName.ContainsKey(file.Extension), ExtensionsDisplayName(file.Extension), String.Format("{0} File ({1})", file.Extension.Replace(".", "").ToUpper(), file.Extension)))
                fileProperties.Metadata.Add("Size", fileInfo.Length.ToString("#,#") & " bytes")
                fileProperties.Metadata.Add("Created", fileInfo.CreationTime.ToString("U"))
                fileProperties.Metadata.Add("Modified", fileInfo.LastWriteTime.ToString("U"))
                fileProperties.Metadata.Add("Accessed", fileInfo.LastAccessTime.ToString("U"))
                fileProperties.Metadata.Add("Attributes", fileInfo.Attributes)
                fileProperties.Metadata.Add("Description", description)
                result.Add(New FileManagerFile(Me, folder, file.Name, file.Id, fileProperties))
            Next file
            Return result
        End Function
        Public Overrides Function GetFolders(ByVal parentFolder As FileManagerFolder) As IEnumerable(Of FileManagerFolder)
            Dim result As New List(Of FileManagerFolder)()
            For Each folder As FileManagerFolder In MyBase.GetFolders(parentFolder)
                Dim folderInfo = New FileInfo(MapPath(folder.FullName))
                Dim folderProperties As New FileManagerFolderProperties() With {.Metadata = New Dictionary(Of String, Object)()}
                Dim folderSecurity = File.GetAccessControl(MapPath(folder.FullName))
                folderProperties.Metadata.Add("Name", folder.Name)
                folderProperties.Metadata.Add("Type", "Folder")
                Dim directoryInfo = New DirectoryInfo(MapPath(folder.FullName))
                Dim filesInfo = directoryInfo.GetFiles("*", SearchOption.AllDirectories)
                Dim folderSize As Long = 0
                For Each info In filesInfo
                    folderSize += info.Length
                Next info
                Dim filesCount = filesInfo.Length
                Dim subDirectoriesCount = directoryInfo.GetDirectories("*", SearchOption.AllDirectories).Length
                folderProperties.Metadata.Add("Size", folderSize.ToString("#,#") & " bytes")
                folderProperties.Metadata.Add("Contains", String.Format("Files: {0}, Folders: {1}", filesCount, subDirectoriesCount))
                folderProperties.Metadata.Add("Created", folderInfo.CreationTime.ToString("U"))
                folderProperties.Metadata.Add("Modified", folderInfo.LastWriteTime.ToString("U"))
                folderProperties.Metadata.Add("Accessed", folderInfo.LastAccessTime.ToString("U"))
                folderProperties.Metadata.Add("Attributes", folderInfo.Attributes)
                result.Add(New FileManagerFolder(Me, parentFolder, folder.Name, folder.Id, folderProperties))
            Next folder
            Return result
        End Function
    End Class
End Namespace
