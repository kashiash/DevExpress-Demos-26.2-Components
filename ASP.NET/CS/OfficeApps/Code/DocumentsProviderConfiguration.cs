using System;
using System.Collections.Generic;
using System.Linq;
using OfficeApps.Model;

namespace DevExpress.Web.Demos {
    public class DocumentsProviderConfiguration : FileSystemProviderConfiguration<DocumentItem> {
        DataProvider DataProvider { get; set; }

        public DocumentsProviderConfiguration(DataProvider dataProvider) {
            DataProvider = dataProvider;
            InitializeFieldNames();
        }

        public override IQueryable<DocumentItem> Items {
            get { return DataProvider.Documents; }
        }

        public override void AddItem(DocumentItem item, byte[] content) {
            item.CreationTime = DateTime.UtcNow;
            if(!item.IsFolder) {
                var contentItem = DataProvider.CreateDocumentBinaryContentItem();
                contentItem.Data = content;
                DataProvider.AddDocumentBinaryContentItem(contentItem);
                item.Content = contentItem;
            }
            DataProvider.AddDocumentItem(item);
        }
        public override void DeleteItem(DocumentItem item) {
            if(item.IsFolder)
                foreach(var childItem in item.ChildItems.ToList())
                    DeleteItem(childItem);
            else
                DataProvider.DeleteDocumentBinaryContentItem(item.Content);
            DataProvider.DeleteDocumentItem(item);
        }
        public override void SaveChanges() {
            DataProvider.SaveChanges();
        }

        void InitializeFieldNames() {
            KeyFieldName = "ID";
            ParentFolderFieldName = "ParentItem";
            NameFieldName = "Name";
            IsFolderFieldName = "IsFolder";
            FileBinaryContentFieldName = "Content.Data";
            LastWriteTimeFieldName = "LastWriteTime";
            FileSizeFieldName = "ContentSize";
        }
    }
}
