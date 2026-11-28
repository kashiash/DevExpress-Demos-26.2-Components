using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web.UI;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Internal;
using DevExpress.Web.Demos;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public static class HtmlEditorUtils {

        const string htmlLocation = "~/App_Data/Html";
        static readonly ICollection<string> darkThemeNames = new string[] { "BlackGlass", "PlasticBlue", "RedWine" };    

        public static void SetHtml(Page page, ASPxHtmlEditor.ASPxHtmlEditor htmlEditor, string htmlFileName) {
            string resolvedPath = page.MapPath(Path.Combine(htmlLocation, htmlFileName));
            htmlEditor.Html = File.ReadAllText(resolvedPath);
        }
        public static string GetHtml(Page page, string htmlFileName) {
            string resolvedPath = page.MapPath(Path.Combine(htmlLocation, htmlFileName));
            return File.ReadAllText(resolvedPath); 
        }
        public static string GetHtml(Page page, string htmlFileName, bool demoPageIsInRootFolder) {
            string result = GetHtml(page, htmlFileName);
            return demoPageIsInRootFolder ? result : result.Replace("UploadFiles/", "../UploadFiles/"); 
        }

        public static bool IsDarkTheme(string themeName) {
            return darkThemeNames.Contains(themeName);
        }

        // set maxfilesize for uploaded file and add auto-remove for uploaded files within 5 minutes delay
        public static void SetupGlobalUploadBehaviour(Page page) {
            var htmlEditor = FindHtmlEditor(page);
            if (htmlEditor != null) {
                var settings = htmlEditor.SettingsDialogs;
                long maxFileSize = 5 * 1024 * 1024;
                if (settings.InsertImageDialog.SettingsImageUpload.ValidationSettings.MaxFileSize > maxFileSize) {
                    settings.InsertImageDialog.SettingsImageUpload.ValidationSettings.MaxFileSize = maxFileSize;
                    settings.InsertImageDialog.SettingsImageSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize;
                }
                if (settings.InsertAudioDialog.SettingsAudioUpload.ValidationSettings.MaxFileSize > maxFileSize) {
                    settings.InsertAudioDialog.SettingsAudioUpload.ValidationSettings.MaxFileSize = maxFileSize;
                    settings.InsertAudioDialog.SettingsAudioSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize;
                }
                if (settings.InsertFlashDialog.SettingsFlashUpload.ValidationSettings.MaxFileSize > maxFileSize) {
                    settings.InsertFlashDialog.SettingsFlashUpload.ValidationSettings.MaxFileSize = maxFileSize;
                    settings.InsertFlashDialog.SettingsFlashSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize;
                }
                if (settings.InsertVideoDialog.SettingsVideoUpload.ValidationSettings.MaxFileSize > maxFileSize) {
                    settings.InsertVideoDialog.SettingsVideoUpload.ValidationSettings.MaxFileSize = maxFileSize;
                    settings.InsertVideoDialog.SettingsVideoSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize;
                }
                if (settings.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.ValidationSettings.MaxFileSize > maxFileSize)
                    settings.InsertLinkDialog.SettingsDocumentSelector.UploadSettings.ValidationSettings.MaxFileSize = maxFileSize;

                htmlEditor.ImageFileSaving += OnImageFileSaving;
                htmlEditor.AudioFileSaving += OnAudioFileSaving;
                htmlEditor.FlashFileSaving += OnFlashFileSaving;
                htmlEditor.VideoFileSaving += OnVideoFileSaving;

                htmlEditor.AudioSelectorFileUploading += OnFileSelectorAction;
                htmlEditor.AudioSelectorItemRenaming += OnFileSelectorAction;
                htmlEditor.AudioSelectorItemMoving += OnFileSelectorAction;
                htmlEditor.AudioSelectorItemDeleting += OnFileSelectorAction;
                htmlEditor.AudioSelectorItemCopying += OnFileSelectorAction;

                htmlEditor.FlashSelectorFileUploading += OnFileSelectorAction;
                htmlEditor.FlashSelectorItemRenaming += OnFileSelectorAction;
                htmlEditor.FlashSelectorItemMoving += OnFileSelectorAction;
                htmlEditor.FlashSelectorItemDeleting += OnFileSelectorAction;
                htmlEditor.FlashSelectorItemCopying += OnFileSelectorAction;

                htmlEditor.ImageSelectorFileUploading += OnFileSelectorAction;
                htmlEditor.ImageSelectorItemRenaming += OnFileSelectorAction;
                htmlEditor.ImageSelectorItemMoving += OnFileSelectorAction;
                htmlEditor.ImageSelectorItemDeleting += OnFileSelectorAction;
                htmlEditor.ImageSelectorItemCopying += OnFileSelectorAction;

                htmlEditor.VideoSelectorFileUploading += OnFileSelectorAction;
                htmlEditor.VideoSelectorItemRenaming += OnFileSelectorAction;
                htmlEditor.VideoSelectorItemMoving += OnFileSelectorAction;
                htmlEditor.VideoSelectorItemDeleting += OnFileSelectorAction;
                htmlEditor.VideoSelectorItemCopying += OnFileSelectorAction;

                htmlEditor.DocumentSelectorFileUploading += OnFileSelectorAction;
                htmlEditor.DocumentSelectorItemRenaming += OnFileSelectorAction;
                htmlEditor.DocumentSelectorItemMoving += OnFileSelectorAction;
                htmlEditor.DocumentSelectorItemDeleting += OnFileSelectorAction;
                htmlEditor.DocumentSelectorItemCopying += OnFileSelectorAction;
            }
        }

        static void OnFileSelectorAction(object source, FileManagerActionEventArgsBase e) {
            e.Cancel = DevExpress.Web.Demos.Utils.IsSiteMode;
            e.ErrorText = DevExpress.Web.Demos.Utils.GetReadOnlyMessageText();
        }

        const string PreventDefaultImageUploadProcessingFlagName = "PreventDefaultImageUploadProcessing";
        public static void PreventDefaultImageUploadProcessing() {
            HttpUtils.SetContextValue(PreventDefaultImageUploadProcessingFlagName, true);
        }

        static void OnImageFileSaving(object s, FileSavingEventArgs e) {
            if (!HttpUtils.GetContextValue(PreventDefaultImageUploadProcessingFlagName, false)) {
                PrepareFileToDelayedRemove(s as ASPxHtmlEditor.ASPxHtmlEditor, he => he.SettingsDialogs.InsertImageDialog.SettingsImageUpload, e);
            }
        }
        static void OnAudioFileSaving(object s, FileSavingEventArgs e) {
            PrepareFileToDelayedRemove(s as ASPxHtmlEditor.ASPxHtmlEditor, he => he.SettingsDialogs.InsertAudioDialog.SettingsAudioUpload, e);
        }
        static void OnFlashFileSaving(object s, FileSavingEventArgs e) {
            PrepareFileToDelayedRemove(s as ASPxHtmlEditor.ASPxHtmlEditor, he => he.SettingsDialogs.InsertFlashDialog.SettingsFlashUpload, e);
        }
        static void OnVideoFileSaving(object s, FileSavingEventArgs e) {
            PrepareFileToDelayedRemove(s as ASPxHtmlEditor.ASPxHtmlEditor, he => he.SettingsDialogs.InsertVideoDialog.SettingsVideoUpload, e);
        }

        static void PrepareFileToDelayedRemove(ASPxHtmlEditor.ASPxHtmlEditor htmlEditor, Func<ASPxHtmlEditor.ASPxHtmlEditor, ASPxHtmlEditorUploadSettingsBase> uploadSettingsGetter, FileSavingEventArgs e) {
            e.FileName = string.Format("DEMOTMPFILE_{0}{1}", Guid.NewGuid(), Path.GetExtension(e.FileName));
            string filePath = Path.Combine(htmlEditor.Page.MapPath(uploadSettingsGetter(htmlEditor).UploadFolder), e.FileName);
            UploadingUtils.RemoveFileWithDelay(filePath, filePath, 1);
        }

        static ASPxHtmlEditor.ASPxHtmlEditor FindHtmlEditor(Control container) {
            if (container is ASPxHtmlEditor.ASPxHtmlEditor)
                return (ASPxHtmlEditor.ASPxHtmlEditor)container;
            return container.Controls.Cast<Control>().Select(c => FindHtmlEditor(c)).Where(c => c != null).FirstOrDefault();
        }

    }
}
