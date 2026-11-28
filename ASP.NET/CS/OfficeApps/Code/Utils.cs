using System;
using System.Collections.Generic;
using System.Configuration;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Internal;
using OfficeApps.Model;

namespace DevExpress.Web.Demos {
    public static class Utils {
        static bool? isSiteMode;
        public const string DemoTitle = "Office Apps";
        public const string JaneEmail = "janed@dx-email.com";

        public static HttpContext Context { get { return HttpContext.Current; } }
        public static HttpSessionState Session { get { return Context.Session; } }
        public static string MapPath(string path) { return Context.Server.MapPath(path); }

        public static bool IsSiteMode {
            get {
                if(!isSiteMode.HasValue) {
                    var siteModeSetting = ConfigurationManager.AppSettings["SiteMode"];
                    isSiteMode = siteModeSetting != null
                        ? siteModeSetting.Equals("true", StringComparison.InvariantCultureIgnoreCase)
                        : false;
                }
                return isSiteMode.Value;
            }
        }

        public static string LimitText(string text, int limit) {
            text = Regex.Replace(text, "<[^>]*>", "");
            var result = text.Length > limit ? text.Substring(0, limit) : text;
            var match = Regex.Match(result, ".*\n");
            if(match.Success)
                return match.Groups[0].Value;
            return result;
        }

        public static string GetDateName(object dateObject) {
            if(dateObject == null)
                return string.Empty;
            var date = (DateTime)dateObject;
            var daysDiff = (int)(DateTime.Now - date).TotalDays;
            if(daysDiff < 1)
                return "Today";
            if(daysDiff < 2)
                return "Yesterday";
            return date.ToShortDateString();
        }

        public static IEnumerable<string> GetAppNames() {
            return new System.IO.DirectoryInfo(MapPath("~/Apps"))
                .GetDirectories()
                .Select(directoryInfo => directoryInfo.Name);
        }

        public static string GetPageTitle(string moduleTitle) {
            string ret = DemoTitle + " Demo | ASP.NET Controls by DevExpress";
            if(!string.IsNullOrEmpty(moduleTitle))
                return moduleTitle + " - " + ret;
            return ret;
        }

        public static string GetVerfionSuffix() {
            return AssemblyInfo.Version.Replace(".", "_");
        }

        public static string GetResourceWithVersionSuffix(string resourceUrl) {
            return resourceUrl + "?v=" + GetVerfionSuffix();
        }
    }

    public static class MailHelper { // TODO move to Utils class
        public enum Folders { Incoming, Outgoing, Draft, Deleted } // TODO rename
        public const int EmptyMailID = -1;

        public static string StoredSelectedMailFolder {
            get {
                var httpContext = HttpContext.Current;
                if(httpContext == null || httpContext.Session == null)
                    return string.Empty;
                if(httpContext.Session["SelectedMailFolder"] == null)
                    httpContext.Session["SelectedMailFolder"] = string.Empty;
                return (string)httpContext.Session["SelectedMailFolder"];
            }
            set {
                var httpContext = HttpContext.Current;
                if(httpContext != null && httpContext.Session != null)
                    httpContext.Session["SelectedMailFolder"] = value;
            }
        }
        public static Folders GetFolderType(string folderName) {
            if(string.IsNullOrEmpty(folderName))
                return Folders.Incoming;
            return (Folders)Enum.Parse(typeof(Folders), folderName);
        }
        public static Folders GetStoredFolderType() {
            return (Folders)Enum.Parse(typeof(Folders), StoredSelectedMailFolder);
        }
        public static string GetSelectedMailFolder() {
            var httpContext = System.Web.HttpContext.Current;
            return httpContext != null && httpContext.Session != null
                ? (string)httpContext.Session["SelectedMailFolder"]
                : string.Empty;
        }
        public static string GetGroupMessageKey(DateTime date, string subject) { // TODO is subject hashcode required?
            return string.Format("{0}_{1}", subject.GetHashCode(), date.ToShortDateString().GetHashCode());
        }
    }

    public static class ContactsHelper { // TODO move to Utils class
        public const string CONTACTS_PHOTO_URL_PATH = "~/Content/Photo";
        public const string EMPTY_AVATAR_NAME = "User.png";

        public static List<long> GetSelectedCardKeysByCallbackArgs(string[] callbackArgs, int startIndex) {
            var selectedKeys = new List<long>();
            for(var i = startIndex; i < callbackArgs.Length; ++i) {
                long messageID = -1;
                if(long.TryParse(callbackArgs[i], out messageID))
                    selectedKeys.Add(messageID);
            }
            return selectedKeys;
        }

