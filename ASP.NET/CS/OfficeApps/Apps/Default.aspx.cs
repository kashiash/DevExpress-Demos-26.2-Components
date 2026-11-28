using DevExpress.Web;
using System;

namespace DevExpress.Web.Demos {
    public partial class Apps_Home : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            Title = Utils.GetPageTitle("");
            LoadingContainer.Title = "Office Apps";
            LoadingContainer.ImageUrl = "~/Content/Icons/office-apps.svg";
            homeLink.InnerText = Utils.DemoTitle;

            if(Utils.IsSiteMode)
                fileManager.Settings.ThumbnailFolder = SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ThumbnailsTempFolder);

            fileManager.CustomFileSystemProvider = DocumentsUtils.CreateDocumentsFileSystemProvider();
            fileManager.FileListCustomFilter = "Recent";
        }

        protected void fileManager_CustomThumbnail(object source, FileManagerThumbnailCreateEventArgs e) {
            var file = e.Item as FileManagerFile;
            if(file == null)
                return;

            string url = DocumentsUtils.GetThumbnailUrl(file.Extension, true);

            if(!string.IsNullOrEmpty(url))
                e.ThumbnailImage.Url = ResolveUrl(url);
        }

        protected void fileManager_CustomFileInfoDisplayText(object source, FileManagerCustomFileInfoDisplayTextEventArgs e) {
            DocumentsUtils.FileManagerFormatDisplayTextEvent(source, e);
        }
    }
}
