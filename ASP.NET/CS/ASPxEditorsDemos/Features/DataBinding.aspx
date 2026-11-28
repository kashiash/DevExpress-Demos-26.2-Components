<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .alignButton {
            float: right;
        }
        .paddingButton {
            padding-right: 8px;
        }
        .detailsView {
            border-collapse: separate;
            border-spacing: 4px;
        }
        .detailsViewPager > td > table {
            padding-top: 24px;
            margin: 0 auto;
            border-collapse: separate;
            border-spacing: 4px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <asp:DetailsView runat="server" BorderStyle="None" CellPadding="-1" CellSpacing="-1"
        DataSourceID="DemoDataSource1" ID="ClubMemberCard"
        GridLines="None" AllowPaging="True" AutoGenerateRows="False" DataKeyNames="ClubMemberId"
        OnDataBound="OnDataBound" CssClass="detailsView">
        <PagerStyle CssClass="detailsViewPager" />
        <RowStyle Height="25" />
        <FieldHeaderStyle Width="100" />
        <Fields>
            <asp:TemplateField SortExpression="ID" HeaderText="Member ID:" InsertVisible="False">
                <EditItemTemplate>
                    <dx:ASPxLabel ID="lblClubMemberId" runat="server" Text='<%# Bind("ClubMemberId") %>' />
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("ClubMemberId") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="Name" HeaderText="Name:">
                <EditItemTemplate>
                    <dx:ASPxTextBox ID="tbName" runat="server" Width="100%" Value='<%# Bind("Name") %>'
                        MaxLength="128">
                        <ValidationSettings ErrorDisplayMode="ImageWithTooltip" Display="Dynamic">
                            <RequiredField IsRequired="True" ErrorText="Name is required." />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("Name") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="Gender" HeaderText="Gender:">
                <EditItemTemplate>
                    <dx:ASPxRadioButtonList ID="rblGender" runat="server" BackColor="Transparent" Value='<%# Bind("Gender") %>'
                        RepeatDirection="Horizontal" EncodeHtml="False">
                        <Items>
                            <dx:ListEditItem Text="Male" Value="Male" />
                            <dx:ListEditItem Text="Female" Value="Female" />
                        </Items>
                        <Paddings Padding="0px" />
                        <Border BorderStyle="None" />
                    </dx:ASPxRadioButtonList>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("Gender") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="Birthday" HeaderText="Birthday:">
                <EditItemTemplate>
                    <dx:ASPxDateEdit ID="deBirthday" runat="server" Value='<%# Bind("Birthday") %>' Width="100%"
                        EditFormatString="MM/dd/yyyy">
                        <CalendarProperties>
                            <FastNavProperties DisplayMode="Inline" />
                        </CalendarProperties>
                    </dx:ASPxDateEdit>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("Birthday", "{0:d}") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="Occupation" HeaderText="Occupation:">
                <EditItemTemplate>
                    <dx:ASPxComboBox ID="cbOccupation" runat="server" DataSourceID="OccupationsDataSource"
                        Width="100%" Value='<%# Bind("Occupation") %>' ValueField="OccupationName" TextField="OccupationName"
                        MaxLength="128">
                    </dx:ASPxComboBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("Occupation") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="Email" HeaderText="Email:">
                <EditItemTemplate>
                    <dx:ASPxTextBox ID="tbEmail" runat="server" Width="100%" Value='<%# Bind("Email") %>'
                        MaxLength="64">
                        <ValidationSettings ErrorDisplayMode="ImageWithTooltip" Display="Dynamic">
                            <RequiredField IsRequired="True" ErrorText="E-mail is required." />
                            <RegularExpression ErrorText="Invalid e-mail." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("Email") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField SortExpression="SubscriptionFlag" HeaderText="Subscription:">
                <EditItemTemplate>
                    <dx:ASPxCheckBox ID="ckbSubscriptionFlag" runat="server" ValueType="System.Byte"
                        ValueChecked="1" ValueUnchecked="0" Value='<%# Bind("SubscriptionFlag") %>'>
                    </dx:ASPxCheckBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <%# Eval("SubscriptionFlag").ToString() == "1" ? "Yes" : "No" %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField ShowHeader="False">
                <EditItemTemplate>
                    <div>
                        <div class="alignButton">
                            <dx:ASPxButton runat="server" ID="CancelButton" Text="Cancel" CommandName="Cancel" CausesValidation="false" />
                        </div>
                        <div class="alignButton paddingButton">
                            <dx:ASPxButton runat="server" ID="UpdateButton" Text="Update" CommandName="Update" />
                        </div>
                    </div>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div>
                        <div class="alignButton">
                            <dx:ASPxButton runat="server" ID="InsertButton" Text="Insert" CommandName="Insert" />
                        </div>
                        <div class="alignButton paddingButton">
                            <dx:ASPxButton runat="server" ID="CancelButton" Text="Cancel" CommandName="Cancel" CausesValidation="false" />
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <div>
                        <div class="alignButton">
                            <dx:ASPxButton runat="server" ID="NewButton" Text="New" CommandName="New" />
                        </div>
                        <div class="alignButton paddingButton">
                            <dx:ASPxButton runat="server" ID="EditButton" Text="Edit" CommandName="Edit" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
        </Fields>
    </asp:DetailsView>
    <div id="ReadonlyMessageHolder" runat="server" style="color: red; margin-top: 16px" enableviewstate="false"></div>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ClubMemberId" DataSourceID="ClubMembersDataSource" />
    <ef:EntityDataSource runat="server" ID="ClubMembersDataSource" ContextTypeName="DevExpress.Web.Demos.EditorsSampleDBContext" EntitySetName="ClubMembers" OrderBy="it.ClubMemberId"
        EnableInsert="true" EnableDelete="true" EnableUpdate="true" />
    <ef:EntityDataSource runat="server" ID="OccupationsDataSource" ContextTypeName="DevExpress.Web.Demos.EditorsSampleDBContext" EntitySetName="Occupations" />
</asp:Content>
