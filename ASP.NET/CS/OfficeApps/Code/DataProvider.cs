using OfficeApps.Model;
using System;
using System.Linq;

namespace DevExpress.Web.Demos {
    public abstract class DataProvider : IDisposable {
        public DataProvider() { }

        public abstract IQueryable<Message> Messages { get; }
        public abstract IQueryable<Contact> Contacts { get; }
        public abstract IQueryable<Appointment> Appointments { get; }
        public abstract IQueryable<Calendar> Calendars { get; }
        public abstract IQueryable<DocumentItem> Documents { get; }
        public abstract IQueryable<DocumentBinaryContentItem> DocumentBinaryContentItems { get; }

        public abstract void AddMessage(Message message);
        public abstract void UpdateMessage(Message message);

        public abstract void AddContact(Contact contact);
        public abstract void UpdateContact(Contact contact);
        public abstract void DeleteContact(Contact contact);

        public abstract void AddDocumentItem(DocumentItem documentItem);
        public abstract void DeleteDocumentItem(DocumentItem documentItem);
        public abstract void UpdateDocumentItem(DocumentItem documentItem);

        public abstract void AddDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem);
        public abstract void DeleteDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem);

        public virtual DocumentBinaryContentItem CreateDocumentBinaryContentItem() { return new DocumentBinaryContentItem(); }

        int UpdateLocker { get; set; }

        public event EventHandler DataChanged;

        public bool IsUpdateLocked { get { return UpdateLocker > 0; } }
        public void BeginUpdate() {
            UpdateLocker++;
        }
        public void EndUpdate() {
            UpdateLocker--;
            if(!IsUpdateLocked)
                SaveChanges();
        }

        public virtual void SaveChanges() {
            if(!IsUpdateLocked && DataChanged != null)
                DataChanged(this, EventArgs.Empty);
        }

        public virtual void Dispose() { }
        void IDisposable.Dispose() { Dispose(); }
    }

    public class DBDataProvider : DataProvider {
        public static OfficeAppsDb CreateDBContext() { return new OfficeAppsDb(); }

        public DBDataProvider() 
            : base() {
            DbContext = CreateDBContext();
        }

        public OfficeAppsDb DbContext { get; private set; }

        public override IQueryable<Message> Messages { get { return DbContext.Messages; } }
        public override IQueryable<Contact> Contacts { get { return DbContext.Contacts; } }
        public override IQueryable<Appointment> Appointments { get { return DbContext.Appointments; } }
        public override IQueryable<Calendar> Calendars { get { return DbContext.Calendars; } }
        public override IQueryable<DocumentItem> Documents { get { return DbContext.Documents; } }
        public override IQueryable<DocumentBinaryContentItem> DocumentBinaryContentItems { get { return DbContext.DocumentBinaryContentItems; } }

        public override void SaveChanges() {
            if(!IsUpdateLocked)
                DbContext.SaveChanges();
            base.SaveChanges();
        }
        public override void Dispose() {
            DbContext.Dispose();
        }

        public override void AddMessage(Message message) {
            DbContext.Messages.Add(message);
            SaveChanges();
        }
        public override void UpdateMessage(Message message) {
            SaveChanges();
        }

        public override void AddContact(Contact contact) {
            DbContext.Contacts.Add(contact);
            SaveChanges();
        }
        public override void DeleteContact(Contact contact) {
            DbContext.Contacts.Remove(contact);
            SaveChanges();
        }
        public override void UpdateContact(Contact contact) {
            SaveChanges();
        }

        public override void AddDocumentItem(DocumentItem documentItem) {
            DbContext.Documents.Add(documentItem);
            SaveChanges();
        }
        public override void DeleteDocumentItem(DocumentItem documentItem) {
            DbContext.Documents.Remove(documentItem);
        }
        public override void UpdateDocumentItem(DocumentItem documentItem) {
            SaveChanges();
        }
        public override void AddDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem) {
            DbContext.DocumentBinaryContentItems.Add(binaryContentItem);
        }
        public override void DeleteDocumentBinaryContentItem(DocumentBinaryContentItem binaryContentItem) {
            DbContext.DocumentBinaryContentItems.Remove(binaryContentItem);
        }
    }
}