        public static string SavePhoto(Contact contact, byte[] photo) {
            var photoUrl = contact.PhotoUrl;
            if(string.IsNullOrEmpty(photoUrl))
                photoUrl = string.Format("{0}{1}.jpg", contact.FirstName, contact.LastName);
            return SavePhoto(photoUrl, photo);
        }
        static string SavePhoto(string photoUrl, byte[] photo) {
            var folder = Utils.MapPath(ContactsPhotoFolder);
            var fileName = string.Format("{0}_{1}{2}", Path.GetFileNameWithoutExtension(photoUrl), Guid.NewGuid(), Path.GetExtension(photoUrl));
            var photoPath = Path.Combine(folder, fileName);
            File.WriteAllBytes(photoPath, photo);

            if(Utils.IsSiteMode)
                return SiteModeUtils.ConvertToVirtualPath(photoPath);
            return fileName;
        }

        public static string GetContactPhotoUrl(string photoUrl) {
            if(string.IsNullOrEmpty(photoUrl)) {
                photoUrl = EMPTY_AVATAR_NAME;
                if(Utils.IsSiteMode)
                    photoUrl = CONTACTS_PHOTO_URL_PATH + "/" + photoUrl;
            }
            if(Utils.IsSiteMode)
                return photoUrl;
            return ContactsPhotoFolder + "/" + photoUrl;
        }

        static string ContactsPhotoFolder { get { return Utils.IsSiteMode ? SiteModeUtils.ConvertToVirtualPath(SiteModeUtils.ContactsPhotoFolder) : CONTACTS_PHOTO_URL_PATH; } }
    }

    public class DocumentsUtils {
        static readonly string[] SizeSuffixes = { "B", "KB", "MB", "GB", "TB", "PB" };

        public static readonly string RtfDocType = "Rtf";
        public static readonly string SheetDocType = "Sheet";

        public static readonly string PreviewsFolder = @"~\Content\DocumentPreviews";

        public static DevExpress.XtraRichEdit.DocumentFormat GetRichEditDocumentFormatByExtension(string fileName) {
            string ext = Path.GetExtension(fileName).ToLower();
            switch(ext) {
                case ".rtf":
                    return DevExpress.XtraRichEdit.DocumentFormat.Rtf;
                case ".doc":
                    return DevExpress.XtraRichEdit.DocumentFormat.Doc;
                case ".docx":
                    return DevExpress.XtraRichEdit.DocumentFormat.OpenXml;
                case ".txt":
                    return DevExpress.XtraRichEdit.DocumentFormat.PlainText;
                default:
                    return DevExpress.XtraRichEdit.DocumentFormat.Undefined;
            }
        }

        public static DevExpress.Spreadsheet.DocumentFormat GetSpreadsheetDocumentFormatByExtension(string fileName) {
            string ext = Path.GetExtension(fileName).ToLower();
            switch(ext) {
                case ".xls":
                    return DevExpress.Spreadsheet.DocumentFormat.Xls;
                case ".xlsx":
                    return DevExpress.Spreadsheet.DocumentFormat.Xlsx;
                default:
                    return DevExpress.Spreadsheet.DocumentFormat.Undefined;
            }
        }

        public static FileSystemProviderBase CreateDocumentsFileSystemProvider() {
            var config = new DocumentsProviderConfiguration(DataHelper.DataProvider);
            return new DatabaseFileSystemProvider<DocumentItem>(config);
        }

        public static string GetThumbnailUrl(string fileExtension, bool isLarge = false) {
#pragma warning disable DX0025
            string fileName = string.Empty;
            var iconFolder = "~/Content/Icons/documents/";
            switch(fileExtension) {
                case ".txt":
                case ".rtf":
                case ".odt":
                case ".doc":
                case ".docx":
                    fileName = isLarge ? "word-large.svg" : "word.svg";
                    return iconFolder + fileName;
                case ".xls":
                case ".xlsx":
                case ".ods":
                    fileName = isLarge ? "excel-large.svg" : "excel.svg";
                    return iconFolder + fileName;
                case ".pdf":
                    fileName = isLarge ? "pdf-large.svg" : "pdf.svg";
                    return iconFolder + fileName;
            }
            return null;
#pragma warning restore DX0025
        }

        public static string GetModificationDateString(DateTime date) {
            if(date.Date == DateTime.Today)
                return date.ToShortTimeString();
            else
                return date.ToShortDateString();
        }

        public static string GetSizeString(long size) {
            if(size == 0)
                return "0 B";

            int maxRank = SizeSuffixes.Length - 1;
            int rank = (int)Math.Log(size, 1024);
            if(rank > maxRank)
                rank = maxRank;
            decimal adjustedSize = (decimal)size / (1L << (rank * 10));

            return string.Format("{0:n0} {1}", adjustedSize, SizeSuffixes[rank]);
        }

        public static void FileManagerFormatDisplayTextEvent(object source, FileManagerCustomFileInfoDisplayTextEventArgs e) {
            if(e.FileInfoType == FileInfoType.Size)
                if(e.Item is FileManagerFile)
                    e.DisplayText = DocumentsUtils.GetSizeString(((FileManagerFile)e.Item).Length);
                else
                    e.DisplayText = string.Empty;
            else if(e.FileInfoType == FileInfoType.LastWriteTime)
                e.DisplayText = DocumentsUtils.GetModificationDateString(e.Item.LastWriteTime);
        }


