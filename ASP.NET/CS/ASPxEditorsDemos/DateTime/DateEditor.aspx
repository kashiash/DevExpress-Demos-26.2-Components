<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DateTime_DateEditor" Codebehind="DateEditor.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">    
    <%--start highlighted block--%>
    <dx:ASPxDateEdit ID="dateEdit" runat="server" EditFormat="Custom" Date="2009-11-02 09:23" Width="190" Caption="ASPxDateEdit">
        <TimeSectionProperties>
            <TimeEditProperties EditFormatString="hh:mm tt" />
        </TimeSectionProperties>
        <CalendarProperties>
            <FastNavProperties DisplayMode="Inline" />
        </CalendarProperties>
    </dx:ASPxDateEdit>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="EditFormatString">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDateEditFormatString" runat="server" SelectedIndex="3" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Value="MM/dd/yyyy" />
                                        <dx:ListEditItem Value="d MMM yyyy" />
                                        <dx:ListEditItem Value="MMMM dd, yyyy" />
                                        <dx:ListEditItem Value="dd/MM/yyyy hh:mm tt" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DisplayFormatString">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDateDisplayFormatString" runat="server" SelectedIndex="0" AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="None" />
                                        <dx:ListEditItem Value="dd MMM yyyy" />
                                        <dx:ListEditItem Value="ddd, MMMM dd, yyyy" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="UseMaskBehavior">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkMaskBehavior" runat="server" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowTimeSection">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkShowTimeSection" runat="server" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
