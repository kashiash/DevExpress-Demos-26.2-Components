<%@ Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.GridEditing_BatchEditing" Codebehind="BatchEditing.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <%--start highlighted block--%>
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="DemoDataSource1" KeyFieldName="ProductID" EnableRowsCache="false" Width="100%">
        <Columns>
            <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowDeleteButton="true" ShowCancelButton="true" Width="150" />
            <dx:GridViewDataTextColumn FieldName="ProductName" Width="220">
                 <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesTextEdit>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" Width="110">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" Width="130" />
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" Width="100">
                <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesSpinEdit>
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataSpinEditColumn FieldName="UnitsInStock" Width="100">
                <PropertiesSpinEdit MinValue="0" MaxValue="10000" NumberType="Integer" />
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataCheckColumn FieldName="Discontinued">
                <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
            </dx:GridViewDataCheckColumn>
        </Columns>
        <Settings VerticalScrollableHeight="594" />
        <SettingsEditing Mode="Batch" />        
    </dx:ASPxGridView>
    <%--end highlighted block--%>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="true" EnableUpdate="true"
        EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Pager Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="PagerModeCombo" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="EndlessPaging" />
                                        <dx:ListEditItem Value="ShowAllRecords" />
                                        <dx:ListEditItem Value="ShowPager" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Edit mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="EditModeCombo" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="Cell" />
                                        <dx:ListEditItem Value="Row" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Start edit action">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox runat="server" ID="StartEditActionCombo" AutoPostBack="true" SelectedIndex="2">
                                    <Items>
                                        <dx:ListEditItem Value="Click" />
                                        <dx:ListEditItem Value="DblClick" />
                                        <dx:ListEditItem Value="FocusedCellClick" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Highlight deleted rows">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxCheckBox runat="server" ID="cbHighlightDeletedRows" AutoPostBack="true" Checked="true"/>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Keep changes on callbacks">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxCheckBox runat="server" ID="cbKeepChanges" AutoPostBack="true" Checked="true"/>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
