<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GroupingSorting_Grouping" Codebehind="Grouping.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="cbFields" ValueType="System.Int32" SelectedIndex="0" Caption="Group by">
                <Items>
                    <dx:ListEditItem Text="Country" Value="0" />
                    <dx:ListEditItem Text="Country, City" Value="1" />
                    <dx:ListEditItem Text="Company Name" Value="2" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s) { grid.PerformCallback(s.GetValue()) }" />
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxButton runat="server" ID="btnCollapse" Text="Collapse All Rows" UseSubmitBehavior="false" Width="180px"
                AutoPostBack="false">
                <ClientSideEvents Click="function() { grid.CollapseAll() }" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton runat="server" ID="btnExpand" Text="Expand All Rows" UseSubmitBehavior="false" Width="180px"
                AutoPostBack="false">
                <ClientSideEvents Click="function() { grid.ExpandAll() }" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="CustomersDataSource"
        KeyFieldName="CustomerID" OnCustomCallback="grid_CustomCallback" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <Settings ShowGroupPanel="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
