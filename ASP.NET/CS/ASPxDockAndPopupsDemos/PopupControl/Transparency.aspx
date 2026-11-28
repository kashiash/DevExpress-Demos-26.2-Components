<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupControl_Transparency" Codebehind="Transparency.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <table style="width:100%">
        <tr>
            <td>
                <table style="width:284px; height: 266px;">
                    <tr>
                        <td id="MercuryCell" >
                            <dx:ASPxImage ID="Image1" runat="server" Height="463px" ImageUrl="~/PopupControl/Images/Puzzle Demo/bg.png"
                                Width="365px" />
                        </td>
                        <td >
                            <table style="width: 200px; height: 450px">
                                <tr>
                                    <td id="Cell1">
                                        <div class="Spacer">
                                        </div>
                                        <dx:ASPxPopupControl SkinID="None" ID="ASPxPopupControl3" runat="server" AllowDragging="True"
                                            BackColor="Transparent" CloseAction="None" DragElement="Window" EnableViewState="False"
                                            Height="112px" PopupAction="None" PopupElementID="Cell1"
                                            ShowShadow="False" Width="137px" ShowCloseButton="False" ShowHeader="False" ShowOnPageLoad="True"
                                            PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Middle" EnableHierarchyRecreation="True">
                                            <Border BorderWidth="0px" />
                                            <BackgroundImage HorizontalPosition="left" ImageUrl="~/PopupControl/Images/Puzzle Demo/p3.png"
                                                Repeat="NoRepeat" VerticalPosition="top" />
                                        </dx:ASPxPopupControl>
                                    </td>
                                    <td>
                                        <div class="Spacer">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="Spacer">
                                        </div>
                                    </td>
                                    <td id="Cell2">
                                        <div class="Spacer">
                                        </div>
                                        <dx:ASPxPopupControl SkinID="None" ID="ASPxPopupControl1" runat="server" AllowDragging="True"
                                            BackColor="Transparent" CloseAction="None" DragElement="Window" EnableViewState="False"
                                            Height="145px" PopupAction="None" PopupElementID="Cell2"
                                            ShowShadow="False" Width="118px" ShowCloseButton="False" ShowHeader="False" ShowOnPageLoad="True"
                                            PopupHorizontalAlign="RightSides" PopupVerticalAlign="Middle" EnableHierarchyRecreation="True">
                                            <Border BorderWidth="0px" />
                                            <BackgroundImage HorizontalPosition="left" ImageUrl="~/PopupControl/Images/Puzzle Demo/p2.png"
                                                Repeat="NoRepeat" VerticalPosition="top" />
                                        </dx:ASPxPopupControl>
                                    </td>
                                </tr>
                                <tr>
                                    <td id="Cell3">
                                        <div class="Spacer">
                                        </div>
                                        <dx:ASPxPopupControl SkinID="None" ID="ASPxPopupControl2" runat="server" AllowDragging="True"
                                            BackColor="Transparent" CloseAction="None" DragElement="Window" EnableViewState="False"
                                            Height="129px" PopupAction="None" PopupElementID="Cell3"
                                            ShowShadow="False" Width="130px" ShowCloseButton="False" ShowHeader="False" ShowOnPageLoad="True"
                                            PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Middle" EnableHierarchyRecreation="True">
                                            <Border BorderWidth="0px" />
                                            <BackgroundImage HorizontalPosition="left" ImageUrl="~/PopupControl/Images/Puzzle Demo/p1.png"
                                                Repeat="NoRepeat" VerticalPosition="top" />
                                        </dx:ASPxPopupControl>
                                    </td>
                                    <td>
                                        <div class="Spacer">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="Spacer">
                                        </div>
                                    </td>
                                    <td id="Cell4">
                                        <div class="Spacer">
                                        </div>
                                        <dx:ASPxPopupControl SkinID="None" ID="ASPxPopupControl5" runat="server" AllowDragging="True"
                                            BackColor="Transparent" CloseAction="None" DragElement="Window" EnableViewState="False"
                                            Height="145px" PopupAction="None" PopupElementID="Cell4"
                                            ShowShadow="False" Width="118px" ShowCloseButton="False" ShowHeader="False" ShowOnPageLoad="True"
                                            PopupHorizontalAlign="RightSides" PopupVerticalAlign="Middle" EnableHierarchyRecreation="True">
                                            <Border BorderWidth="0px" />
                                            <BackgroundImage HorizontalPosition="left" ImageUrl="~/PopupControl/Images/Puzzle Demo/p5.png"
                                                Repeat="NoRepeat" VerticalPosition="top" />
                                        </dx:ASPxPopupControl>
                                    </td>
                                </tr>
                                <tr>
                                    <td id="Cell5">
                                        <div class="Spacer">
                                        </div>
                                        <dx:ASPxPopupControl SkinID="None" ID="ASPxPopupControl4" runat="server" AllowDragging="True"
                                            BackColor="Transparent" CloseAction="None" DragElement="Window" EnableViewState="False"
                                            Height="107px" PopupAction="None" PopupElementID="Cell5"
                                            ShowShadow="False" Width="130px" ShowCloseButton="False" ShowHeader="False" ShowOnPageLoad="True"
                                            PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Middle" EnableHierarchyRecreation="True">
                                            <Border BorderWidth="0px" />
                                            <BackgroundImage HorizontalPosition="left" ImageUrl="~/PopupControl/Images/Puzzle Demo/p4.png"
                                                Repeat="NoRepeat" VerticalPosition="top" />
                                        </dx:ASPxPopupControl>
                                    </td>
                                    <td>
                                        <div class="Spacer">
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</asp:Content>
