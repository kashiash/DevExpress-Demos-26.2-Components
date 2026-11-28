<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="OverviewDemoContentHolder" runat="Server">    
    <div style="max-width: 600px; padding-top:10px">
        <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" CssClass="layoutGroupBoxCaption" UseDefaultPaddings="false" Width="100%">
            <Items>
                <dx:LayoutGroup Caption="Employees">
                    <Items>
                        <dx:LayoutItem Caption="First Name">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxTextBox ID="ASPxTextBox1" runat="server" Text="Nancy" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Last Name">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxTextBox ID="ASPxTextBox2" runat="server" Text="Davolio" Width="100%" />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Note">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxMemo ID="ASPxMemo1" runat="server" Width="100%" Height="70" Text="Education includes a BA in psychology from Colorado State University in 1970. She also completed 'The Art of the Cold Call'. Nancy is a member of Toastmasters International." />
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:ASPxFormLayout>
    </div>
</asp:Content>
