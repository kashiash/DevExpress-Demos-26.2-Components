Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Web
Imports System.Web.Configuration
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public NotInheritable Class FileManagmentUtils

        Private Sub New()
        End Sub
        Private Const RootFolderVirtPath As String = "~/Content/FileManager/VirtualScrolling/Files"

        Private Shared filesCreationLocker As New Object()
        Private Shared Property FilesCreated() As Boolean

        Public Shared Sub EnsureDemoFilesCreated()
            If FilesCreated Then
                Return
            End If

            SyncLock FileManagmentUtils.filesCreationLocker
                If Not FilesCreated Then
                    CreateFiles()
                    FilesCreated = True
                End If
            End SyncLock
        End Sub

        Private Shared Sub CreateFiles()
            CreateFolderWithFiles("Projects", 1000, "Project {0}.txt")
            CreateFolderWithFiles("Reports", 100, "Report {0}.xls")
            CreateFolderWithFiles("Articles", 500, "Article {0}.rtf")
        End Sub
        Private Shared Sub CreateFolderWithFiles(ByVal keyFolderName As String, ByVal fileCount As Integer, ByVal fileNameTemplate As String)
            Dim rootFolderPath As String = HttpContext.Current.Server.MapPath(RootFolderVirtPath)
            Dim displayFolderName As String = String.Format("{0} ({1})", keyFolderName, fileCount)
            Dim folderPath As String = Path.Combine(rootFolderPath, displayFolderName)
            Directory.CreateDirectory(folderPath)
            For i As Integer = 1 To fileCount
                Dim fileName As String = String.Format(fileNameTemplate, i)
                Dim filePath As String = Path.Combine(folderPath, fileName)
                Using File.Create(filePath)
                End Using
            Next i
        End Sub
    End Class
End Namespace
