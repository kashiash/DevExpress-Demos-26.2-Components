using System;
using DevExpress.Web;
using DevExpress.Web.Bootstrap;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public class FileManagerDemoUtils {
        public static void AttachDefaultEventHandlers(BootstrapFileManager fileManager) {
            fileManager.ItemCopying += (sender, e) => { ValidateSiteEdit(e); };
            fileManager.ItemDeleting += (sender, e) => { ValidateSiteEdit(e); };
            fileManager.ItemMoving += (sender, e) => { ValidateSiteEdit(e); };
            fileManager.ItemRenaming += (sender, e) => { ValidateSiteEdit(e); };
            fileManager.FolderCreating += (sender, e) => { ValidateSiteEdit(e); };
            fileManager.FileUploading += (sender, e) => { ValidateSiteEdit(e); };
        }

        static void ValidateSiteEdit(FileManagerActionEventArgsBase e) {
            e.Cancel = Utils.IsSiteMode;
            e.ErrorText = DemoUtils.ReadOnlyMessage;
        }
    }
}
