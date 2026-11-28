namespace OutlookInspiredDemo.Module.Features.Maps {
    public class MapApiKeyProvider : IMapApiKeyProvider {
        public string Key => "AZthBVr2CdN1VgoW5WzajBPnSbUTFyPnFAgAzSbWTlLLTTk0g2pxJQQJ99BEACYeBjFllM6LAAAgAZMP1zAs";
    }
    public interface IMapApiKeyProvider {
        public string Key { get; }
    }

}
