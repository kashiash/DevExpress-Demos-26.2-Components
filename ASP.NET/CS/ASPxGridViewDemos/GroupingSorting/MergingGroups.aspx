<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GroupingSorting_MergingGroups" Codebehind="MergingGroups.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="hMergedGroupsCheckBox" runat="server" Checked="true" AutoPostBack="true" Text="Enable Merging Groups" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="CustomersDataSource" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="Country" GroupIndex="0" />
            <dx:GridViewDataColumn FieldName="City" GroupIndex="1" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="ContactName" />
        </Columns>
        <Settings ShowGroupPanel="true" VerticalScrollBarMode="Visible" VerticalScrollableHeight="300" />
        <SettingsBehavior MergeGroupsMode="Always" AutoExpandAllGroups="true" />
        <SettingsPager Mode="ShowAllRecords" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers"/>
</asp:Content>
