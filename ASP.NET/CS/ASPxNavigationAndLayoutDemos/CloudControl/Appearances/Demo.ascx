<%@ Control Language="C#" %>
<dx:ASPxCloudControl EnableTheming="True" ID="CloudControl" runat="server" DataSourceID="CountriesDataSource"
    NavigateUrlField="Name" NavigateUrlFormatString="javascript:void('{0}')" TextField="Name"
    ValueField="Area">
    <RankProperties>
        <dx:RankProperties />
        <dx:RankProperties />
        <dx:RankProperties />
        <dx:RankProperties />
        <dx:RankProperties />
        <dx:RankProperties />
        <dx:RankProperties />
    </RankProperties>
</dx:ASPxCloudControl>
<ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="countries" />
