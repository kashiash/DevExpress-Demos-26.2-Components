/// <reference path="../../Content/Scripts/Forms.js"/>
/// <reference path="../../Content/Scripts/Scripts.js" />

(function () {
    function MailApp() {
        App.call(this);

        this.gridMailChainsIdPrefix = "GridMailChains";
        this.gridSelectCheckBoxClassName = "dxICheckBox_Office365";
        this.unreadMailClassName = "unread-mail";
        this.preventHandleDetailSelection = false;
        this.preventHandleMailGridSelection = false;
        this.isSelectionMode = false;
        this.mailViewHasHighlighttext = false;
        this.mailGridActionPopupClosedByOuterClick = false;
        this.detailGrids = {};

        this.confirmDeleteMessage = "Do you realy want to delete selected message(s)?";
        this.confirmRestoreMessage = "Do you realy want to restore selected message(s)?";
        this.confirmDraftMessage = "Would you like to save message as draft?";

        // Maps
        this.messageMenuMap = this.createRightPanelMenuMap();
        this.selectedMessagesActionMap = this.createSelectedMessagesActionMap();
        this.mailGridMobileRowMenuMap = this.createMailGridMobileRowMenuMap();
        this.mailViewMessageMenuActiveItemsMap = this.createMailViewMessageMenuActiveItemsMap();
        this.mailToolbarSelectedItemActionsFolderMap = this.createMailToolbarSelectedItemActionsFolderMap();
        this.mailToolbarNotSelectedItemFolderMap = this.createMailToolbarNotSelectedItemFolderMap();
        this.mailToolbarEmptyFolderActiveItemsMap = this.createMailToolbarEmptyFolderActiveItemsMap();

        this.updateMobileViewClassName();
        this.setTitle('Mail');
    }

    MailApp.prototype = Object.create(App.prototype);
    MailApp.prototype.constructor = MailApp;

    /* Init */
    /* Override */
    MailApp.prototype.createMobileMenuActionsMap = function () {
        var map = App.prototype.createMobileMenuActionsMap.call(this);

        map.search = this.openMobileSearch.bind(this);
        map.new = this.onNewMail.bind(this);
        map.select = this.startSelectionMode.bind(this);
        map.cancel = this.onCancelSelectionMode.bind(this);
        map.sendMail = this.onSendMail.bind(this);
        map.delete = this.onMessageDelete.bind(this);

        return map;
    };

    MailApp.prototype.createRightPanelMenuMap = function () {
        return {
            markAsRead: this.onMessageMarkRead.bind(this),
            markAsUnread: this.onMessageMarkUnread.bind(this),
            'delete': this.onMessageDelete.bind(this),
            restore: this.onMessageRestore.bind(this)
        };
    };

    MailApp.prototype.createSelectedMessagesActionMap = function () {
        return {
            newMail: this.onNewMail.bind(this),
            selectAll: this.selectAllMessagesOnViewport.bind(this),
            'delete': this.onDeleteSelectedMessages.bind(this),
            restore: this.onRestoreSelectedMessages.bind(this),
            markAs: function() { },
            markAsRead: this.onMarkSelectedMessageAsRead.bind(this),
            markAsUnread: this.onMarkSelectedMessageAsUnread.bind(this)
        };
    };

    MailApp.prototype.createMailGridMobileRowMenuMap = function () {
        return {
            read: function (mailID) { app.markMessageAs("read", [mailID]); }.bind(this),
            unread: function (mailID) { app.markMessageAs("unread", [mailID]); }.bind(this),
            reply: function (mailID) { app.replyMail(mailID); }.bind(this),
            'delete': function (mailID) { app.deleteMessages([mailID]); }.bind(this),
        };
    };

    MailApp.prototype.createMailViewMessageMenuActiveItemsMap = function () {
        return {
            Incoming: ["markAsRead", "markAsUnread", "delete"],
            Outgoing: ["delete"],
            Draft: ["delete"],
            Deleted: ["restore"]
        };
    };

    MailApp.prototype.createMailToolbarSelectedItemActionsFolderMap = function () {
        return {
            Incoming: ["newMail", "selectAll", "delete", "markAs"],
            Outgoing: ["newMail", "selectAll", "delete"],
            Draft: ["newMail", "selectAll", "delete"],
            Deleted: ["newMail", "selectAll", "restore"]
        };
    };
    MailApp.prototype.createMailToolbarNotSelectedItemFolderMap = function () {
        return {
            Incoming: ["newMail", "selectAll"],
            Outgoing: ["newMail", "selectAll"],
            Draft: ["newMail", "selectAll"],
            Deleted: ["newMail", "selectAll"]
        };
    };
    MailApp.prototype.createMailToolbarEmptyFolderActiveItemsMap = function () {
        return {
            Incoming: ["newMail"],
            Outgoing: ["newMail"],
            Draft: ["newMail"],
            Deleted: ["newMail"]
        };
    };

    /* Override */
    MailApp.prototype.onCreated = function () {
        App.prototype.onCreated.call(this);

        if(!this.isMobileView())
            this.openNewForm(this.getViewForm());
        else
            detailViewCallbackPanel.SetVisible(false);
        this.updateLayout();
    };


    /* Getters */
    /* Override */
    MailApp.prototype.getAppTitle = function () {
        if (this.getCurrentForm() === this.getViewForm())
            return "Mail View";
        if (this.getCurrentForm() === this.getEditForm())
            return "Edit Mail";
        return "Mail";
    };

    MailApp.prototype.getIsSelectionMode = function () { return this.isSelectionMode; }; // TODO
    MailApp.prototype.getIsEditMode = function () { return this.getCurrentForm() === this.getEditForm(); }; // TODO
    MailApp.prototype.getCurrentFormMailId = function () { return this.getCurrentForm() ? this.getCurrentForm().openPayload.mailID : null; };
    MailApp.prototype.getCurrentFolderName = function () { return menuFolders.GetSelectedItem().name; };

    MailApp.prototype.getMailNavBarGroup = function (mailID) { return window.mailViewNavBar && mailViewNavBar.GetGroupByName(this.getMailViewNavBarGroupName(mailID)); };
    MailApp.prototype.getMailViewNavBarGroupName = function (mailID) { return "group_" + mailID; };
    MailApp.prototype.getMailIDFromNavBarGroupName = function (groupName) { return groupName.substr(groupName.indexOf("_") + 1); };

    MailApp.prototype.getAllGridViews = function () { return [mailGridView].concat(this.getDetailGridViews()); };
    MailApp.prototype.getDetailGridViews = function () {
        var result = [];
        for (var detailGridName in this.detailGrids) {
            var detailGrid = this.detailGrids[detailGridName];
            if (detailGrid.GetMainElement())
                result.push(detailGrid);
        }
        return result;
    };
    MailApp.prototype.getAllGridRows = function (keys) {
        var rows = [];
        this.getAllGridViews().forEach(function (grid) { // TODO try to simplify
            for (var i = 0; i < grid.GetVisibleRowsOnPage() ; i++) {
                var visibleIndex = grid.GetTopVisibleIndex() + i;
                var rowKey = grid.GetRowKey(visibleIndex);
                if (keys.indexOf(rowKey) > -1)
                    rows = rows.concat(this.findGridRows(grid, visibleIndex));
            }
        }.bind(this));
        return rows;
    };
    MailApp.prototype.getSelectedMessagesKeys = function () {
        var keys = [];
        this.getAllGridViews().forEach(function (grid) { keys = keys.concat(grid.GetSelectedKeysOnPage()); });
        if (keys.length === 0) {
            var focusedRowIndex = mailGridView.GetFocusedRowIndex();
            if (focusedRowIndex > -1)
                keys.push(mailGridView.GetRowKey(focusedRowIndex));
        }
        return keys;
    };

    MailApp.prototype.isMailGridDetailButtonElement = function (element) { return element.className.indexOf("detail-button") > -1; };
    MailApp.prototype.isGridCheckBoxElement = function (element) { return element.className.indexOf("check-box") > -1; };

    /* on */
    /* Override */
    MailApp.prototype.onTopLeftMenuBackButtonItemClick = function (s, e) {
        var mailID = mailGridView.GetRowKey(mailGridView.GetFocusedRowIndex());
        if (this.isMobileView() && this.getCurrentForm() === this.getEditForm() && this.getCurrentFolderName() === "Incoming" && mailID !== null)
            this.openNewForm(this.getViewForm(), { mailID: mailID });
        else
            this.closeCurrentForm();
    };
    /* Override */
    MailApp.prototype.onTopLeftMenuSelectAllItemClick = function (menu, e) { this.selectAllMessagesOnViewport(); };
    /* Override */
    MailApp.prototype.onSearchBoxValueChanged = function (s, e) { };

    MailApp.prototype.onMessageMarkRead = function () { this.markMessageAs("read", [this.getCurrentFormMailId()]); };
    MailApp.prototype.onMessageMarkUnread = function () { this.markMessageAs("unread", [this.getCurrentFormMailId()]); };
    MailApp.prototype.onMessageDelete = function () { this.deleteMessages([this.getCurrentFormMailId()]); };
    MailApp.prototype.onMessageRestore = function () { this.restoreMessages([this.getCurrentFormMailId()]); };

    MailApp.prototype.onNewMail = function () { this.openNewForm(this.getEditForm(), { mailID: null }); };
    MailApp.prototype.onDeleteSelectedMessages = function () { this.deleteMessages(this.getSelectedMessagesKeys()); };
    MailApp.prototype.onRestoreSelectedMessages = function () { this.restoreMessages(this.getSelectedMessagesKeys()); };
    MailApp.prototype.onMarkSelectedMessageAsRead = function () { this.markMessageAs("read", this.getSelectedMessagesKeys()); };
    MailApp.prototype.onMarkSelectedMessageAsUnread = function () { this.markMessageAs("unread", this.getSelectedMessagesKeys()); };

    MailApp.prototype.onSendMail = function () {
        if (ASPxClientEdit.ValidateGroup("mail")) // TODO rename validation group
            this.closeCurrentForm({ action: "send" });
    };
    MailApp.prototype.onCancelSelectionMode = function (menu, e) {
        this.isSelectionMode = false;
        this.updateLayout();
    };

    MailApp.prototype.findDetailGrid = function (visibleIndex) { return this.getDetailGridViews().filter(function (grid) { return grid.cpMasterGridVisibleIndex === visibleIndex; })[0] || null; };
    MailApp.prototype.findGridRows = function (grid, visibleIndex) {
        var levelCount = 3;
        return Array.apply(null, Array(levelCount)).map(function (val, i) { return i; })
            .map(function (i) { return grid.GetItem(visibleIndex, i); })
            .filter(function (row) { return !!row; });
    };

    MailApp.prototype.updateLayout = function () {
        var isMobile = this.isMobileView();
        var hasActiveForm = !!this.getCurrentForm();
        var isEditForm = hasActiveForm && this.getCurrentForm() === this.getEditForm();
        var isSelectionMode = this.getIsSelectionMode();

        this.setTitle(this.getAppTitle());

        App.setMenuItemsVisible(this.topLeftMenu, !isMobile || !hasActiveForm && !isSelectionMode, ['burger']);
        App.setMenuItemsVisible(this.topLeftMenu, isMobile && hasActiveForm, ['backButton']);
        App.setMenuItemsVisible(this.topLeftMenu, isMobile && isSelectionMode, ['selectAll']);

        App.setMenuItemsVisible(this.mobileMenu, isMobile && !hasActiveForm && !isSelectionMode, ['search', 'select', 'new']);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && isEditForm, ['sendMail']);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && isSelectionMode, ['cancel']);

        ASPx.SetElementDisplay(this.getMailToolbarContainer(), !isMobile); // TODO: use css
        ASPx.SetElementDisplay(this.getMailListContainer(), !isMobile || !hasActiveForm);

        this.appsSelectorMenu.SetVisible(!isMobile);
        appBottomPanel.SetVisible(isMobile && !hasActiveForm); // TODO: use css

        App.setMenuItemsVisible(this.mobileAppsSelectorMenu, isMobile && !isSelectionMode, ['Mail', 'Calendar', 'Contacts', 'Documents']);
        App.setMenuItemsVisible(this.mobileAppsSelectorMenu, isMobile && isSelectionMode, ['markAsRead', 'markAsUnread', 'delete']);

        var action = this.getIsSelectionMode() ? ASPx.AddClassNameToElement : ASPx.RemoveClassNameFromElement; // TODO extract to method
        action(mailGridView.GetMainElement(), "mobile-selection-mode");

        this.updateFolderClassName();
        this.updateMailToolbar();
        this.adjustLayout();
    };

    MailApp.prototype.updateFolderClassName = function() {
        var appContentContainer = this.getAppContentContainer();
        var action = this.getCurrentFolderName() === 'Incoming' ? ASPx.AddClassNameToElement : ASPx.RemoveClassNameFromElement;
        action(appContentContainer, 'folder-incoming');
    };

    MailApp.prototype.clearSearchFilter = function () {
        if (searchBox.GetValue() || mobileSearchBox.GetValue())
            window.setTimeout(function () { mailGridView.ApplySearchPanelFilter(""); }, 0);
    };

    MailApp.prototype.startSelectionMode = function (menu, e) {
        this.isSelectionMode = true;
        this.updateLayout();
    };
    MailApp.prototype.replyMail = function (mailID) {
        this.openNewForm(this.getEditForm(), { mailID: mailID });
    };

    /* Layout */
    /* Override */
    MailApp.prototype.adjustLayout = function () {
        this.updateGridHeight(mailGridView);
        this.updateDetailViewCallbackPanelHeight();
        this.updateHtmlEditorHeight();

        mailGridActionPopup.Hide();
        this.updateMailGridActionPopupPopupElements();
    };

    MailApp.prototype.updateHtmlEditorHeight = function () {
        var editingContainerHeight = this.getEditingContainerElement().offsetHeight;
        var mailEditorsContainerHeight = this.getMailEditorsContainer().offsetHeight;
        var mailEditorBottomPanelElementHeight = this.getMailEditorBottomPanelElement().offsetHeight;

        var htmlEditorHeight = editingContainerHeight - mailEditorsContainerHeight - mailEditorBottomPanelElementHeight;
        mailHtmlEditor.SetHeight(htmlEditorHeight);
        mailHtmlEditor.AdjustControl();
    };

    MailApp.prototype.updateGridHeight = function (grid) {
        if (grid.GetVisible()) {
            grid.SetHeight(0);
            var containerHeight = ASPxClientUtils.GetDocumentClientHeight();
            if (document.body.scrollHeight > containerHeight)
                containerHeight = document.body.scrollHeight;

            var appBottomPanelElementHeight = appBottomPanel.GetMainElement().getBoundingClientRect().height;
            var gridElementTop = grid.GetMainElement().getBoundingClientRect().top;

            containerHeight -= gridElementTop + appBottomPanelElementHeight;
            grid.SetHeight(containerHeight);
        }
    };

    MailApp.prototype.updateDetailViewCallbackPanelHeight = function () {
        var appTopToolbarHeight = this.getAppHeaderToolbarElement().offsetHeight;
        var appBottomToolbarHeight = this.getAppBottomPanelElement().offsetHeight;
        var mailToolbarHeight = this.getMailToolbarContainer().offsetHeight;

        var height = window.innerHeight - appTopToolbarHeight - appBottomToolbarHeight - mailToolbarHeight;

        this.getMailViewContainer().style.height = height + "px";
        detailViewCallbackPanel.SetHeight(height);
    };      

    MailApp.prototype.htmlEditorAddSemanticAttributes = function (html) { // TODO check with Victor
        // TODO: ?
        var tmpContainer = document.createElement("DIV");
        tmpContainer.innerHTML = html;
        var decoratedElements = tmpContainer.querySelectorAll("span[style]");
        for (var i = 0; i < decoratedElements.length; i++) {
            var el = decoratedElements[i];
            this.replaceStyleBySemanticElement(el, "b", { name: "font-weight", value: "bold" });
            this.replaceStyleBySemanticElement(el, "i", { name: "font-style", value: "italic" });
            this.replaceStyleBySemanticElement(el, "u", { name: "text-decoration", value: "underline" });
        }
        return tmpContainer.innerHTML;
    };
    MailApp.prototype.replaceStyleBySemanticElement = function (element, semanticTagName, styleMatchPattern) { // TODO check with Victor
        if (element.style[styleMatchPattern.name] == styleMatchPattern.value) {
            ASPx.Attr.RemoveStyleAttribute(element, styleMatchPattern.name);
            var semanticElement = element.ownerDocument.createElement(semanticTagName);
            ASPx.InsertElementAfter(semanticElement, element);
            semanticElement.appendChild(element);
        }
    };

    MailApp.prototype.unselectAllGridRows = function () {
        this.getAllGridViews().forEach(function (grid) { grid.UnselectAllRowsOnPage(); });
    };

    /* Focused row + KeyboardSupport */
    MailApp.prototype.mailGridFocusChanged = function () {
        this.updateHiddenFieldState();
        var focusedRowIndex = mailGridView.GetFocusedRowIndex();
        if (focusedRowIndex === -1)
            return;

        this.getDetailGridViews().forEach(function (detailGrid) { detailGrid.SetFocusedRowIndex(-1); });

        var newForm = this.getCurrentFolderName() === "Draft" ? this.getEditForm() : this.getViewForm();
        this.openNewForm(newForm, { mailID: mailGridView.GetRowKey(focusedRowIndex) });
    };
    MailApp.prototype.mailChainGridFocusChanged = function (grid, e) {
        var focusedRowIndex = grid.GetFocusedRowIndex();
        if (focusedRowIndex === -1)
            return;
        var focusedMailID = grid.GetRowKey(focusedRowIndex);
        var navBarGroup = this.getMailNavBarGroup(focusedMailID);
        if (navBarGroup && !navBarGroup.GetExpanded())
            navBarGroup.SetExpanded(true);
    };

    MailApp.prototype.closeMobileSearch = function () {
        App.prototype.closeMobileSearch.call(this, false);
        this.isMobileView() && mailGridView.ApplySearchPanelFilter('');
    };

    /* Override */
    MailApp.prototype.prepareViewAfterMobileState = function () { 
        App.prototype.prepareViewAfterMobileState.call(this);
        this.changeSearchEditor(searchBox);
    };
    /* Override */
    MailApp.prototype.prepareViewBeforeMobileState = function () { 
        App.prototype.prepareViewBeforeMobileState.call(this);
        this.changeSearchEditor(mobileSearchBox);
        var currentForm = this.getCurrentForm();
        if(currentForm === this.getViewForm() && !currentForm.openPayload)
            this.closeCurrentForm();
    };
    MailApp.prototype.changeSearchEditor = function (editor) {
        mailGridView.SetSearchPanelCustomEditor(editor);
        this.clearSearchFilter();
    };

    MailApp.prototype.selectAllMessagesOnViewport = function () {
        var viewportRowIndices = mailGridView.GetRowIndicesVisibleInViewPort(true);
        var dataRowIndices = viewportRowIndices.filter(function (visibleIndex) { return mailGridView.IsDataRow(visibleIndex); });
        var hasAnyUnselected = dataRowIndices.filter(function (visibleIndex) { return !mailGridView.IsRowSelectedOnPage(visibleIndex); }).length > 0;

        var selectFunction = hasAnyUnselected ? mailGridView.SelectRowOnPage : mailGridView.UnselectRowOnPage;
        dataRowIndices.forEach(function (visibleIndex) { selectFunction.call(mailGridView, visibleIndex); });
    };

    MailApp.prototype.updateMailToolbar = function () {
        var currentFolderName = this.getCurrentFolderName();
        if (!currentFolderName)
            return;
        var isGridEmpty = mailGridView.GetVisibleRowsOnPage() === 0;
        var hasAnyFocusedOrSelectedRow = this.getAllGridViews().filter(function (grid) { return grid.GetFocusedRowIndex() !== -1 || grid.GetSelectedRowCount() > 0; }).length > 0;
        var mailToolbarItemMap = this.mailToolbarEmptyFolderActiveItemsMap;
        if (!isGridEmpty)
            mailToolbarItemMap = hasAnyFocusedOrSelectedRow ? this.mailToolbarSelectedItemActionsFolderMap : this.mailToolbarNotSelectedItemFolderMap;

        App.setMenuItemsVisible(mailToolbar, false, ["newMail", "selectAll", "delete", "restore", "markAs"]);
        App.setMenuItemsVisible(mailToolbar, true, mailToolbarItemMap[currentFolderName]);
    };

    MailApp.prototype.createMailGridScrollHandler = function () {
        var scrollElement = document.getElementsByClassName("dxgvCSD")[0];
        if (scrollElement.mailAppsScrollHandlerAssigned)
            return;

        ASPx.Evt.AttachEventToElement(scrollElement, "scroll", function () {
            if (this.isMobileView())
                mailGridActionPopup.Hide();
        }.bind(this));

        scrollElement.mailAppsScrollHandlerAssigned = true;
    };

    MailApp.prototype.updateHiddenFieldState = function () {
        var focusedRowKey = mailGridView.GetRowKey(mailGridView.GetFocusedRowIndex());
        if (focusedRowKey === null)
            focusedRowKey = -1;
        mailGridHiddenField.Set("focusedMailID", parseInt(focusedRowKey));
        mailGridHiddenField.Set("selectedFolder", this.getCurrentFolderName());
    };

    MailApp.prototype.deleteMessages = function (selectedRowKeys) { this.deleteOrRestoreMessages(selectedRowKeys, true); };
    MailApp.prototype.restoreMessages = function (selectedRowKeys) { this.deleteOrRestoreMessages(selectedRowKeys, false); };
    MailApp.prototype.deleteOrRestoreMessages = function (selectedRowKeys, shouldDelete) {
        if (!selectedRowKeys || selectedRowKeys.length === 0)
            return;
        var confirmMessage = shouldDelete ? this.confirmDeleteMessage : this.confirmRestoreMessage;
        var callbackCommand = shouldDelete ? "cbDelete" : "cbRestore";
        if (confirm(confirmMessage)) {
            this.closeCurrentForm();
            App.CallbackHelper.DoCallback(masterCallbackPanel, [callbackCommand, selectedRowKeys], "delete");
        }

    };
    MailApp.prototype.markMessageAs = function (type, keys) {
        if (!keys || keys.length === 0)
            return;

        this.recalcUnreadMessageCount(type, keys);
        this.updateUnreadMessages();

        App.CallbackHelper.DoCallback(mailGridView, function() { mailGridView.GetValuesOnCustomCallback(["cbMarkAs", type, keys]); }.bind(this), "markAs");
    };


    MailApp.prototype.updateMailGridActionPopupPopupElements = function () {
        mailGridActionPopup.slideAnimationDuration = 200;

        mailGridActionPopup.RemoveAllPopupElements();
        var buttons = document.getElementsByClassName("row-menu-cell");
        for (var i = 0; i < buttons.length; i++)
            mailGridActionPopup.AddPopupElement(buttons[i]);

        if (buttons.length > 1) {
            var button = buttons[0];
            var width = button.parentNode.offsetWidth;
            mailGridActionPopup.SetSize(width);
        }
    };

    MailApp.prototype.highlightMailViewText = function () {
        var mailViewNavBarElement = this.getMailViewNavBarElement();
        if (mailViewNavBarElement) {
            var searchEditor = this.isMobileView() ? mobileSearchBox : searchBox;
            var searchText = searchEditor.GetText();
            if (searchText !== "") {
                ASPxClientHtmlEditor.HighlightText(searchText, mailViewNavBarElement, "highlight-search");
                this.mailViewHasHighlighttext = true;
            } else if (this.mailViewHasHighlighttext) {
                ASPxClientHtmlEditor.HighlightText(null, mailViewNavBarElement);
                this.mailViewHasHighlighttext = false;
            }
        }
    };








    /* mark messages */
    MailApp.prototype.updateUnreadMessages = function () {
        var oldUnreadRows = Array.prototype.slice.call(document.querySelectorAll(".row.unread-mail"));
        oldUnreadRows.forEach(function (row) {
            ASPx.RemoveClassNameFromElement(row, "unread-mail");
            row.initialClassName = row.initialClassName.replace(/unread-mail/, "");
        });

        var newUnreadRows = this.getAllGridRows(mailGridView.cpUnreadIncomingMessages)
        newUnreadRows.forEach(function (row) {
            ASPx.AddClassNameToElement(row, "unread-mail");
            row.initialClassName += " unread-mail";
        });

        this.getIncomingUnreadCountElement().innerHTML = mailGridView.cpUnreadIncomingMessages.length;
    };
    MailApp.prototype.recalcUnreadMessageCount = function (type, keys) {
        var unreadMessages = mailGridView.cpUnreadIncomingMessages;
        for (var i = 0; i < keys.length; i++) {
            var key = keys[i];
            var unreadIndex = unreadMessages.indexOf(key);

            if (type === "read" && unreadIndex > -1)
                unreadMessages.splice(unreadIndex, 1);
            if (type === "unread" && unreadIndex === -1)
                unreadMessages.push(key);
        }
        mailGridView.cpUnreadIncomingMessages = unreadMessages;
    };

    /* Forms */
    MailApp.prototype.onViewFormOpened = function (form) {
        detailViewCallbackPanel.SetVisible(true);

        var mailID = form.openPayload && form.openPayload.mailID;
        if (mailID !== null && mailID !== undefined) {
            if (detailViewCallbackPanel.cpMailID !== mailID) {
                detailViewCallbackPanel.SetContentHtml(""); // TODO check with disigner empty Callback Panel
                App.CallbackHelper.DoCallback(detailViewCallbackPanel, "", "loadMessage");
            }
        } else {
            // TODO check is empty required
        }
    };
    MailApp.prototype.onViewFormClosed = function (form) {
        detailViewCallbackPanel.SetVisible(false);
    };

    MailApp.prototype.onEditFormOpened = function (form) {
        this.setFormEditorValues(null);
        this.updateFormEditorsVisibility(true);
        
        window.setTimeout(function() { this.adjustLayout(); }.bind(this), 300);

        if (form.openPayload && form.openPayload.mailID)
            App.CallbackHelper.DoCallback(mailGridView, function() { 
                mailGridView.GetValuesOnCustomCallback(["cbEditMail", form.openPayload.mailID], this.setFormEditorValues.bind(this)); 
            }.bind(this), "editMail");
            
    };
    MailApp.prototype.onEditFormClosed = function (form) {
        this.updateFormEditorsVisibility(false);

        var mailID = form.openPayload && form.openPayload.mailID;
        if (this.getCurrentFolderName() === "Incoming")
            mailID = null;

        if (form.closePayload && form.closePayload.action === "send")
            App.CallbackHelper.DoCallback(masterCallbackPanel, ["cbSendMail", mailID], "sendMail");
        if (!form.closePayload && !this.isFormEditorsEmpty())
            App.CallbackHelper.DoCallback(mailGridView, function() { mailGridView.GetValuesOnCustomCallback(["cbSaveDraft", mailID]); }.bind(this), "saveDraft");
    };

    MailApp.prototype.isFormEditorsEmpty = function () {
        var isValueEmpty = function (value) { return value === null || value === "" || value === undefined; };
        return isValueEmpty(tokenBoxTo.GetValue()) && isValueEmpty(textBoxTheme.GetValue()) && isValueEmpty(mailHtmlEditor.GetHtml());
    };

    MailApp.prototype.updateFormEditorsVisibility = function (show) {
        var detailEditorCallbackPanelContent = document.getElementById('detailEditorCallbackPanelContent');
        detailEditorCallbackPanelContent.style.display = show ? '' : 'none';
    };
    MailApp.prototype.setFormEditorValues = function (values) {
        values = values || [];
        var tokenBoxValue = values[0] || "";
        var textBoxValue = values[1] || "";
        var htmlEditorValue = values[2] || "";

        tokenBoxTo.SetValue(tokenBoxValue);
        textBoxTheme.SetValue(textBoxValue);
        mailHtmlEditor.SetHtml(htmlEditorValue);
    };

    /* Get dom elements */
    MailApp.prototype.getMailToolbarContainer = function () { return document.querySelector(".app-content-toolbar"); };
    MailApp.prototype.getMailListContainer = function () { return document.querySelector(".mail-list-container"); };
    MailApp.prototype.getMailViewContainer = function () { return document.querySelector(".mail-view-container"); };
    MailApp.prototype.getMailEditorsContainer = function () { return document.querySelector(".mail-editors-container"); };
    MailApp.prototype.getMailViewPanel = function () { return document.querySelector(".mail-view-panel"); };
    MailApp.prototype.getMailGridElement = function () { return document.querySelector(".mail-grid"); };
    MailApp.prototype.getEmptyMailViewContainer = function () { return document.querySelector(".empty-mail-view-container"); }; // TODO
    MailApp.prototype.getEditingContainerElement = function () { return document.querySelector(".editing-container"); };
    MailApp.prototype.getAppHeaderToolbarElement = function () { return document.querySelector(".app-header-toolbar"); };
    MailApp.prototype.getAppHeaderToolbarTitleElement = function () { return document.querySelector(".app-header-toolbar .title"); };
    MailApp.prototype.getAppBottomPanelElement = function () { return document.querySelector(".app-bottom-panel"); };
    MailApp.prototype.getMailEditorBottomPanelElement = function () { return document.querySelector(".bottom-toolbar-container"); };
    MailApp.prototype.getMailViewNavBarElement = function () { return document.querySelector(".mail-view-navbar"); };
    MailApp.prototype.getIncomingUnreadCountElement = function () { return document.querySelector(".categories-menu .menu-item.incoming .menu-item-count"); };
    MailApp.prototype.getEditingContainerWrapper = function () { return document.querySelector(".editing-container-wrapper"); }; // TODO rename
    MailApp.prototype.getEditingContainerHiddenWrapper = function () { return document.getElementById("editingContainerHiddenWrapper"); }; // TODO rename    

    window.MailApp = MailApp;

    App.createInstance = function (s, e) {
        return new MailApp();
    };

    /* Control event handlers */
    ControlHandlers.onSelectedFolderChanged = function (menu, e) {
        app.updateHiddenFieldState();

        app.closeCurrentForm();
        App.CallbackHelper.DoCallback(masterCallbackPanel, "cbFolderChanged", "folderChanged");

        if (app.isMobileView())
            app.setPanelVisible(appLeftPanel);
    };

    ControlHandlers.onMasterCallbackPanelEndCallback = function (panel, e) {
        app.openNewForm(app.getViewForm());
        if (app.isMobileView())
            app.closeCurrentForm();
    };

    /* Grid */
    ControlHandlers.onInitMailGrid = function (grid, e) {
        app.updateUnreadMessages();
        grid.Focus();

        app.updateMailGridActionPopupPopupElements();
        app.createMailGridScrollHandler();
    };
    ControlHandlers.onMailGridEndCallback = function (grid, e) {
        app.updateUnreadMessages();
        mailGridView.Focus();

        app.updateMailGridActionPopupPopupElements();
        app.createMailGridScrollHandler();
        app.updateHiddenFieldState();
    };

    ControlHandlers.onInitMailChainGrid = function (grid, e) {
        app.detailGrids[grid.name] = grid;
        if (mailGridView.IsRowSelectedOnPage(grid.cpMasterGridVisibleIndex))
            grid.SelectAllRowsOnPage(true);
    };

    ControlHandlers.onMailGridSelectionChanged = function (grid, e) { // TODO: try to simplify flag usage
        var mailChainGrid = app.findDetailGrid(e.visibleIndex);
        if (!app.preventHandleDetailSelection && mailChainGrid) {
            app.preventHandleMailGridSelection = true;
            mailChainGrid.SelectAllRowsOnPage(e.isSelected);
        }
        app.preventHandleDetailSelection = false;
        app.updateMailToolbar();
    };
    ControlHandlers.onMailChainGridSelectionChanged = function (grid, e) {  // TODO: try to simplify flag usage
        if (app.preventHandleMailGridSelection) {
            app.preventHandleMailGridSelection = false;
            return;
        }
        var mailGridIndex = grid.cpMasterGridVisibleIndex;
        if (!e.isSelected && mailGridView.IsRowSelectedOnPage(mailGridIndex)) {
            app.preventHandleDetailSelection = true;
            mailGridView.SelectRowOnPage(mailGridIndex, false);
            app.preventHandleDetailSelection = false;
        }
        app.updateMailToolbar();
    };

    ControlHandlers.onMailGridRowClick = function (grid, e) { // TODO
        e.cancel = grid.IsGroupRow(e.visibleIndex);
        if (app.mailGridActionPopupClosedByOuterClick) { // TODO: try to simplify flag usage
            app.mailGridActionPopupClosedByOuterClick = false;
            e.cancel = true;
            return;
        }
        if (app.getIsSelectionMode())
            grid.SelectRowOnPage(e.visibleIndex, !grid.IsRowSelectedOnPage(e.visibleIndex));
        else
            app.unselectAllGridRows();
    };
    ControlHandlers.onMailChainsGridRowClick = function (grid, e) {
        app.unselectAllGridRows();
        mailGridView.SetFocusedRowIndex(grid.cpMasterGridVisibleIndex);
    };

    ControlHandlers.onMailGridRowFocusing = function (grid, e) {
        if (grid.IsGroupRow(e.visibleIndex))
            e.cancel = true;
        if (e.htmlEvent.type === "click") {
            var source = ASPx.Evt.GetEventSource(e.htmlEvent);
            e.cancel = app.isMailGridDetailButtonElement(source) || app.isMailGridDetailButtonElement(source.parentNode) || app.isGridCheckBoxElement(source);
        }
    };
    ControlHandlers.onMailChainGridRowFocusing = function (grid, e) {
        if (e.htmlEvent.type === "click") {
            var source = ASPx.Evt.GetEventSource(e.htmlEvent);
            e.cancel = app.isGridCheckBoxElement(source);
        }
    };

    ControlHandlers.onMailGridFocusedRowChanged = function (grid, e) {
        if (!e.isChangedOnServer && !app.getIsSelectionMode())
            app.mailGridFocusChanged();
    };
    ControlHandlers.onMailChainFocusedRowChanged = function (grid, e) {
        app.mailChainGridFocusChanged(grid, e);
    };

    ControlHandlers.onMailGridCustomButtonClick = function (grid, e) {
        if (e.buttonID === "ExpandButton")
            grid.ExpandDetailRow(e.visibleIndex);
        if (e.buttonID === "CollapseButton")
            grid.CollapseDetailRow(e.visibleIndex);
        e.processOnServer = false;
    };

    /* Detail View */
    ControlHandlers.onDetailViewCallbackPanelEndCallback = function () { app.highlightMailViewText(); };
    ControlHandlers.onMailViewNavBarHeaderClick = function (s, e) {
        if (e.htmlEvent && e.htmlEvent.target)
            e.cancel = ASPx.ElementContainsCssClass(e.htmlEvent.target, "reply") || ASPx.ElementContainsCssClass(e.htmlEvent.target, "right-menu"); // TODO check parentClassName - buttons
    };
    ControlHandlers.onMessageReplyClick = function (s, e) {
        app.replyMail(app.getCurrentFormMailId());
    };
    ControlHandlers.onMessageRightPanelClick = function (s, e) {
        if (app.isMobileView())
            app.setPanelVisible(appRightPanel);
        else
            messageActionPopupMenu.ShowAtElement(s.GetMainElement());
    };

    /* Detail Edit */
    ControlHandlers.onSendMessageClick = function (s, e) { app.onSendMail(); };
    ControlHandlers.onCancelEditMessageClick = function (s, e) {
        app.openNewForm(app.getViewForm(), { mailID: mailGridView.GetRowKey(mailGridView.GetFocusedRowIndex()) }, { action: "close" });
    };
    
    ControlHandlers.onTokenBoxToGotFocus = function (s, e) {
        s.ShowDropDown();
    };
    ControlHandlers.onMailHtmlEditorBeforePaste = function (s, e) {
        e.html = app.htmlEditorAddSemanticAttributes(e.html);
    };

    /* Toolbars */
    ControlHandlers.onMailToolbarItemClick = function (s, e) {
        if (app.selectedMessagesActionMap[e.item.name])
            app.selectedMessagesActionMap[e.item.name]();
    };

    ControlHandlers.onRightPanelMenuItemClick = function (s, e) {
        app.messageMenuMap[e.item.name](s, e);
        app.setPanelVisible(appRightPanel);
    };
    ControlHandlers.onMessageMenuItemClick = function (s, e) {
        app.messageMenuMap[e.item.name](s, e);
    };

    /* Grid mobile row menu */
    ControlHandlers.onMailGridRowMenuItemClick = function (menu, e) {
        app.mailGridMobileRowMenuMap[e.item.name](menu.cpCurrentMailID);
        mailGridActionPopup.Hide();
    };
    ControlHandlers.onMessageActionPopupMenuPopUp = function (menu, e) {
        var currentFolderName = app.getCurrentFolderName();
        if (currentFolderName) {
            var activeItems = app.mailViewMessageMenuActiveItemsMap[currentFolderName];
            for (var i = 0; i < menu.GetItemCount() ; ++i) {
                var item = menu.GetItem(i);
                var isVisible = activeItems.indexOf(item.name) !== -1;
                item.SetVisible(isVisible);
            }
        }
    };
    ControlHandlers.onMailGridActionPopup_Closing = function (s, e) { // TODO
        if (e.closeReason == "OuterMouseClick")
            app.mailGridActionPopupClosedByOuterClick = true;
    };
    ControlHandlers.onMailGridActionPopup_PopUp = function (s, e) {
        var buttonCell = s.GetCurrentPopupElement();
        var visibleIndex = parseInt(ASPx.Attr.GetAttribute(buttonCell, "mailGridRowVisibleIndex"));
        mailGridRowMenu.cpCurrentMailID = mailGridView.GetRowKey(visibleIndex);
    };

    updateHandlers();

})();
