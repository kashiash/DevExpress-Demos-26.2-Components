<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.PagingAndScrolling_Scrolling" Codebehind="Scrolling.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="HorzScrollCombo" AutoPostBack="true" Caption="Horizontal ScrollBar Mode" />
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="VertScrollCombo" AutoPostBack="true" Caption="Vertical ScrollBar Mode" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="Grid" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="OrderID" Width="90" />
            <dx:GridViewDataTextColumn FieldName="CustomerID" Width="120" />
            <dx:GridViewDataComboBoxColumn FieldName="EmployeeID" Width="120">
                <PropertiesComboBox DataSourceID="EmployeesDataSource" ValueType="System.Int32" ValueField="EmployeeID" TextField="LastName" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataDateColumn FieldName="OrderDate" Width="100" />
            <dx:GridViewDataDateColumn FieldName="RequiredDate" Width="130" />
            <dx:GridViewDataDateColumn FieldName="ShippedDate" Width="120" />
            <dx:GridViewDataTextColumn FieldName="Freight" Width="90" />
            <dx:GridViewDataTextColumn FieldName="ShipName" Width="200" />
            <dx:GridViewDataTextColumn FieldName="ShipCity" Width="100" />
            <dx:GridViewDataTextColumn FieldName="ShipRegion" Width="120" />
            <dx:GridViewDataTextColumn FieldName="ShipPostalCode" Width="140" />
            <dx:GridViewDataTextColumn FieldName="ShipCountry" Width="120" />
        </Columns>
        <Settings VerticalScrollableHeight="300" />
        <SettingsPager PageSize="20">
            <PageSizeItemSettings Visible="true" ShowAllItem="true" />
        </SettingsPager>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Orders" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" Select="it.EmployeeID, it.LastName" />
</asp:Content>
