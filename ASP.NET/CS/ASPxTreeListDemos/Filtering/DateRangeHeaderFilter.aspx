<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Filtering_DateRangeHeaderFilter" Codebehind="DateRangeHeaderFilter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cmbHeaderFilterMode" runat="server" Caption="Header filter mode"
                AutoPostBack="true" SelectedIndex="0" ValueType="DevExpress.Web.GridHeaderFilterMode">
                <Items>
                    <dx:ListEditItem Value="DateRangePicker" />
                    <dx:ListEditItem Value="DateRangeCalendar" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="false" DataSourceID="NewsGroupsDataSource"
        KeyFieldName="ID" ParentFieldName="ParentID" Width="800" Border-BorderStyle="Solid">
        <Columns>
            <dx:TreeListDataColumn FieldName="From" Width="200" AllowHeaderFilter="False" />
            <dx:TreeListDataColumn FieldName="Subject" Width="250" AllowHeaderFilter="False" />
            <dx:TreeListDateTimeColumn FieldName="Date" Width="150" UnboundType="DateTime" UnboundExpression="DateCreated" >
                <PropertiesDateEdit DisplayFormatString="g" />
            </dx:TreeListDateTimeColumn>
            <dx:TreeListCheckColumn FieldName="HasAttachment" Width="100" AllowHeaderFilter="False" />
        </Columns>
        <Settings GridLines="Both" ScrollableHeight="300" SuppressOuterGridLines="true" ShowHeaderFilterButton="true" />
        <SettingsBehavior AutoExpandAllNodes="true" />
    </dx:ASPxTreeList>
    <asp:ObjectDataSource ID="NewsGroupsDataSource" OnInit="NewsGroupsDataSource_Init" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Threads" TypeName="DevExpress.Web.Demos.NewsGroupDataProvider" SelectMethod="Select" />
</asp:Content>
