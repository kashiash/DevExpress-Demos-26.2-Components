<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ListEditors_CheckBoxList" Codebehind="CheckBoxList.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div style="padding-bottom:16px">
    Select the languages ​​you've worked with:
    </div>
    <dx:ASPxCheckBoxList ID="checkBoxList" runat="server" DataSourceID="ProgLanguages"
        ValueField="ID" TextField="Name" RepeatColumns="4" RepeatLayout="Flow" >
        <CaptionSettings Position="Top" />
    </dx:ASPxCheckBoxList>
    <asp:XmlDataSource ID="ProgLanguages" DataFile="~/App_Data/ProgLanguages.xml" XPath="//Language"
        runat="server" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout" CssClass="indentTop">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="RepeatLayout">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbRepeatLayout" runat="server" SelectedIndex="1" Width="100%" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Value="Table" Text="Table" />
                                        <dx:ListEditItem Value="Flow" Text="Flow" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="RepeatDirection">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cmbDirection" runat="server" SelectedIndex="1" Width="100%" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Value="Horizontal" Text="Horizontal" />
                                        <dx:ListEditItem Value="Vertical" Text="Vertical" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="RepeatColumns">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnColumnCount" runat="server" Width="100%"
                                    AutoPostBack="true" ValueChangedDelay="500"
                                    Number="4" MinValue="1" MaxValue="6" AllowNull="false">
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
