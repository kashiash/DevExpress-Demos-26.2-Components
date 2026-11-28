using System;
using System.Collections.Generic;
using System.IO;

namespace AspNetCoreDemos.Spreadsheet {

    public class DocumentDatabaseMock {
        static readonly Dictionary<string, byte[]> docSamples = new Dictionary<string, byte[]>{
            { "SportResults", DocumentSamples.SportResults },
            { "Invoice", DocumentSamples.Invoice },
        };

        public static byte[] GetDocumentContentBytes(string documentId) {
            return docSamples.ContainsKey(documentId) ? docSamples[documentId] : null;
        }

        public static Stream GetDocumentContentStream(string documentId) {
            return new MemoryStream(GetDocumentContentBytes(documentId));
        }

        internal static void SaveDocument(string documentId, byte[] documentContent) {
            // Put your implementation here
        }

        internal static void SaveDocument(string documentId, MemoryStream stream) {
            // Put your implementation here
        }

    }
}
