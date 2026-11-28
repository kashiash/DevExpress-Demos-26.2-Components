Imports System
Imports System.Drawing
Imports System.Drawing.Drawing2D
Imports System.Drawing.Text
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Dialogs_UploadProcessing
        Inherits Page

        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            HtmlEditorUtils.PreventDefaultImageUploadProcessing()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .RightBlockWidth = 250})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Dialogs/UploadProcessing.html")
            End If
        End Sub

        Protected Sub DemoHtmlEditor_ImageFileSaving(ByVal source As Object, ByVal e As FileSavingEventArgs)
            If Not e.IsValid Then
                Return
            End If

            Using fileContent As Stream = e.UploadedFile.FileContent
                Dim imageFormat As ImageFormat = Nothing
                Using image = GetImageToSave(fileContent, imageFormat)
                    If Not String.IsNullOrEmpty(WatermarkTextBox.Text) Then
                        PhotoUtils.DrawWatermarkText(image, WatermarkTextBox.Text)
                    End If
                    Dim memoryStream As New MemoryStream()
                    image.Save(memoryStream, imageFormat)

                    e.OutputStream = memoryStream
                    If Not String.IsNullOrEmpty(FileNamePrefixTextBox.Text) Then
                        e.FileName = String.Format("{0}_{1}", FileNamePrefixTextBox.Text, e.FileName)
                    End If
                End Using
            End Using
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
