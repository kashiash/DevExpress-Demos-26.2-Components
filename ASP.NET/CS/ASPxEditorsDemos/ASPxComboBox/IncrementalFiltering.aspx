<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_IncrementalFiltering" Codebehind="IncrementalFiltering.aspx.cs" %>
<asp:Content ID="Content2" runat="Server" ContentPlaceHolderID="ContentHolder">
    <dx:ASPxFormLayout runat="server" ID="FormLayout" UseDefaultPaddings="false">
        <SettingsItems ShowCaption="False" />
        <Items>
            <dx:LayoutGroup UseDefaultPaddings="false" ColumnCount="2" GroupBoxDecoration="None" ShowCaption="False">
                <GridSettings>
                    <Breakpoints>
                        <dx:LayoutBreakpoint ColumnCount="1" MaxWidth="525" Name="S" />
                    </Breakpoints>
                </GridSettings>
                <Items>
                    <dx:LayoutItem Paddings-PaddingBottom="16">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <%--start highlighted block--%>
                                <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" DropDownStyle="DropDownList" DataSourceID="CategoriesDataSource"
                                    ValueField="CategoryID" ValueType="System.String" TextFormatString="{0} ({1})" Width="100%">
                                    <Columns>
                                        <dx:ListBoxColumn FieldName="CategoryName" Width="100px" />
                                        <dx:ListBoxColumn FieldName="Description" Width="300px" />
                                    </Columns>
                                </dx:ASPxComboBox>
                                <%--end highlighted block--%>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Paddings-PaddingBottom="30">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <div class="defaultFont">
                                    IncrementalFilteringMode = Contains
                                </div>
                                <div class="TopPadding defaultFont">
                                    DropDownStyle = DropDownList
                                </div>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Paddings-PaddingBottom="16">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <%--start highlighted block--%>
                                <dx:ASPxComboBox ID="ASPxComboBox2" runat="server" DropDownStyle="DropDown" IncrementalFilteringMode="StartsWith"
                                    DataSourceID="ProductsDataSource" TextField="ProductName" ValueField="ProductName"
                                    Width="100%" />
                                <%--end highlighted block--%>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem>
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <div class="defaultFont">
                                    IncrementalFilteringMode = StartsWith
                                </div>
                                <div class="TopPadding defaultFont">
                                    DropDownStyle = DropDown
                                </div>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" OrderBy="it.ProductName" />
</asp:Content>
