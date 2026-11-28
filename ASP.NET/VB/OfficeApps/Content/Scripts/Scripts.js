/// <reference path="..\..\..\..\..\ASP.GIT\DevExpress.Web\Scripts\Utils.js"/>
/// <reference path="..\..\..\..\..\ASP.GIT\DevExpress.Web\Scripts\Classes.js"/>

(function() {
    function App() {
        var menus = ASPxClientControl.GetControlCollection().GetControlsByType(ASPxClientMenu);
        var findMenu = function(predicate) {
            for(var i = 0; menu = menus[i]; i++)
                if(predicate(menu))
                    return menu;
            return null;
        };

        this.mobileViewClassName = "mobile-view";
        this.desktopViewClassName = "desktop-view";
        this.touchUIClassName = "touch-ui";

        this.isCreated = false;
        this.layoutBreakpoints = this.createLayoutBreakpoints();
        this.currentLayoutBreakpoint = this.getLayoutBreakpointByWindowWidth(window.innerWidth);
        this.prepareViewMethodsMap = this.createPrepareViewMethodsMap();
        this.leftTopMenuActionMap = this.createLeftTopMenuActionMap();
        this.mobileMenuActionMap = this.createMobileMenuActionsMap();
        this.mobileMenuVisibleItemNames = this.createMobileMenuVisibleItemNames();
        this.mobileMenuIgnoreInitVisibleItemNames = this.createMenuIgnoreInitVisibleItemNames();
        this.searchBoxButtonClickActionsMap = this.createSearchBoxButtonClickActionsMap();
        this.eventHandlers = this.getEmptyEventHandlers();

        this.topPanel = rootTopPanel;
        this.leftPanel = appLeftPanel;
        this.rightPanel = appRightPanel;
        this.bottomPanel = appBottomPanel;
        this.topLeftMenu = topLeftMenu;
        this.mobileMenu = mobileMenu;
        this.searchBox = searchBox;
        this.mobileSearchBox = mobileSearchBox;
        this.appTitleLabel = appTitleLabel;
        this.currentExpandedPanel = null;
        this.appContentToolbarElement = null;
        this.lastSearchValue = null;
        
        this.currentForm = null;
        this.viewForm = null;
        this.editForm = null;

        this.appsSelectorMenu = findMenu(function(menu) {
            var menuMainElement = menu.GetMainElement();
            return menuMainElement.classList.contains(App.Constants.APP_SELECTOR_MENU_CSS_CLASS) && ASPxClientUtils.GetIsParent(this.leftPanel.GetMainElement(), menuMainElement);
        }.bind(this));
        this.mobileAppsSelectorMenu = findMenu(function(menu) {
            var menuMainElement = menu.GetMainElement();
            return menuMainElement.classList.contains(App.Constants.APP_SELECTOR_MENU_CSS_CLASS) && ASPxClientUtils.GetIsParent(this.bottomPanel.GetMainElement(), menuMainElement);
        }.bind(this));

        this.attachEvents();
        this.prepareTouchUI();
        this.prepareView();
        this.initMobileMenu();
        this.prepareMobileMenu();
        this.setTitle(this.getAppTitle());
        this.initHistoryState();
        this.adjustPostponeLayout();

        setTimeout(function() {
            this.onCreated();
            this.isCreated = true;
        }.bind(this), 0);
    }
    
    App.prototype.onCreated = function() {
        handlerQueue.forEach(function(handlerInfo) {
            handlerInfo.handler(handlerInfo.s, handlerInfo.e);
        });
        handlerQueue = null;

        var loadingContainer = document.getElementsByClassName('loading-container')[0];
        if(loadingContainer && loadingContainer.parentNode)
            loadingContainer.parentNode.removeChild(loadingContainer);
    };

    App.Constants = {
        APP_SELECTOR_MENU_CSS_CLASS: 'apps-selector-menu'
    };

    App.prototype.createLayoutBreakpoints = function() {
        return {
            mobile: {
                name: 'mobile',
                minWidth: 0,
                maxWidth: 600
            },
            tablet: {
                name: 'tablet',
                minWidth: 601,
                maxWidth: 1024
            },
            desktop: {
                name: 'desktop',
                minWidth: 1025,
            }
        };
    };

    App.prototype.createLeftTopMenuActionMap = function() {
        return {
            burger: this.onTopLeftMenuBurgerItemClick.bind(this),
            backButton: this.onTopLeftMenuBackButtonItemClick.bind(this),
            selectAll: this.onTopLeftMenuSelectAllItemClick.bind(this)
        }
    };

    App.prototype.createPrepareViewMethodsMap = function() {
        return {
            mobile: {
                before: this.prepareViewBeforeMobileState.bind(this),
                after: this.prepareViewAfterMobileState.bind(this)
            },
            tablet: {
                before: this.prepareViewBeforeTabletState.bind(this),
                after: this.prepareViewAfterTabletState.bind(this)
            },
            desktop: {
                before: this.prepareViewBeforeDesktopState.bind(this),
                after: this.prepareViewAfterDesktopState.bind(this)
            }
        }
    };

    App.prototype.createSearchBoxButtonClickActionsMap = function() {
        return {
            searchBox: {
                0: this.search.bind(this)
            },
            mobileSearchBox: {
                0: this.closeMobileSearch.bind(this, true),
                1: this.search.bind(this)
            }
        };
    };

    App.prototype.createMobileMenuActionsMap = function() {
        return {
            search: this.openMobileSearch.bind(this)
        };
    };

    App.prototype.createMobileMenuVisibleItemNames = function() {
        return ['search', 'new'];
    };

    App.prototype.createMenuIgnoreInitVisibleItemNames = function() {
        return [];
    };

    App.prototype.initHistoryState = function() {
    };

    App.prototype.initMobileMenu = function() {
        for(var i = 0; i < this.mobileMenuVisibleItemNames.length; ++i) {
            if(this.mobileMenuIgnoreInitVisibleItemNames.indexOf(this.mobileMenuVisibleItemNames[i]) != -1)
                continue;
            var item = this.mobileMenu.GetItemByName(this.mobileMenuVisibleItemNames[i]);
            if(!item) {
                throw "Error find leftTopMenu item name='" + this.mobileMenuVisibleItemNames[i] + "'";
            } else {
                item.SetVisible(true);
            }
        }
    };

    App.prototype.prepareTouchUI = function() {
        var appContentContainer = this.getAppContentContainer();
        if(appContentContainer && ASPxClientUtils.touchUI)
            ASPx.AddClassNameToElement(appContentContainer, this.touchUIClassName);
    };

    App.prototype.getAppTitle = function() {
    };

    App.prototype.getEmptyEventHandlers = function() {
        return {
            onWindowResizeHandler: null,
            onPopStateHandler: null,
            onAppPanelBackgroundClickHandler: null
        };
    };

    App.prototype.attachEvents = function() {
        ASPxClientUtils.AttachEventToElement(window, "resize", this.eventHandlers.onWindowResizeHandler = this.onWindowResize.bind(this));
        ASPxClientUtils.AttachEventToElement(window, "popstate", this.eventHandlers.onPopStateHandler = this.onPopState.bind(this));
    };

    App.prototype.detachEvents = function() {
        ASPxClientUtils.DetachEventFromElement(window, this.eventHandlers.onWindowResizeHandler);
        ASPxClientUtils.DetachEventFromElement(window, this.eventHandlers.onPopState);

        this.eventHandlers = this.getEmptyEventHandlers();
    };

    App.prototype.prepareView = function() {
        for(var layoutBreakpointName in this.layoutBreakpoints)
            if(this.layoutBreakpoints.hasOwnProperty(layoutBreakpointName) && this.layoutBreakpoints[layoutBreakpointName] !== this.currentLayoutBreakpoint)
                this.prepareViewMethodsMap[layoutBreakpointName].after();

        this.prepareViewMethodsMap[this.currentLayoutBreakpoint.name].before();
    };

    App.prototype.prepareMobileMenu = function() {
        var menuMainElement = this.mobileMenu.GetMainElement();
        if(this.getMenuVisibleItemsCount(this.mobileMenu) > 1)
            menuMainElement.classList.add('several-items');
        else
            menuMainElement.classList.remove('several-items');
    };

    App.prototype.search = function(value) {
        this.lastSearchValue = value;
    };

    App.prototype.openMobileSearch = function() {
        this.mobileSearchBox.SetVisible(true);
    };

    App.prototype.closeMobileSearch = function(refresh) {
        this.mobileSearchBox.SetVisible(false);
        if(refresh && this.lastSearchValue)
            this.search(null);
    };

    App.prototype.getLayoutBreakpointByWindowWidth = function(windowWidth) {
        for(var layoutBreakpointName in this.layoutBreakpoints)
            if(this.layoutBreakpoints.hasOwnProperty(layoutBreakpointName) && this.layoutBreakpoints[layoutBreakpointName].minWidth <= windowWidth && (!this.layoutBreakpoints[layoutBreakpointName].maxWidth || this.layoutBreakpoints[layoutBreakpointName].maxWidth >= windowWidth))
                return this.layoutBreakpoints[layoutBreakpointName];
        return null;
    };

    App.prototype.setPanelVisible = function(panel) {
        if(!panel)
            return;

        if(panel.IsExpanded())
            this.currentExpandedPanel = null;        
        else
            this.currentExpandedPanel = panel;        

        if (panel.IsExpandable())
            panel.Toggle();
        else {
            panel.SetVisible(!panel.GetVisible());
            this.adjustPostponeLayout();
        }
    };

    App.prototype.isMobileView = function() {
        return this.currentLayoutBreakpoint === this.layoutBreakpoints.mobile;
    };

    App.prototype.isTabletView = function() {
        return this.currentLayoutBreakpoint === this.layoutBreakpoints.tablet;
    };

    App.prototype.isDesktopView = function() {
        return this.currentLayoutBreakpoint === this.layoutBreakpoints.desktop;
    };

    App.prototype.canViewMobileMenuItem = function(itemName) {
        return this.mobileMenuVisibleItemNames.indexOf(itemName) != -1;
    };
    App.prototype.getAlwaysVisibleMobileMenuItems = function() {
        return this.mobileMenuVisibleItemNames.filter(function(i) {
            return this.mobileMenuIgnoreInitVisibleItemNames.indexOf(i) === -1;
        }.bind(this));
    };
    App.prototype.getIsInitIgnoredMobileMenuItem = function(itemName) {
        return this.mobileMenuIgnoreInitVisibleItemNames.indexOf(itemName) != -1;
    };

    App.prototype.getAppContentContainer = function() {
        var elements = document.getElementsByClassName("app-content");
        return elements.length > 0 ? elements[0] : null;
    };

    App.prototype.getAppContentToolbarElement = function() {
        if(!this.appContentToolbarElement)
            this.appContentToolbarElement = document.getElementsByClassName('app-content-toolbar')[0];
        return this.appContentToolbarElement;
    };

    App.prototype.setTitle = function(title) {
        this.appTitleLabel.SetText(App.encodeHtml(title));
    };

    App.prototype.getTitle = function() {
        return this.appTitleLabel.GetText();
    };

    App.prototype.adjustPostponeLayout = function() {
        window.setTimeout(function() { this.adjustLayout(); }.bind(this), 0);
    };

    App.prototype.adjustLayout = function() {
    };

    /* Forms */
    App.prototype.getCurrentForm = function () { return this.currentForm; };
    App.prototype.openNewForm = function (form, openPayload, closeCurrentFormPayload) {
        this.closeCurrentForm(closeCurrentFormPayload, true);
        form.open(openPayload);
        this.currentForm = form;
        if(this.isMobileView())
            this.closeMobileSearch();
        this.updateLayout();
    };
    App.prototype.closeCurrentForm = function (closePayload, lockUpdateLayout) {
        if (this.currentForm) {
            this.currentForm.close(closePayload);
            this.currentForm = null;
            if (!lockUpdateLayout)
                this.updateLayout();
        }
    };
    App.prototype.getViewForm = function () {
        if (!this.viewForm) {
            this.viewForm = new Form(this);
            this.viewForm.opened.AddHandler(this.onViewFormOpened.bind(this));
            this.viewForm.closed.AddHandler(this.onViewFormClosed.bind(this));
        }
        return this.viewForm;
    };
    App.prototype.getEditForm = function () {
        if (!this.editForm) {
            this.editForm = new Form(this);
            this.editForm.opened.AddHandler(this.onEditFormOpened.bind(this));
            this.editForm.closed.AddHandler(this.onEditFormClosed.bind(this));
        }
        return this.editForm;
    };
    App.prototype.onViewFormOpened = function (form) { };
    App.prototype.onViewFormClosed = function (form) { };
    App.prototype.onEditFormOpened = function (form) { };
    App.prototype.onEditFormClosed = function (form) { };

    App.prototype.prepareViewBeforeMobileState = function() {
        this.searchBox.SetVisible(false);
        this.updateMobileViewClassName();
    };

    App.prototype.prepareViewAfterMobileState = function() {
        this.closeMobileSearch(false);
        this.searchBox.SetVisible(true);
        this.updateMobileViewClassName();
    };

    App.prototype.prepareViewBeforeTabletState = function() {
    };

    App.prototype.prepareViewAfterTabletState = function() {
    };

    App.prototype.prepareViewBeforeDesktopState = function() {
    };

    App.prototype.prepareViewAfterDesktopState = function() {
    };

    App.prototype.updateMobileViewClassName = function() {
        var appContentContainer = this.getAppContentContainer();
        if(appContentContainer) {
            if(this.isMobileView()) {
                ASPx.AddClassNameToElement(appContentContainer, this.mobileViewClassName);
                ASPx.RemoveClassNameFromElement(appContentContainer, this.desktopViewClassName);
            } else {
                ASPx.AddClassNameToElement(appContentContainer, this.desktopViewClassName);
                ASPx.RemoveClassNameFromElement(appContentContainer, this.mobileViewClassName);
            }
        }
    };

    App.prototype.getMenuItems = function(menu) {
        var items = [];
        for(var i = 0; i < menu.GetItemCount(); i++)
            items.push(menu.GetItem(i));
        return items;
    };
    App.prototype.getMenuVisibleItemsCount = function(menu) {
        return this.getMenuItems(menu).reduce(function(count, item) {
            return item.GetVisible() ? count + 1 : count;
        }, 0);
    };

    App.getWindowHeight = function() {
        return window.innerHeight || ASPxClientUtils.GetDocumentClientHeight();
    };

    App.encodeHtml = function(text) {
        return text.replace(/[\u00A0-\u9999<>\&]/g, function(i) {
           return '&#'+i.charCodeAt(0)+';';
        });
    };

    App.prototype.updateLayout = function() { };

    App.prototype.onLayoutBreakpointChanged = function(previousLayoutBreakpoint) {
        this.prepareViewMethodsMap[this.currentLayoutBreakpoint.name].before();
        this.prepareViewMethodsMap[previousLayoutBreakpoint.name].after();
        this.updateLayout();
    };

    App.prototype.onWindowResize = function(evt) {
        var layoutBreakpoint = this.getLayoutBreakpointByWindowWidth(window.innerWidth);
        if(this.currentLayoutBreakpoint !== layoutBreakpoint) {
            var previousLayoutBreakpoint = this.currentLayoutBreakpoint;
            this.currentLayoutBreakpoint = layoutBreakpoint;
            this.onLayoutBreakpointChanged(previousLayoutBreakpoint);
        }
        App.correctScrollPositionOnAndroid();
        this.adjustPostponeLayout();
    };

    App.prototype.onPopState = function(evt) {
    };

    App.prototype.onAppPanelBackgroundClick = function(evt) {
        this.setPanelVisible(this.currentExpandedPanel);
    };

    App.prototype.onTopLeftMenuBurgerItemClick = function(menu, e) {
        this.setPanelVisible(appLeftPanel);

        if(!this.appsSelectorMenu.IsAdjusted())
            setTimeout(function() {
                this.appsSelectorMenu.AdjustControl();
            }.bind(this), 300);
    };

    App.prototype.onTopLeftMenuBackButtonItemClick = function(menu, e) { };
    App.prototype.onTopLeftMenuSelectAllItemClick = function(menu, e) { };

    App.setMenuItemsVisible = function(menu, visible, itemNames) {
        for(var i = 0; i < menu.GetItemCount(); i++) {
            var menuItem = menu.GetItem(i);
            if(!itemNames || itemNames.indexOf(menuItem.name) > -1)
                menuItem.SetVisible(visible);
        }
    };

    App.correctScrollPositionOnAndroid = function() {
        if(!ASPxClientUtils.androidPlatform)
            return;

        var activeElement = document.activeElement;
        if(activeElement && (activeElement.tagName === "INPUT" || activeElement.tagName === "TEXTAREA") && activeElement.scrollIntoViewIfNeeded)
            window.setTimeout(function() { activeElement.scrollIntoViewIfNeeded(); }, 0);
    };

    App.createInstance = function() {
        throw new Error('The \'createInstance\' method does not have an implementation');
    };

    App.CallbackHelper = (function() {
        var callbackControlQueue = [ ];
        var currentCallbackControl = null;

        function doCallback(control, callbackArgsOrCallbackFunc, callbackKey, onBefore, onAfter) {
            if(!currentCallbackControl) {
                currentCallbackControl = control;

                control.EndCallback.AddHandler(onEndCallback);
                control.cpOnAfterCallback = onAfter;

                if(onBefore)
                    onBefore();

                if(typeof(callbackArgsOrCallbackFunc) === "function")
                    callbackArgsOrCallbackFunc();
                else
                    control.PerformCallback(callbackArgsOrCallbackFunc);
            } else {
                if(!callbackKey)
                    callbackKey = control.name;
                placeInQueue(control.name, callbackKey, callbackArgsOrCallbackFunc, onBefore, onAfter);
            }
        };
        
        function placeInQueue(controlName, callbackKey, args, onBefore, onAfter) {
            var item = callbackControlQueue.filter(function(i) { return i.controlName === controlName && i.callbackKey === callbackKey })[0];
            if(item) {
                item.args = args;
                item.onBefore = onBefore;
                item.onAfter = onAfter;
            } else
                callbackControlQueue.push({ controlName: controlName, callbackKey: callbackKey, args: args, onBefore: onBefore, onAfter: onAfter });
                
        };
        function onEndCallback(sender) {
            if(sender.cpOnAfterCallback) {
                sender.cpOnAfterCallback();
                delete sender.cpOnAfterCallback;
            }
            sender.EndCallback.RemoveHandler(onEndCallback);
            currentCallbackControl = null;

            if(callbackControlQueue.length > 0) {
                var item;
                var control;
                do {
                    item = callbackControlQueue.shift();
                    if(item)
                        control = ASPx.GetControlCollection().GetByName(item.controlName);
                } while(!control && callbackControlQueue.length > 0);

                if(control && item)
                    doCallback(control, item.args, item.callbackKey, item.onBefore, item.onAfter);
            }
        }
        return { DoCallback: doCallback };
    })();

    window.App = App;
    window.onControlsInitialized = function(s, e) {
        e.isCallback || (window.app = App.createInstance());
    };
    window.ControlHandlers = {};

    /* Control event handlers */
    ControlHandlers.onTopLeftMenuItemClick = function(menu, e) {
        app.leftTopMenuActionMap[e.item.name](menu, e);
    };

    ControlHandlers.onMobileMenuItemClick = function(menu, e) {
        app.mobileMenuActionMap[e.item.name](menu, e);
        app.prepareMobileMenu();
    };

    /* Search */
    ControlHandlers.onSearchBoxClick = function(s, e) {
        var actions;
        if(s === app.searchBox)
            actions = app.searchBoxButtonClickActionsMap.searchBox;
        else if(s === app.mobileSearchBox)
            actions = app.searchBoxButtonClickActionsMap.mobileSearchBox;

        if(actions)
            actions[e.buttonIndex](s.GetValue());
    };

    ControlHandlers.onSearchBoxValueChanged = function(s, e) {
        if(!s.GetValue())
            app.search(null);
    };

    ControlHandlers.onSearchBoxKeyPress = function(s, e) {
        if(e.htmlEvent.keyCode === 13)
            app.search(s.GetValue());
    };

    var handlerQueue = [];
    window.updateHandlers = function() {
        for(var controlHandlerName in ControlHandlers)
            if(ControlHandlers.hasOwnProperty(controlHandlerName))
                (function(handler) {
                    ControlHandlers[controlHandlerName] = function(s, e) {
                        if(window.app && window.app.isCreated)
                            handler(s, e);
                        else {
                            handlerQueue.push({
                                handler: handler,
                                s: s,
                                e: e
                            });
                        }
                    };
                })(ControlHandlers[controlHandlerName]);
    };

    updateHandlers();
})();
