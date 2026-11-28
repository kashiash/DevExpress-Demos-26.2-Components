using DevExpress.Xpf.DemoBase.DemoTesting;

namespace MapDemo {
    public static class AzureKeyProvider {
        const string key = "AZthBVr2CdN1VgoW5WzajBPnSbUTFyPnFAgAzSbWTlLLTTk0g2pxJQQJ99BEACYeBjFllM6LAAAgAZMP1zAs";
        const string testKey = "TestKey";

        public static string AzureKey { get { return DemoTestingHelper.IsTesting ? testKey : key; } }
    }
}
