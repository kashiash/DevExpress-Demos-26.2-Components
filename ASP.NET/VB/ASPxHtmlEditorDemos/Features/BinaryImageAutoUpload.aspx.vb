Imports System
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Threading
Imports DevExpress.Web
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_BinaryImageAutoUpload
        Inherits System.Web.UI.Page

        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            HtmlEditorUtils.PreventDefaultImageUploadProcessing()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .RightBlockWidth = 300})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.Settings.AllowSaveBinaryImageToServer = AllowSaveBinaryImageToServerCb.Checked
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Features/BinaryImageAutoUploadContent.html")
            End If
        End Sub
        Protected Sub DemoHtmlEditor_ImageFileSaving(ByVal source As Object, ByVal e As FileSavingEventArgs)
            Using fileContent As Stream = e.UploadedFile.FileContent
                Dim imageFormat As ImageFormat = Nothing
                Using image As System.Drawing.Image = GetImageToSave(fileContent, imageFormat)
                    Dim memoryStream As New MemoryStream()
                    image.Save(memoryStream, imageFormat)
                    e.OutputStream = memoryStream
                    e.FileName = String.Format("{0}_{1}{2}", Path.GetFileNameWithoutExtension(e.FileName), Guid.NewGuid(), Path.GetExtension(e.FileName))
                End Using
            End Using
            Thread.Sleep(2000)
        End Sub

        Private Function GetImageToSave(ByVal stream As Stream, ByRef originalFormat As ImageFormat) As System.Drawing.Image
            Dim uploadedImage = System.Drawing.Image.FromStream(stream)
            originalFormat = uploadedImage.RawFormat
            If uploadedImage.Height < CInt((MaxHeightSpinEdit.Number)) AndAlso uploadedImage.Width < CInt((MaxWidthSpinEdit.Number)) Then
                Return uploadedImage
            End If
            Using uploadedImage
                Return PhotoUtils.GetReducedImage(uploadedImage, CInt((MaxWidthSpinEdit.Number)), CInt((MaxHeightSpinEdit.Number)))
            End Using
        End Function
    End Class
End Namespace
