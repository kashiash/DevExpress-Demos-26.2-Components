using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FileManager_CustomFilterAPI : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            FileManager.CustomFileSystemProvider = new CustomFileSystemProvider(FileManager.Settings.RootFolder);
        }
        protected void Page_Load(object sender, EventArgs e) {

        }
        protected void FileManager_FileUploading(object sender, FileManagerFileUploadEventArgs e) {
            ValidateSiteEdit(e);
        }

        protected void FileManager_ItemRenaming(object sender, FileManagerItemRenameEventArgs e) {
            ValidateSiteEdit(e);
        }

        protected void FileManager_ItemMoving(object sender, FileManagerItemMoveEventArgs e) {
            ValidateSiteEdit(e);
        }

        protected void FileManager_ItemDeleting(object sender, FileManagerItemDeleteEventArgs e) {
            ValidateSiteEdit(e);
        }

        protected void FileManager_FolderCreating(object sender, FileManagerFolderCreateEventArgs e) {
            ValidateSiteEdit(e);
        }

        protected void FileManager_ItemCopying(object sender, FileManagerItemCopyEventArgs e) {
            ValidateSiteEdit(e);
        }

        void ValidateSiteEdit(FileManagerActionEventArgsBase e) {
            e.Cancel = Utils.IsSiteMode;
            e.ErrorText = Utils.GetReadOnlyMessageText();
        }

        protected void FileManager_CustomCallback(object sender, CallbackEventArgsBase e) {
            FileManager.FilterBoxText = string.Empty;
            if(string.IsNullOrEmpty(e.Parameter)) {
                FileManager.FileListCustomFilter = string.Empty;
                FileManager.FileListCustomFilterBreadcrumbsText = string.Empty;
            } else {
                string[] filterArgs = e.Parameter.Split('|');
                FileManager.FileListCustomFilter = filterArgs[0];
                FileManager.FileListCustomFilterBreadcrumbsText = filterArgs[1];
            }
        }
    }
}
