<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxGridLookup_ItemTemplate" Codebehind="ItemTemplate.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .gridLookupRow .formLayout {
            width: 100%;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        }
        .dxTheme-Office365Dark .gridLookupRow .formLayout {
            border-bottom-color: black;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxLabel ID="CaptionLabel" runat="server" Text="Select employee (incremental filtering is on):" AssociatedControlID="GridLookup" />
    <div class="TopPadding">
        <dx:ASPxGridLookup ID="GridLookup" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID" Width="200px"
            SelectionMode="Single" TextFormatString="{0} {1}">
            <ClearButton DisplayMode="OnHover" />
            <GridViewStyles Row-CssClass="gridLookupRow" />
            <Columns>
                <dx:GridViewDataColumn FieldName="FirstName" />
                <dx:GridViewDataColumn FieldName="LastName" />
            </Columns>
            <GridViewProperties EnableRowsCache="false">
                <Templates>
                    <DataRow>
                        <dx:ASPxFormLayout runat="server" ColCount="2" CssClass="formLayout">
                            <Items>
                                <dx:LayoutItem FieldName="Photo" RowSpan="5" ShowCaption="false">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxBinaryImage ID="PhotoBinaryImage" runat="server" Width="100px" Height="100px" Value='<%# Eval("Photo") %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="FirstName" CaptionStyle-Font-Bold="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("FirstName") %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="LastName" CaptionStyle-Font-Bold="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("LastName") %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="BirthDate" CaptionStyle-Font-Bold="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" Text='<%# ((DateTime)Eval("BirthDate")).ToShortDateString() %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="City" CaptionStyle-Font-Bold="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("City") %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem FieldName="Region" CaptionStyle-Font-Bold="true">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxLabel runat="server" Text='<%# Eval("Region") %>' />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:ASPxFormLayout>
                    </DataRow>
                </Templates>
                <Settings ShowColumnHeaders="False" VerticalScrollBarMode="Visible" VerticalScrollableHeight="300" />
                <SettingsPager Mode="ShowAllRecords" />
                <SettingsBehavior EnableRowHotTrack="true" />
            </GridViewProperties>
        </dx:ASPxGridLookup>
    </div>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