        public static string GetDocumentTypeById(long id) {
            var item = DataHelper.DataProvider.Documents.FirstOrDefault(i => i.ID == id);
            if(item != null) {
                if(!DocumentsUtils.GetRichEditDocumentFormatByExtension(item.Name).Equals(DevExpress.XtraRichEdit.DocumentFormat.Undefined))
                    return DocumentsUtils.RtfDocType;
                if(!DocumentsUtils.GetSpreadsheetDocumentFormatByExtension(item.Name).Equals(DevExpress.Spreadsheet.DocumentFormat.Undefined))
                    return DocumentsUtils.SheetDocType;
            }
            return string.Empty;
        }
        public static long CreateNewDocument(long? parentId, string docType) {
            var item = new DocumentItem();
            item.CreationTime = DateTime.UtcNow;
            item.LastWriteTime = DateTime.UtcNow;
            item.Content = DataHelper.DataProvider.CreateDocumentBinaryContentItem();
            if(docType == DocumentsUtils.RtfDocType) {
                item.Content.Data = File.ReadAllBytes(HttpContext.Current.Server.MapPath("~/App_Data/Documents/Templates/template.rtf"));
                item.Name = string.Format("New Document_{0}.rtf", item.CreationTime.ToString("yyyy-MM-dd_HH_mm_ss.FFFFFFF"));
            }
            else if(docType == DocumentsUtils.SheetDocType) {
                item.Content.Data = File.ReadAllBytes(HttpContext.Current.Server.MapPath("~/App_Data/Documents/Templates/template.xlsx"));
                item.Name = string.Format("New Sheet_{0}.xlsx", item.CreationTime.ToString("yyyy-MM-dd_HH_mm_ss.FFFFFFF"));
            }
            if(parentId.HasValue)
                item.ParentItem = DataHelper.DataProvider.Documents.First(i => i.ID == parentId);
            else
                item.ParentItem = DataHelper.DataProvider.Documents.First(i => i.ParentItem == null);
            DataHelper.DataProvider.AddDocumentItem(item);

            return item.ID;
        }
        public static long CreateNewRtf(long? parentId) {
            return CreateNewDocument(parentId, DocumentsUtils.RtfDocType);
        }
        public static long CreateNewSheet(long? parentId) {
            return CreateNewDocument(parentId, DocumentsUtils.SheetDocType);
        }
        public static void DownloadDocumentById(System.Web.UI.Page page, long id) {
            var item = DataHelper.DataProvider.Documents.FirstOrDefault(i => i.ID == id);
            if(item != null) {
                var stream = new MemoryStream(item.Content.Data.ToArray());
                string fileName = Path.GetFileNameWithoutExtension(item.Name);
                string fileExt = Path.GetExtension(item.Name);
                fileExt = fileExt.Remove(0, 1);
                HttpUtils.WriteFileToResponse(page, stream, fileName, true, fileExt, HttpUtils.GetContentType(fileExt), true);
            }
            else {
                page.Response.Redirect("DocumentErrorPage.aspx");
            }
        }

        public static string GetDocumentPreviewFilesFolderById(long id) {
            return Utils.MapPath(PreviewsFolder + @"\" + id.ToString());
        }
        public static void ClearDocumentPreviewFilesById(long id) {
            string directory = GetDocumentPreviewFilesFolderById(id);
            try {
                foreach(var file in new DirectoryInfo(directory).GetFiles()) {
                    try {
                        file.Delete();
                    }
                    catch { }
                }
            }
            catch { }
        }
        public static void ClearDocumentPreviews() {
            try {
                foreach(var directoryInfo in new DirectoryInfo(Utils.MapPath(PreviewsFolder)).GetDirectories())
                    directoryInfo.Delete(true);
            }
            catch { }
        }
    }

    public static class SchedulerHelper {
        public static readonly List<Color> CalendarColors = new List<Color>() { // TODO remove unused colors
            Color.FromArgb(92, 107, 192),
            Color.FromArgb(58, 159, 254),
            Color.FromArgb(75, 194, 80),
            Color.FromArgb(255, 89, 50),
            Color.FromArgb(249, 167, 179),
            Color.FromArgb(246, 183, 218),
            Color.FromArgb(219, 187, 164),
            Color.FromArgb(219, 187, 164),
            Color.FromArgb(193, 233, 254),
            Color.FromArgb(215, 215, 215)
        };

        public static void SetupLabels(ASPxScheduler.ASPxScheduler scheduler) {
            var labels = scheduler.Storage.Appointments.Labels;
            labels.Clear();

            var calendars = DataHelper.DataProvider.Calendars.ToList();
            for(int i = 0; i < calendars.Count; i++) {
                var calendar = calendars[i];
                labels.Add(calendar.ID, calendar.Name, calendar.Name, CalendarColors[i]);
            }
        }
    }

    public class PageBase : Page {
        public virtual bool UseResourceManager { get { return true; } }
    }
}
