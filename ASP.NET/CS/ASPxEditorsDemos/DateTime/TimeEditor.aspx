<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DateTime_TimeEditor" Codebehind="TimeEditor.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function cbTimeEditFormat_SelectedIndexChanged(s, e) {
            if (s.GetText() == "Custom") {
                cbTimeEditFormatString.SetEnabled(true);
                e.processOnServer = false;
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <%--start highlighted block--%>
    <dx:ASPxTimeEdit ID="timeEdit" runat="server" DateTime="2009/11/01 15:31:34" Width="190" Caption="ASPxTimeEdit">
        <ClearButton DisplayMode="OnHover"></ClearButton>
        <ValidationSettings ErrorDisplayMode="None" />
    </dx:ASPxTimeEdit>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="EditFormat">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTimeEditFormat" runat="server" SelectedIndex="0" AutoPostBack="true">
                                    <ClientSideEvents SelectedIndexChanged="cbTimeEditFormat_SelectedIndexChanged" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EditFormatString">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTimeEditFormatString" runat="server" SelectedIndex="0" AutoPostBack="true"
                                    ClientInstanceName="cbTimeEditFormatString">
                                    <Items>
                                        <dx:ListEditItem Text="None" />
                                        <dx:ListEditItem Value="h:mm:ss tt" />
                                        <dx:ListEditItem Value="dd/MM/yyyy HH:mm:ss" />
                                        <dx:ListEditItem Value="MMMM dd, yyyy hh:mm tt" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DisplayFormatString">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTimeDisplayFormatString" runat="server" SelectedIndex="0"
                                    AutoPostBack="true">
                                    <Items>
                                        <dx:ListEditItem Text="None" />
                                        <dx:ListEditItem Value="h:mm tt" />
                                        <dx:ListEditItem Value="h:mm:ss tt" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AllowNull">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkTimeAllowNull" runat="server" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
