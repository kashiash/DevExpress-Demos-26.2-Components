<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_RightToLeft" Codebehind="RightToLeft.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="DemoDataSource1"
        KeyFieldName="CustomerID" Width="100%" EnableRowsCache="False" RightToLeft="true">
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="true" />
            <dx:GridViewDataColumn FieldName="ContactName" SortIndex="0" SortOrder="Ascending" />                    
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="Country" GroupIndex="0" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
        </Columns>
        <Settings ShowGroupPanel="true" />
        <SettingsBehavior AutoExpandAllGroups="true" />
        <SettingsPopup>
            <EditForm Width="600" />
        </SettingsPopup>
        <SettingsPager Summary-Visible="false" />
    </dx:ASPxGridView>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" DataSourceID="CustomersDataSource" />
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" EnableInsert="true" EnableUpdate="true" />
    <script type="text/javascript">
        if(ASPxClientUtils.ie && ASPxClientUtils.browserVersion > 7 && document.body.offsetWidth % 2 > 0)
            document.body.style.width = (document.body.offsetWidth - 1) + "px";
    </script>
</asp:Content>
