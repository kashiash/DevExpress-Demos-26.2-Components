<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Editing_BatchEditing" Codebehind="BatchEditing.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="EditModeCombo" AutoPostBack="true" SelectedIndex="0" Caption="Edit mode" >
                <Items>
                    <dx:ListEditItem Value="Cell" />
                    <dx:ListEditItem Value="Card" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="StartEditActionCombo" AutoPostBack="true" SelectedIndex="2" Caption="Start edit action" >
                <Items>
                    <dx:ListEditItem Value="Click" />
                    <dx:ListEditItem Value="DblClick" />
                    <dx:ListEditItem Value="FocusedCellClick" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbHighlightDeletedCards" Text="Highlight deleted cards:" AutoPostBack="true" Checked="true" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="DemoDataSource1" ClientInstanceName="CardView" KeyFieldName="ProductID" Width="100%">
        <Columns>
            <dx:CardViewTextColumn FieldName="ProductName">
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesTextEdit>
            </dx:CardViewTextColumn>
            <dx:CardViewComboBoxColumn FieldName="CategoryID" Caption="Category Name">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
            </dx:CardViewComboBoxColumn>
            <dx:CardViewTextColumn FieldName="QuantityPerUnit" />
            <dx:CardViewSpinEditColumn FieldName="UnitPrice">
                <PropertiesSpinEdit DisplayFormatString="c">
                    <ValidationSettings RequiredField-IsRequired="true" Display="Dynamic" />
                </PropertiesSpinEdit>
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="UnitsInStock">
                <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewCheckColumn FieldName="Discontinued" />
        </Columns>
        <CardLayoutProperties>
            <Items>
                <dx:CardViewCommandLayoutItem ShowNewButton="true" ShowDeleteButton="true" HorizontalAlign="Right" />
                <dx:CardViewColumnLayoutItem ColumnName="ProductName" />
                <dx:CardViewColumnLayoutItem ColumnName="CategoryID" />
                <dx:CardViewColumnLayoutItem ColumnName="QuantityPerUnit" />
                <dx:CardViewColumnLayoutItem ColumnName="UnitPrice" />
                <dx:CardViewColumnLayoutItem ColumnName="UnitsInStock" />
                <dx:CardViewColumnLayoutItem ColumnName="Discontinued" />
            </Items>
        </CardLayoutProperties>
        <SettingsEditing Mode="Batch" />
        <SettingsPager EnableAdaptivity="true">
            <SettingsTableLayout RowsPerPage="2" />
        </SettingsPager>
    </dx:ASPxCardView>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True"></demo:DemoDataSource>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" Include="Category" EnableDelete="true" EnableInsert="true" EnableUpdate="true" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories"></ef:EntityDataSource>
</asp:Content>
