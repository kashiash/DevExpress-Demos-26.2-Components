using OfficeApps.Model;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.IO;
using System.Linq;
using System.Web;

namespace DevExpress.Web.Demos {
    public static class DataHelper {
        const string
            DataProviderContextKey = "FA3D8489-C07E-417E-9F8C-9D5F0ECEC914",
            AddressBooksContextKey = "EE194CB8-9EAB-4A85-BEB6-342030F8E9EF";

        public static DataProvider DataProvider {
            get {
                if(Utils.Context.Items[DataProviderContextKey] == null)
                    Utils.Context.Items[DataProviderContextKey] = CreateDataProvider();
                return (DataProvider)Utils.Context.Items[DataProviderContextKey];
            }
        }
        static DataProvider CreateDataProvider() {
            DataProvider provider = null;
            if(Utils.IsSiteMode)
                provider = new SiteModeDataProvider();
            else
                provider = new DBDataProvider();
            provider.DataChanged += (s, e) => { InvalidateCache(); };
            return provider;
        }

        public static void InvalidateCache() { }

        // Contacts
        public static List<string> AddressBooks {
            get {
                if(Utils.Context.Items[AddressBooksContextKey] == null) {
                    var list = new List<string>() { "All" };
                    list.AddRange(DataProvider.Contacts.Select(c => c.AddressBook).Distinct());
                    Utils.Context.Items[AddressBooksContextKey] = list;
                }
                return (List<string>)Utils.Context.Items[AddressBooksContextKey];
            }
        }
        public static Contact FindContact(int id) { return DataProvider.Contacts.FirstOrDefault(c => c.ID == id); }
        public static List<Contact> FindContacts(string addressBook) {
            return FindContactsCore(addressBook).OrderBy(c => c.FirstName).ToList();
        }
        static List<Contact> FindContactsCore(string addressBook) {
            if(addressBook == "All")
                return DataProvider.Contacts.ToList();
            return DataProvider.Contacts.Where(c => c.AddressBook == addressBook).ToList();
        }
        public static List<Contact> GetContacts() { return DataProvider.Contacts.ToList(); }
        public static void DeleteContacts(List<long> ids) {
            var contacts = DataProvider.Contacts.Where(c => ids.Contains(c.ID)).ToList();
            DataProvider.BeginUpdate();
            foreach(var contact in contacts)
                DataProvider.DeleteContact(contact);
            DataProvider.EndUpdate();
        }

        // Messages
        public static Message FindMessage(long id) { return DataProvider.Messages.FirstOrDefault(m => m.ID == id); }

        public static List<Message> GetRootMessages(MailHelper.Folders folder) { // TODO rename and make it more simple
            var query = FindMessages(folder).ToList();
            if(folder == MailHelper.Folders.Incoming || folder == MailHelper.Folders.Deleted)
                query = query.GroupBy(m => m.GroupKey).Select(g => g.OrderBy(m => m.Date).FirstOrDefault()).ToList();
            return query.Where(m => m != null).OrderBy(m => m.Date).ToList();
        }
        public static List<Message> GetMessageChains(long id,  bool includeRoot, MailHelper.Folders folder) {
            //    if(string.IsNullOrEmpty(folder))
            //        folder = MailHelper.StoredSelectedMailFolder;
            var message = FindMessage(id);
            if(message == null)
                return new List<Message>();
            var query = FindMessages(folder);
            var messages = query.Where(m => m.GroupKey == message.GroupKey).ToList();
            if(!includeRoot)
                messages = messages.Skip(1).ToList();
            return messages;
        }
        public static void EvaluateOnMessages(List<long> ids, bool includeChains, MailHelper.Folders folder, Action<Message> action) {/// TOODOOO
            var messages = FindMessages(folder).ToList().Where(m => ids.Contains(m.ID)).ToList();
            var list = new List<Message>(messages);
            if(includeChains)
                list.AddRange(messages.SelectMany(m => GetMessageChains(m.ID, true, folder)));
            EvaluateOnMessages(list.Distinct().ToList(), action);
        }
        public static void EvaluateOnMessages(List<Message> messages, Action<Message> action) {
            foreach(var message in messages)
                action(message);
            DataProvider.SaveChanges();
        }

        static IQueryable<Message> FindMessages(MailHelper.Folders folder) {
            var query = DataProvider.Messages;
            switch(folder) {
                case MailHelper.Folders.Incoming:
                    return query.Where(m => !m.IsDeleted && !m.IsDraft && m.From != Utils.JaneEmail);
                case MailHelper.Folders.Outgoing:
                    return query.Where(m => !m.IsDeleted && !m.IsDraft && m.From == Utils.JaneEmail);
                case MailHelper.Folders.Draft:
                    return query.Where(m => !m.IsDeleted && m.IsDraft && m.From == Utils.JaneEmail);
                case MailHelper.Folders.Deleted:
                    return query.Where(m => m.IsDeleted);
            }
            return null;
        }

        public static List<long> GetUnreadMessagesKeys(MailHelper.Folders folder) {
            return FindMessages(folder).Where(m => m.Unread).Select(m => m.ID).ToList();
        }


        public static DocumentItem FindDocument(long id) { return DataProvider.Documents.FirstOrDefault(d => d.ID == id); }

        public static IQueryable<DocumentItem> AddFilterByExtension(IQueryable<DocumentItem> query, string[] extensions) {
            if(Utils.IsSiteMode)
                return query.Where(i => extensions.Contains(Path.GetExtension(i.Name).ToLower()));
            return query.Where(i => extensions.Contains(i.Name.Substring(i.Name.Length - DbFunctions.Reverse(i.Name).IndexOf(".") - 1).ToLower()));
        }
        public static void UpdateDocumentItemBinaryContent(DocumentItem documentItem, byte[] data) {
            documentItem.Content.Data = data;
            documentItem.ContentSize = data.Length;
            documentItem.LastWriteTime = DateTime.UtcNow;
            DataProvider.UpdateDocumentItem(documentItem);
            DocumentsUtils.ClearDocumentPreviewFilesById(documentItem.ID);
        }
    }
}
