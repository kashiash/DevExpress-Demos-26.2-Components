<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_KeyboardSupport" Codebehind="KeyboardSupport.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            Press <b>CTRL</b> + <b>SHIFT</b> + <b>D</b> to activate the grid
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView runat="server" ID="grid" AutoGenerateColumns="False" DataSourceID="ProductsDataSource"
        KeyFieldName="ProductID" Width="100%" KeyboardSupport="true" AccessKey="D">
        <Columns>
            <dx:GridViewCommandColumn ShowSelectCheckbox="True" />
            <dx:GridViewDataTextColumn FieldName="ProductID" ReadOnly="True">
                <EditFormSettings Visible="False" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category" GroupIndex="0">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID"
                    TextField="CategoryName" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="{0:C}" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowGroupPanel="true" />
        <SettingsBehavior AutoExpandAllGroups="true" AllowSelectByRowClick="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" 
        Select="it.CategoryName, it.CategoryID" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" 
        Select="it.ProductID, it.ProductName, it.CategoryID, it.UnitPrice" />
</asp:Content>
