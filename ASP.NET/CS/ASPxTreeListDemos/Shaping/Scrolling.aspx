<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Shaping_Scrolling" Codebehind="Scrolling.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="HorzScrollCombo" AutoPostBack="true" Caption="Horizontal ScrollBar Mode:"/>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="VertScrollCombo" AutoPostBack="true" Caption="Vertical ScrollBar Mode:"/>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="false" DataSourceID="NewsGroupsDataSource"
        KeyFieldName="ID" ParentFieldName="ParentID" Width="100%" Border-BorderStyle="Solid">
        <Columns>
            <dx:TreeListDataColumn FieldName="From" Width="200" />
            <dx:TreeListDataColumn FieldName="Subject" Width="250" />
            <dx:TreeListDateTimeColumn FieldName="DateCreated" Width="150">
                <PropertiesDateEdit DisplayFormatString="g" />
            </dx:TreeListDateTimeColumn>
            <dx:TreeListCheckColumn FieldName="HasAttachment" Width="100" />
        </Columns>
        <Settings GridLines="Both" ScrollableHeight="300" SuppressOuterGridLines="true" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="NewsGroupsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NewsGroupsContext" EntitySetName="Threads" />
</asp:Content>
