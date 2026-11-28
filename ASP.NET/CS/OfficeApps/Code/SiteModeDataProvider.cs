using OfficeApps.Model;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web.SessionState;

namespace DevExpress.Web.Demos {
    public class SiteModeDataProvider : DataProvider {
        const string
            MessagesSessionName = "795722A8-6EAE-4540-9DA0-61F9AC1F21B8",
            ContactsSessionName = "985FC980-2135-4A1C-AFCC-AACDC90AB75D",
            CalendarsSessionName = "41110ECB-BC7F-4002-8B3A-53BD5206F3E0",
            DocumentsSessionName = "CDD1F26F-C532-4121-BA1D-D85EF7E22B02",
            AutoIncrementIndexSessionName = "8F6C9A5D-F218-40D0-B46D-336789E9E9D9";
        static List<Message> dbMessages;
        static List<Contact> dbContacts;
        static List<Calendar> dbCalendars;
        static List<DocumentItem> dbDocuments;
        static List<Message> DBMessages {
            get {
                if(dbMessages == null)
                    dbMessages = CloneMessages(DBDataProvider.CreateDBContext().Messages.ToList());
                return dbMessages;
            }
        }
        static List<Contact> DBContacts {
            get {
                if(dbContacts == null)
                    dbContacts = CloneContacts(DBDataProvider.CreateDBContext().Contacts.ToList(), true);
                return dbContacts;
            }
        }
        static List<Calendar> DBCalendars {
            get {
                if(dbCalendars == null)
                    dbCalendars = CloneCalendars(DBDataProvider.CreateDBContext().Calendars.ToList());
                return dbCalendars;
            }
        }
        static List<DocumentItem> DBDocuments {
            get {
                if(dbDocuments == null)
                    dbDocuments = CloneDocuments(DBDataProvider.CreateDBContext().Documents.ToList());
                return dbDocuments;
            }
        }

        public SiteModeDataProvider()
            : base() {
        }

        protected System.Web.SessionState.HttpSessionState Session { get { return Utils.Session; } }

        protected int AutoIncrementIndex {
            get {
                if(Session[AutoIncrementIndexSessionName] == null)
                    Session[AutoIncrementIndexSessionName] = 10000;
                var result = (int)Session[AutoIncrementIndexSessionName] + 1;
                Session[AutoIncrementIndexSessionName] = result;
                return result;
            }
        }
        protected List<Message> SiteModeMessages {
            get {
                if(Session[MessagesSessionName] == null)
                    Session[MessagesSessionName] = CloneMessages(DBMessages);
                return (List<Message>)Session[MessagesSessionName];
            }
        }
        protected List<Contact> SiteModeContacts {
            get {
                if(Session[ContactsSessionName] == null)
                    Session[ContactsSessionName] = CloneContacts(DBContacts, false);
                return (List<Contact>)Session[ContactsSessionName];
            }
        }
        protected List<Calendar> SiteModeCalendars {
            get {
                if(Session[CalendarsSessionName] == null)
                    Session[CalendarsSessionName] = CloneCalendars(DBCalendars);
                return (List<Calendar>)Session[CalendarsSessionName];
            }
        }
        protected List<DocumentItem> SiteModeDocuments {
            get {
                if(Session[DocumentsSessionName] == null)
                    Session[DocumentsSessionName] = CloneDocuments(DBDocuments);
                return (List<DocumentItem>)Session[DocumentsSessionName];
            }
        }

        public override IQueryable<Message> Messages { get { return SiteModeMessages.AsQueryable().OfType<Message>(); } }
        public override IQueryable<Contact> Contacts { get { return SiteModeContacts.AsQueryable().OfType<Contact>(); } }
        public override IQueryable<Calendar> Calendars { get { return SiteModeCalendars.AsQueryable().OfType<Calendar>(); } }
        public override IQueryable<DocumentItem> Documents { get { return SiteModeDocuments.AsQueryable().OfType<DocumentItem>(); } }
        public override IQueryable<Appointment> Appointments { get { throw new NotImplementedException(); } }
        public override IQueryable<DocumentBinaryContentItem> DocumentBinaryContentItems { get { throw new NotImplementedException(); } }

        public override void AddMessage(Message message) {
            message.ID = AutoIncrementIndex;
            SiteModeMessages.Add(message);
        }
        public override void UpdateMessage(Message message) { }

        public override void AddContact(Contact contact) {
            contact.ID = AutoIncrementIndex;
            SiteModeContacts.Add(contact);
        }
        public override void DeleteContact(Contact contact) {
            SiteModeContacts.Remove(contact);
        }
        public override void UpdateContact(Contact contact) { }

