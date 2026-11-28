<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.MasterDetail_DetailTabs" Codebehind="DetailTabs.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .categoryTable {
            width: 100%;
        }
        .categoryTable .imageCell {
            padding: 2px;
        }
        .categoryTable .textCell {
            padding-left: 20px;
            width: 100%;
        }
        .textCell .label {
            color: #969696;
            text-transform: uppercase;
        }
        .textCell .description {
            font-size: 13px;
            width: 230px;
        }
        .captionCell {
            min-width: 120px !important;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="SuppliersDataSource" KeyFieldName="SupplierID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" Visible="false" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <Templates>
            <DetailRow>
                <div style="padding: 3px 3px 2px 3px">
                    <dx:ASPxPageControl runat="server" ID="pageControl" Width="100%" EnableCallBacks="true">
                        <TabPages>
                            <dx:TabPage Text="Products" Visible="true">
                                <ContentCollection>
                                    <dx:ContentControl runat="server">
                                        <dx:ASPxGridView ID="productsGrid" runat="server" DataSourceID="ProductsDataSource"
                                            KeyFieldName="ProductID" Width="100%" OnBeforePerformDataSelect="productsGrid_DataSelect">
                                            <Columns>
                                                <dx:GridViewDataColumn FieldName="ProductName" />
                                                <dx:GridViewDataColumn FieldName="CategoryName" />
                                                <dx:GridViewDataColumn FieldName="QuantityPerUnit" />
                                                <dx:GridViewDataTextColumn FieldName="UnitPrice">
                                                    <PropertiesTextEdit DisplayFormatString="c" />
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataColumn FieldName="UnitsInStock" />
                                                <dx:GridViewDataColumn FieldName="Discontinued" />
                                            </Columns>
                                            <Templates>
                                                <DetailRow>
                                                    <dx:ASPxGridView ID="ordersGridView" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID" Width="100%" 
                                                        EnablePagingGestures="False" OnBeforePerformDataSelect="ordersGrid_DataSelect" OnCustomUnboundColumnData="ordersGrid_CustomUnboundColumnData">
                                                        <Columns>
                                                            <dx:GridViewDataColumn FieldName="OrderID" />
                                                            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                                                                <PropertiesTextEdit DisplayFormatString="c" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataColumn FieldName="Quantity" />
                                                            <dx:GridViewDataTextColumn FieldName="Discount">
                                                                <PropertiesTextEdit DisplayFormatString="p" />
                                                            </dx:GridViewDataTextColumn>
                                                            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                                                                <PropertiesTextEdit DisplayFormatString="c" />
                                                            </dx:GridViewDataTextColumn>
                                                        </Columns>
                                                        <TotalSummary>
                                                            <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Sum" />
                                                            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                                                        </TotalSummary>
                                                        <Settings ShowFooter="True" />
                                                    </dx:ASPxGridView>
                                                </DetailRow>
                                            </Templates>
                                            <TotalSummary>
                                                <dx:ASPxSummaryItem FieldName="UnitsInStock" SummaryType="Sum" />
                                                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Average" />
                                            </TotalSummary>
                                            <SettingsDetail ShowDetailRow="true" />
                                            <Settings ShowFooter="true" />
                                            <SettingsPager EnableAdaptivity="true" />
                                            <Styles Header-Wrap="True"/>
                                        </dx:ASPxGridView>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <dx:TabPage Text="Categories" Visible="true">
                                <ContentCollection>
                                    <dx:ContentControl runat="server">
                                        <dx:ASPxGridView ID="categoriesGridView" runat="server" DataSourceID="CategoriesDataSource" EnableRowsCache="False"
                                            KeyFieldName="CategoryID" Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="categoriesGrid_DataSelect">
                                            <Columns>
                                                <dx:GridViewDataColumn FieldName="CategoryName" />
                                                <dx:GridViewDataColumn FieldName="Description" />
                                            </Columns>
                                            <Templates>
                                                <DataRow>
                                                    <table class="categoryTable">
                                                        <tr>
                                                            <td class="imageCell">
                                                                <dx:ASPxBinaryImage ID="ASPxBinaryImage2" runat="server" Value='<%# Eval("Picture") %>' />
                                                            </td>
                                                            <td class="textCell">
                                                                <div class="label">
                                                                    Category Name
                                                                </div>
                                                                <div class="description">
                                                                    <dx:ASPxLabel runat="server" Text='<%# Eval("CategoryName") %>' />
                                                                </div>
                                                                <br />
                                                                <div class="label">
                                                                    Description
                                                                </div>
                                                                <div class="description">
                                                                    <dx:ASPxLabel runat="server" Text='<%# Eval("Description") %>' />
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </DataRow>
                                            </Templates>
                                            <SettingsPager EnableAdaptivity="true" />
                                        </dx:ASPxGridView>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                            <dx:TabPage Text="Address" Visible="true">
                                <ContentCollection>
                                    <dx:ContentControl runat="server">
                                        <dx:ASPxFormLayout runat="server" ColCount="2" Width="100%">
                                            <Items>
                                                <dx:LayoutItem FieldName="Address" ColSpan="2">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Address") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="PostalCode">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("PostalCode") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Region">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Region") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="City">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("City") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Country">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Country") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Phone">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Phone") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem FieldName="Fax">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Fax") %>' />
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                            <Styles>
                                                <LayoutItem CaptionCell-CssClass="captionCell" />
                                            </Styles>
                                        </dx:ASPxFormLayout>
                                    </dx:ContentControl>
                                </ContentCollection>
                            </dx:TabPage>
                        </TabPages>
                    </dx:ASPxPageControl>
                </div>
            </DetailRow>
        </Templates>
        <Settings ShowGroupPanel="true" />
        <SettingsBehavior EnableCustomizationWindow="true" />
        <SettingsDetail ShowDetailRow="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="SuppliersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Suppliers" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT p.ProductID, p.ProductName, p.QuantityPerUnit, p.UnitPrice, p.UnitsInStock, p.Discontinued, c.CategoryName  FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID Where p.SupplierID = @SupplierID">
        <CommandParameters>
            <asp:SessionParameter Name="SupplierID" SessionField="SupplierID" Type="int32" />
        </CommandParameters>
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT c.CategoryID, c.CategoryName, c.Description, c.Picture FROM Categories  AS c Where Exists (Select 1 From Products AS p Where p.CategoryID = c.CategoryID and p.SupplierID = @SupplierID)">
        <CommandParameters>
            <asp:SessionParameter Name="SupplierID" SessionField="SupplierID" Type="int32" />
        </CommandParameters>
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Order_Details" Where="it.ProductID = @ProductID">
        <WhereParameters>
            <asp:SessionParameter Name="ProductID" SessionField="ProductID" Type="int32" />
        </WhereParameters>
    </ef:EntityDataSource>
</asp:Content>
