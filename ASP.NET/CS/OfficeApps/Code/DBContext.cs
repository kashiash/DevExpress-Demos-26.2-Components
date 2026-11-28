using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Data.Entity;
using System.Data.Entity.ModelConfiguration;
using System.Data.Linq;
using System.IO;
using System.Linq;
using DevExpress.Web.Demos;

namespace OfficeApps.Model {
    public class OfficeAppsDb : DbContext {
        static OfficeAppsDb() {
            Database.SetInitializer<OfficeAppsDb>(null);
        }

        public OfficeAppsDb()
            : this("OfficeDataConnection") {
        }
        public OfficeAppsDb(string connectionString)
            : base(connectionString) {
        }

        public DbSet<Message> Messages { get; set; }
        public DbSet<Contact> Contacts { get; set; }
        public DbSet<Appointment> Appointments { get; set; }
        public DbSet<Calendar> Calendars { get; set; }
        public DbSet<DocumentItem> Documents { get; set; }
        public DbSet<DocumentBinaryContentItem> DocumentBinaryContentItems { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder) {
            modelBuilder.Configurations.Add(new DBMessageMap());
            modelBuilder.Configurations.Add(new DBContactMap());
            modelBuilder.Configurations.Add(new DBAppointmentMap());
            modelBuilder.Configurations.Add(new DBCalendarMap());
            modelBuilder.Configurations.Add(new DBDocumentItemMap());
            modelBuilder.Configurations.Add(new DBDocumentBinaryContentMap());
        }

        public override int SaveChanges() {
            var result = 0;
#pragma warning disable 168
            try {
                result = base.SaveChanges();
            } catch(ChangeConflictException e) { }
#pragma warning restore 168
            return result;
        }
    }

    public class Message {
        public long ID { get; set; }
        public string GroupKey { get; set; }
        public string Subject { get; set; }
        public string From { get; set; }
        public string To { get; set; }
        public DateTime Date { get; set; }
        public string Text { get; set; }
        public bool Unread { get; set; }
        public bool IsDraft { get; set; }
        public bool IsDeleted { get; set; }
    }
    public class Contact {
        public long ID { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string AddressBook { get; set; }
        public string Email { get; set; }
        public string PhotoUrl { get; set; }
        public string Country { get; set; }
        public string City { get; set; }
        public string Address { get; set; }
        public string Phone { get; set; }
        public string FullName { get { return FirstName + " " + LastName; } }
    }
    public class Appointment {
        public long ID { get; set; }
        public long CalendarId { get; set; }
        public string AttendeeIds { get; set; }
        public int? Status { get; set; }
        public string Subject { get; set; }
        public string Location { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public bool AllDay { get; set; }
        public string Description { get; set; }
        public string RecurrenceInfo { get; set; }
        public string ReminderInfo { get; set; }
        public int EventType { get; set; }
    }
    public class Calendar {
        public long ID { get; set; }
        public string Name { get; set; }
    }
    public class DocumentItem {
        public DocumentItem() {
            ChildItems = new List<DocumentItem>();
        }
        public long ID { get; set; }
        public string Name { get; set; }
        public bool IsFolder { get; set; }
        public long ContentSize { get; set; }
        public DateTime CreationTime { get; set; }
        public DateTime LastWriteTime { get; set; }
        public virtual DocumentBinaryContentItem Content { get; set; }
        public virtual List<DocumentItem> ChildItems { get; set; }
        public virtual DocumentItem ParentItem { get; set; }

        public bool IsRoot { get { return ParentItem == null; } }
    }
    public class DocumentBinaryContentItem {
        public long ID { get; set; }

        [NotMapped]
        public bool IsLoaded { get; set; }
        public byte[] Data {
            get {
                if(!IsLoaded)
                    WriteData(this);
                return ReadData(this);
            }
            set { WriteData(this, value); }
        }

        static void WriteData(DocumentBinaryContentItem item) {
            var dbItem = DBDataProvider.CreateDBContext().DocumentBinaryContentItems.First(i => i.ID == item.ID);
            WriteData(item, dbItem.Data);
        }
        static void WriteData(DocumentBinaryContentItem item, byte[] data) {
            var path = GetItemPath(item);
            lock(lockObject)
                File.WriteAllBytes(path, data);
            item.IsLoaded = true;
        }
        static byte[] ReadData(DocumentBinaryContentItem item) {
            var path = GetItemPath(item);
            lock(lockObject)
                return File.ReadAllBytes(path);
        }
        static readonly object lockObject = new object();
        static string GetItemPath(DocumentBinaryContentItem item) {
            return Path.Combine(SiteModeUtils.BinaryDocumentsFolder, string.Format("{0}.tmp", item.ID));
        }
    }

    public class DBMessageMap : EntityTypeConfiguration<Message> {
        public DBMessageMap() {
            HasKey(t => t.ID);
            ToTable("Messages");
            Property(t => t.GroupKey).IsRequired();
            Property(t => t.Date).IsRequired();
            Property(t => t.Subject).IsRequired().HasMaxLength(128);
            Property(t => t.From).IsRequired();
            Property(t => t.To).IsRequired();
        }
    }
    public class DBContactMap : EntityTypeConfiguration<Contact> {
        public DBContactMap() {
            HasKey(t => t.ID);
            ToTable("Contacts");
            Property(t => t.FirstName).IsRequired().HasMaxLength(50);
            Property(t => t.LastName).IsRequired().HasMaxLength(50);
            Property(t => t.AddressBook).IsRequired().HasMaxLength(50);
            Property(t => t.Email).IsRequired();
        }
    }
    public class DBAppointmentMap : EntityTypeConfiguration<Appointment> {
        public DBAppointmentMap() {
            HasKey(t => t.ID);
            ToTable("Appointments");
            Property(t => t.CalendarId).IsRequired();
            Property(t => t.Subject).IsRequired().HasMaxLength(50);
            Property(t => t.Location).HasMaxLength(50);
            Property(t => t.StartDate).IsRequired();
            Property(t => t.EndDate).IsRequired();
            Property(t => t.AllDay).IsRequired();
        }
    }
    public class DBCalendarMap : EntityTypeConfiguration<Calendar> {
        public DBCalendarMap() {
            HasKey(t => t.ID);
            ToTable("Calendars");
            Property(t => t.Name).IsRequired().HasMaxLength(50);
        }
    }
    public class DBDocumentItemMap : EntityTypeConfiguration<DocumentItem> {
        public DBDocumentItemMap() {
            HasKey(i => i.ID);
            Property(i => i.Name).IsRequired();
            Property(i => i.IsFolder).IsRequired();
            HasOptional(i => i.Content);
            HasOptional(i => i.ParentItem).WithMany(pi => pi.ChildItems);
        }
    }
    public class DBDocumentBinaryContentMap : EntityTypeConfiguration<DocumentBinaryContentItem> {
        public DBDocumentBinaryContentMap() {
            HasKey(i => i.ID);
        }
    }
}

