Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Internal
Imports DevExpress.Web.Demos
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Public NotInheritable Class HtmlEditorUtils

        Private Sub New()
        End Sub


        Private Const htmlLocation As String = "~/App_Data/Html"
        Private Shared ReadOnly darkThemeNames As ICollection(Of String) = New String() { "BlackGlass", "PlasticBlue", "RedWine" }

        Public Shared Sub SetHtml(ByVal page As Page, ByVal htmlEditor As ASPxHtmlEditor.ASPxHtmlEditor, ByVal htmlFileName As String)
            Dim resolvedPath As String = page.MapPath(Path.Combine(htmlLocation, htmlFileName))
            htmlEditor.Html = File.ReadAllText(resolvedPath)
        End Sub
        Public Shared Function GetHtml(ByVal page As Page, ByVal htmlFileName As String) As String
            Dim resolvedPath As String = page.MapPath(Path.Combine(htmlLocation, htmlFileName))
            Return File.ReadAllText(resolvedPath)
        End Function
        Public Shared Function GetHtml(ByVal page As Page, ByVal htmlFileName As String, ByVal demoPageIsInRootFolder As Boolean) As String
            Dim result As String = GetHtml(page, htmlFileName)
            Return If(demoPageIsInRootFolder, result, result.Replace("UploadFiles/", "../UploadFiles/"))
        End Function

        Public Shared Function IsDarkTheme(ByVal themeName As String) As Boolean
            Return darkThemeNames.Contains(themeName)
        End Function

        ' set maxfilesize for uploaded file and add auto-remove for uploaded files within 5 minutes delay
        Public Shared Sub SetupGlobalUploadBehaviour(ByVal page As Page)
            Dim htmlEditor = FindHtmlEditor(page)
            If htmlEditor IsNot Nothing Then
                Dim settings = htmlEditor.SettingsDialogs
                Dim maxFileSize As Long = 5 * 1024 * 1024
                If settings.InsertImageDialog.SettingsImageUpload.ValidationSettings.MaxFileSize > maxFileSize Then
                    settings.InsertImageDialog.SettingsImageUpload.ValidationSettings.MaxFileSize = maxFileSize
                    settings.InsertImageDialog.SettingsImageSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize
                End If
                If settings.InsertAudioDialog.SettingsAudioUpload.ValidationSettings.MaxFileSize > maxFileSize Then
                    settings.InsertAudioDialog.SettingsAudioUpload.ValidationSettings.MaxFileSize = maxFileSize
                    settings.InsertAudioDialog.SettingsAudioSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize
                End If
                If settings.InsertFlashDialog.SettingsFlashUpload.ValidationSettings.MaxFileSize > maxFileSize Then
                    settings.InsertFlashDialog.SettingsFlashUpload.ValidationSettings.MaxFileSize = maxFileSize
                    settings.InsertFlashDialog.SettingsFlashSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize
                End If
                If settings.InsertVideoDialog.SettingsVideoUpload.ValidationSettings.MaxFileSize > maxFileSize Then
                    settings.InsertVideoDialog.SettingsVideoUpload.ValidationSettings.MaxFileSize = maxFileSize
                    settings.InsertVideoDialog.SettingsVideoSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize
                End If
                If settings.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.ValidationSettings.MaxFileSize > maxFileSize Then
                    settings.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize
                End If

                AddHandler htmlEditor.ImageFileSaving, AddressOf OnImageFileSaving
                AddHandler htmlEditor.AudioFileSaving, AddressOf OnAudioFileSaving
                AddHandler htmlEditor.FlashFileSaving, AddressOf OnFlashFileSaving
                AddHandler htmlEditor.VideoFileSaving, AddressOf OnVideoFileSaving

                AddHandler htmlEditor.AudioSelectorFileUploading, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.AudioSelectorItemRenaming, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.AudioSelectorItemMoving, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.AudioSelectorItemDeleting, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.AudioSelectorItemCopying, AddressOf OnFileSelectorAction

                AddHandler htmlEditor.FlashSelectorFileUploading, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.FlashSelectorItemRenaming, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.FlashSelectorItemMoving, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.FlashSelectorItemDeleting, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.FlashSelectorItemCopying, AddressOf OnFileSelectorAction

                AddHandler htmlEditor.ImageSelectorFileUploading, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.ImageSelectorItemRenaming, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.ImageSelectorItemMoving, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.ImageSelectorItemDeleting, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.ImageSelectorItemCopying, AddressOf OnFileSelectorAction

                AddHandler htmlEditor.VideoSelectorFileUploading, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.VideoSelectorItemRenaming, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.VideoSelectorItemMoving, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.VideoSelectorItemDeleting, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.VideoSelectorItemCopying, AddressOf OnFileSelectorAction

                AddHandler htmlEditor.DocumentSelectorFileUploading, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.DocumentSelectorItemRenaming, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.DocumentSelectorItemMoving, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.DocumentSelectorItemDeleting, AddressOf OnFileSelectorAction
                AddHandler htmlEditor.DocumentSelectorItemCopying, AddressOf OnFileSelectorAction
            End If
        End Sub

        Private Shared Sub OnFileSelectorAction(ByVal source As Object, ByVal e As FileManagerActionEventArgsBase)
            e.Cancel = DevExpress.Web.Demos.Utils.IsSiteMode
            e.ErrorText = DevExpress.Web.Demos.Utils.GetReadOnlyMessageText()
        End Sub

        Private Const PreventDefaultImageUploadProcessingFlagName As String = "PreventDefaultImageUploadProcessing"
        Public Shared Sub PreventDefaultImageUploadProcessing()
            HttpUtils.SetContextValue(PreventDefaultImageUploadProcessingFlagName, True)
        End Sub

        Private Shared Sub OnImageFileSaving(ByVal s As Object, ByVal e As FileSavingEventArgs)
            If Not HttpUtils.GetContextValue(PreventDefaultImageUploadProcessingFlagName, False) Then
                PrepareFileToDelayedRemove(TryCast(s, ASPxHtmlEditor.ASPxHtmlEditor), Function(he) he.SettingsDialogs.InsertImageDialog.SettingsImageUpload, e)
            End If
        End Sub
        Private Shared Sub OnAudioFileSaving(ByVal s As Object, ByVal e As FileSavingEventArgs)
            PrepareFileToDelayedRemove(TryCast(s, ASPxHtmlEditor.ASPxHtmlEditor), Function(he) he.SettingsDialogs.InsertAudioDialog.SettingsAudioUpload, e)
        End Sub
        Private Shared Sub OnFlashFileSaving(ByVal s As Object, ByVal e As FileSavingEventArgs)
            PrepareFileToDelayedRemove(TryCast(s, ASPxHtmlEditor.ASPxHtmlEditor), Function(he) he.SettingsDialogs.InsertFlashDialog.SettingsFlashUpload, e)
        End Sub
        Private Shared Sub OnVideoFileSaving(ByVal s As Object, ByVal e As FileSavingEventArgs)
            PrepareFileToDelayedRemove(TryCast(s, ASPxHtmlEditor.ASPxHtmlEditor), Function(he) he.SettingsDialogs.InsertVideoDialog.SettingsVideoUpload, e)
        End Sub

        Private Shared Sub PrepareFileToDelayedRemove(ByVal htmlEditor As ASPxHtmlEditor.ASPxHtmlEditor, ByVal uploadSettingsGetter As Func(Of ASPxHtmlEditor.ASPxHtmlEditor, ASPxHtmlEditorUploadSettingsBase), ByVal e As FileSavingEventArgs)
            e.FileName = String.Format("DEMOTMPFILE_{0}{1}", Guid.NewGuid(), Path.GetExtension(e.FileName))
            Dim filePath As String = Path.Combine(htmlEditor.Page.MapPath(uploadSettingsGetter(htmlEditor).UploadFolder), e.FileName)
            UploadingUtils.RemoveFileWithDelay(filePath, filePath, 1)
        End Sub

        Private Shared Function FindHtmlEditor(ByVal container As Control) As ASPxHtmlEditor.ASPxHtmlEditor
            If TypeOf container Is ASPxHtmlEditor.ASPxHtmlEditor Then
                Return CType(container, ASPxHtmlEditor.ASPxHtmlEditor)
            End If
            Return container.Controls.Cast(Of Control)().Select(Function(c) FindHtmlEditor(c)).Where(Function(c) c IsNot Nothing).FirstOrDefault()
        End Function

    End Class
End Namespace