        public override void AddDocumentItem(DocumentItem documentItem) {
            documentItem.ID = AutoIncrementIndex;
            SiteModeDocuments.Add(documentItem);
        }
        public override void DeleteDocumentItem(DocumentItem documentItem) {
            if(documentItem.ParentItem != null)
                documentItem.ParentItem.ChildItems.Remove(documentItem);
            SiteModeDocuments.Remove(documentItem);
        }
        public override void UpdateDocumentItem(DocumentItem documentItem) { }
        public override void AddDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem) { }
        public override void DeleteDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem) { }
        public override DocumentBinaryContentItem CreateDocumentBinaryContentItem() {
            return new DocumentBinaryContentItem() { ID = AutoIncrementIndex };
        }

        static List<Message> CloneMessages(List<Message> list) {
            return list.Select(m => new Message() {
                ID = m.ID,
                GroupKey = m.GroupKey,
                Subject = m.Subject,
                From = m.From,
                To = m.To,
                Date = m.Date,
                Text = m.Text,
                Unread = m.Unread,
                IsDraft = m.IsDraft,
                IsDeleted = m.IsDeleted
            }).ToList();
        }
        static List<Contact> CloneContacts(List<Contact> list, bool fromDB) {
            var photoUrlPrefix = fromDB ? ContactsHelper.CONTACTS_PHOTO_URL_PATH + "/" : string.Empty;
            return list.Select(c => new Contact() {
                ID = c.ID,
                FirstName = c.FirstName,
                LastName = c.LastName,
                AddressBook = c.AddressBook,
                Email = c.Email,
                PhotoUrl = !string.IsNullOrEmpty(c.PhotoUrl) ? photoUrlPrefix + c.PhotoUrl : string.Empty,
                Country = c.Country,
                City = c.City,
                Address = c.Address,
                Phone = c.Phone
            }).ToList();
        }
        static List<Calendar> CloneCalendars(List<Calendar> list) {
            return list.Select(c => new Calendar() { ID = c.ID, Name = c.Name }).ToList();
        }
        static List<DocumentItem> CloneDocuments(List<DocumentItem> list) {
            var result = list.Select(d => new DocumentItem() {
                ID = d.ID,
                Name = d.Name,
                IsFolder = d.IsFolder,
                ContentSize = d.ContentSize,
                CreationTime = d.CreationTime,
                LastWriteTime = d.LastWriteTime,
                Content = d.Content != null ? new DocumentBinaryContentItem() { ID = d.Content.ID } : null
            }).ToList();
            foreach(var sourceItem in list) {
                var cloneItem = result.First(i => i.ID == sourceItem.ID);
                var cloneParentItem = sourceItem.ParentItem != null ? result.First(i => i.ID == sourceItem.ParentItem.ID) : null;
                var cloneChildItems = sourceItem.ChildItems.Select(i => result.First(c => c.ID == i.ID));
                cloneItem.ParentItem = cloneParentItem;
                cloneItem.ChildItems.AddRange(cloneChildItems);
            }
            return result;
        }
    }

    public static class SiteModeUtils {
        static string siteModeFolderPath;
        public static string SiteModeTempFolder {
            get {
                if(string.IsNullOrEmpty(siteModeFolderPath))
                    siteModeFolderPath = Utils.MapPath(@"~\Content\SiteModeTemp");
                return siteModeFolderPath;
            }
        }

        public static string CurrentUserSiteModeTempFolder { get { return Path.Combine(SiteModeTempFolder, Utils.Session.SessionID); } }
        public static string DocumentsTempFolder { get { return Path.Combine(CurrentUserSiteModeTempFolder, "Documents"); } }
        public static string ContactsTempFolder { get { return Path.Combine(CurrentUserSiteModeTempFolder, "Contacts"); } }

        public static string ThumbnailsTempFolder { get { return Path.Combine(DocumentsTempFolder, "Thumbnail"); } }
        public static string BinaryDocumentsFolder { get { return Path.Combine(DocumentsTempFolder, "BinaryDocuments"); } }
        public static string ContactsPhotoFolder { get { return Path.Combine(ContactsTempFolder, "Photo"); } }
        public static string ContactsPhotoFolderVirtualPath { get { return ConvertToVirtualPath(ContactsPhotoFolder); } }


        public static string ConvertToVirtualPath(string path) {
            return path.Replace(Utils.MapPath("~/"), "~/").Replace(@"\", "/");
        }
        public static void EnsureTempFoldersCreated() {
            if(!Directory.Exists(CurrentUserSiteModeTempFolder)) {
                CopyDirectory(Path.Combine(SiteModeTempFolder, "etalon"), CurrentUserSiteModeTempFolder);
            }
        }
        static void CopyDirectory(string source, string target) {
            var dir = new DirectoryInfo(source);
            if(!dir.Exists) return;
            if(!Directory.Exists(target))
                Directory.CreateDirectory(target);
            foreach(var subDir in dir.GetDirectories())
                CopyDirectory(subDir.FullName, Path.Combine(target, subDir.Name));
        }

        public static void ClearSiteModeTempFolder() {
            var tempDir = new DirectoryInfo(SiteModeTempFolder);
            var userDirectories = tempDir.GetDirectories().Where(d => d.Name != "etalon").Select(d => d.FullName);
            foreach(var dirName in userDirectories)
                Directory.Delete(dirName, true);
        }
        public static void RemoveCurrentUserTempFiles(HttpSessionState session) {
            var userTempFolder = Path.Combine(SiteModeTempFolder, session.SessionID);
            if(Directory.Exists(userTempFolder)) {
                var tempFiles = Directory.GetFiles(userTempFolder, "*", SearchOption.AllDirectories);
                foreach(var file in tempFiles)
                    File.Delete(file);
            }
        }
    }
}
