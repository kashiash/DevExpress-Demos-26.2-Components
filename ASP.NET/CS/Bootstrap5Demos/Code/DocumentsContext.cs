using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Data.Entity.ModelConfiguration;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class DocumentsContextSL : DbContext {
        static DocumentsContextSL() {
            Database.SetInitializer<DocumentsContextSL>(null);
        }

        public DocumentsContextSL() : base("DocumentsConnectionStringSL") { }

        protected override void OnModelCreating(DbModelBuilder modelBuilder) {
            modelBuilder.Configurations.Add(new DBDocumentItemMap());
        }

        public DbSet<DocumentItem> Items { get; set; }
    }

    public class DocumentItem {
        public int ID { get; set; }
        public string Name { get; set; }
        public bool IsFolder { get; set; }
        public long ContentSize { get; set; }
        public DateTime CreationTime { get; set; }
        public DateTime LastWriteTime { get; set; }
        public byte[] Data { get; set; }
        public int ParentID { get; set; }
    }

    public class DBDocumentItemMap : EntityTypeConfiguration<DocumentItem> {
        public DBDocumentItemMap() {
            this.HasKey(i => i.ID);

            this.Property(i => i.Name).IsRequired();
            this.Property(i => i.IsFolder).IsRequired();

            this.ToTable("Items");
        }
    }
}
