<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"%>
<asp:Content ID="Content" ContentPlaceHolderID="OverviewDemoContentHolder" runat="Server">
    <dx:ASPxCloudControl ID="CloudControl" runat="server" DataSourceID="CountriesDataSource"
        ValueField="Area" TextField="Name" NavigateUrlField="Name" NavigateUrlFormatString="javascript:void('{0}')">
    </dx:ASPxCloudControl>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="countries" />
</asp:Content>
