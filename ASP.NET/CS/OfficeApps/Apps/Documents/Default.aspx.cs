using DevExpress.Web;
using System;
using System.Linq;
using System.Web.UI.WebControls;
using OfficeApps.Model;

namespace DevExpress.Web.Demos {
    public partial class Apps_Documents_Default : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText = "Search in Documents";
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/bar-docs-selected.svg";
            loadingContainer.Title = "Documents";
            Title = Utils.GetPageTitle("Documents");

            if(Utils.IsSiteMode)
                fileManager.Settings.ThumbnailFolder = SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ThumbnailsTempFolder);

            fileManager.CustomFileSystemProvider = DocumentsUtils.CreateDocumentsFileSystemProvider();
            fileManager.StylesDetailsView.CommandColumn.Width = Unit.Pixel(5);
            var dropDownItem = (FileManagerToolbarCustomDropDownButton)fileManager.SettingsToolbar.Items[0];
            dropDownItem.Items[1].CommandName = DocumentsUtils.RtfDocType;
            dropDownItem.Items[2].CommandName = DocumentsUtils.SheetDocType;
        }

        protected int GetFilesCountByFilterName(string filterName) {
            return ((DatabaseFileSystemProvider<DocumentItem>)fileManager.CustomFileSystemProvider).GetDataItemsByFilter(filterName, null).Count(); // TODO use DataHelper and bind menu to model
        }

        protected void fileManager_CustomThumbnail(object source, FileManagerThumbnailCreateEventArgs e) {
            var file = e.Item as FileManagerFile;
            if(file == null)
                return;

            string url = DocumentsUtils.GetThumbnailUrl(file.Extension);

            if(!string.IsNullOrEmpty(url))
                e.ThumbnailImage.Url = ResolveUrl(url);
        }

        protected string GetItemUrl(FileManagerItem item) {
            if(item is FileManagerFolder)
                return "javascript:app.openCurrentFolder();";
            else
                return "Document.aspx?id=" + item.Id;
        }

        protected void fileManager_CustomFileInfoDisplayText(object source, FileManagerCustomFileInfoDisplayTextEventArgs e) {
            DocumentsUtils.FileManagerFormatDisplayTextEvent(source, e);
        }

        protected void fileManager_CustomCallback(object sender, CallbackEventArgsBase e) {
            if(string.IsNullOrEmpty(e.Parameter)) {
                fileManager.FileListCustomFilter = string.Empty;
                fileManager.FileListCustomFilterBreadcrumbsText = string.Empty;
                fileManager.FilterBoxText = string.Empty;
            } else {
                var filterArgs = e.Parameter.Split('|');
                var isFilterNotReset = filterArgs[0] == "DONOTRESET";
                var customFilter = isFilterNotReset ? fileManager.FileListCustomFilter : filterArgs[0];

                fileManager.FileListCustomFilter = customFilter;
                fileManager.FileListCustomFilterBreadcrumbsText = filterArgs[1];
                fileManager.FilterBoxText = isFilterNotReset ? filterArgs[1] : string.Empty;
            }
        }

        protected void fileManager_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            e.Properties["cpHasFilter"] = !string.IsNullOrEmpty(fileManager.FileListCustomFilter) || !string.IsNullOrEmpty(fileManager.FilterBoxText);
        }

        protected void FilterCountersCallback_Callback(object source, CallbackEventArgs e) {
            var filters = new[] { "Recent", "Docs", "Sheets", "Images", "Pdfs" };
            var counters = filters.Select(GetFilesCountByFilterName);
            e.Result = string.Join("|", counters);
        }

    }
}
