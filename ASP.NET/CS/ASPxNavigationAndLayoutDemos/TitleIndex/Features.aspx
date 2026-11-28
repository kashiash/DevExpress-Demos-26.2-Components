<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TitleIndex_IndexPanel" Codebehind="Features.aspx.cs" %>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Categorized">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbCategorized" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="IndexPanel.Behavior">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" SelectedIndex="1" ID="ddlBehavior" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Text="Navigation" Value="Navigation" />
                                        <dx:ListEditItem Text="Filtering" Value="Filtering" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowBackToTop">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbShowBackToTop" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="IndexPanel.Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlPosition" runat="server" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Text="Top" Value="Top" />
                                        <dx:ListEditItem Text="Bottom" Value="Bottom" />
                                        <dx:ListEditItem Text="TopAndBottom" Value="TopAndBottom" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ColumnCount">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbColumnCount" runat="server" Text="2" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ColumnCount">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="Button1" CssClass="DemoButton" runat="server" Text="Apply" OnClick="btnApply_Click" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel ID="lblColumnCountError" runat="server" Text="ColumnCount value isn't valid" ForeColor="Red" Visible="False" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTitleIndex ID="ASPxTitleIndex1" runat="server" DataSourceID="CountryLocationsDataSource">
        <FilterBox Visible="False" />
        <Columns>
            <dx:TitleIndexColumn />
            <dx:TitleIndexColumn />
        </Columns>
        <GroupContentStyle ItemSpacing="2px">
        </GroupContentStyle>
        <IndexPanel Behavior="Filtering" />
    </dx:ASPxTitleIndex>
    <ef:EntityDataSource ID="CountryLocationsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DataContext" EntitySetName="CountryLocations" />
</asp:Content>
