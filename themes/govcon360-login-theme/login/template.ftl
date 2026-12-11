<#import "field.ftl" as field>
<#import "footer.ftl" as loginFooter>
<#macro username>
  <#assign label>
    <#if !realm.loginWithEmailAllowed>${msg("username")}<#elseif !realm.registrationEmailAsUsername>${msg("usernameOrEmail")}<#else>${msg("email")}</#if>
  </#assign>
  <@field.group name="username" label=label>
    <div class="${properties.kcInputGroup}">
      <div class="${properties.kcInputGroupItemClass} ${properties.kcFill}">
        <span class="${properties.kcInputClass} ${properties.kcFormReadOnlyClass}">
          <input id="kc-attempted-username" value="${auth.attemptedUsername}" readonly>
        </span>
      </div>
      <div class="${properties.kcInputGroupItemClass}">
        <button id="reset-login" class="${properties.kcFormPasswordVisibilityButtonClass} kc-login-tooltip" type="button" 
              aria-label="${msg('restartLoginTooltip')}" onclick="location.href='${url.loginRestartFlowUrl}'">
            <i class="fa-sync-alt fas" aria-hidden="true"></i>
            <span class="kc-tooltip-text">${msg("restartLoginTooltip")}</span>
        </button>
      </div>
    </div>
  </@field.group>
</#macro>

<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
<!DOCTYPE html>
<html class="${properties.kcHtmlClass!}" lang="${lang}"<#if realm.internationalizationEnabled> dir="${(locale.rtl)?then('rtl','ltr')}"</#if>>

<head>
    <meta charset="utf-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="color-scheme" content="light${darkMode?then(' dark', '')}">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <#if properties.meta?has_content>
        <#list properties.meta?split(' ') as meta>
            <meta name="${meta?split('==')[0]}" content="${meta?split('==')[1]}"/>
        </#list>
    </#if>
    <title>${title!}</title>
    <link rel="icon" href="${url.resourcesPath}/img/favicon.ico" />
    <#if properties.stylesCommon?has_content>
        <#list properties.stylesCommon?split(' ') as style>
            <link href="${url.resourcesCommonPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link href="${url.resourcesPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
    <script type="importmap">
        {
            "imports": {
                "rfc4648": "${url.resourcesCommonPath}/vendor/rfc4648/rfc4648.js"
            }
        }
    </script>
    <#if darkMode>
      <script type="module" async blocking="render">
          <#outputformat "JavaScript">
          const DARK_MODE_CLASS = ${properties.kcDarkModeClass?c};
          const mediaQuery = window.matchMedia("(prefers-color-scheme: dark)");

          updateDarkMode(mediaQuery.matches);
          mediaQuery.addEventListener("change", (event) => updateDarkMode(event.matches));

          function updateDarkMode(isEnabled) {
            const { classList } = document.documentElement;

            if (isEnabled) {
              classList.add(DARK_MODE_CLASS);
            } else {
              classList.remove(DARK_MODE_CLASS);
            }
          }
          </#outputformat>
      </script>
    </#if>
    <#if properties.scripts?has_content>
        <#list properties.scripts?split(' ') as script>
            <script src="${url.resourcesPath}/${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <#if scripts??>
        <#list scripts as script>
            <script src="${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <script type="module" src="${url.resourcesPath}/js/passwordVisibility.js"></script>
    <script type="module">
        <#outputformat "JavaScript">
        import { startSessionPolling } from ${(url.resourcesPath + "/js/authChecker.js")?c};

        startSessionPolling(
            ${url.ssoLoginInOtherTabsUrl?c}
        );
        </#outputformat>
    </script>
    <script type="module">
        document.addEventListener("click", (event) => {
            const link = event.target.closest("a[data-once-link]");

            if (!link) {
                return;
            }

            if (link.getAttribute("aria-disabled") === "true") {
                event.preventDefault();
                return;
            }

            const { disabledClass } = link.dataset;

            if (disabledClass) {
                link.classList.add(...disabledClass.trim().split(/\s+/));
            }

            link.setAttribute("role", "link");
            link.setAttribute("aria-disabled", "true");
        });
    </script>
    <#if authenticationSession??>
        <script type="module">
             <#outputformat "JavaScript">
            import { checkAuthSession } from ${(url.resourcesPath + "/js/authChecker.js")?c};

            checkAuthSession(
                ${authenticationSession.authSessionIdHash?c}
            );
            </#outputformat>
        </script>
    </#if>
    <script>
      // Workaround for https://bugzilla.mozilla.org/show_bug.cgi?id=1404468
      const isFirefox = true;
    </script>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    
</head>

<body id="keycloak-bg" class="${properties.kcBodyClass!}" data-page-id="login-${pageId}">
  <div class="login-page">
    <header class="top-header">
        <div class="container-fluid h-100">
            <div class="d-flex align-items-center h-100">
                <div class="brand-placeholder">
                    <#--  <div class="logo-placeholder">GovCon360</div>
                    <div class="powered-by">Powered by Nirvana Logic</div>  -->
                    <img src="${url.resourcesPath}/img/govconLogo.svg" alt="GovCon360" class="logo-placeholder">
                </div>
            </div>
        </div>
    </header>

    <main class="main-content">
      <div class="container-fluid h-100 px-0">
        <div class="row g-0 h-100">
          <!-- LEFT PANEL -->
          <div class="col-lg-6 left-panel">
            <div class="left-content">

              <h1 class="hero-title">
                Smarter Insights.
                <span>Stronger Wins.</span>
              </h1>

              <div class="insight-card">

                <img src="${url.resourcesPath}/img/login_image.png" alt="Insight" class="w-100"/>

                <div class="row feature-row mt-4 mb-5">

                  <div class="col-md-4">
                    <div class="feature-item">
                      <div class="feature-icon">
                        <span></span>
                      </div>

                      <div class="feature-content">
                        <h3>Discover Opportunities</h3>
                        <p>
                          Find and qualify high potential government contracts.
                        </p>
                      </div>
                    </div>
                  </div>

                  <div class="col-md-4">
                    <div class="feature-item">
                      <div class="feature-icon">
                        <span></span>
                      </div>

                      <div class="feature-content">
                        <h3>Manage Pursuits</h3>
                        <p>
                          Track tasks, collaborate with your team and never miss a deadline.
                        </p>
                      </div>
                    </div>
                  </div>

                  <div class="col-md-4">
                    <div class="feature-item">
                      <div class="feature-icon">
                        <span></span>
                      </div>

                      <div class="feature-content">
                        <h3>Win More Contracts</h3>
                        <p>
                          Make data driven decisions and improve your win rate.
                        </p>
                      </div>
                    </div>
                  </div>

                </div>
              </div>

            </div>
          </div>

          <!-- RIGHT PANEL -->
          <div class="col-lg-6 right-panel">
            <div class="login-wrapper">

              <div class="login-container">

              
               <#--
                  <div class="company_logo">
                      <img alt="Company logo" src="${url.resourcesPath}/img/asponte-logo.jpeg" />
                  </div>
                  -->


                <div class="">
                  <div class="">
                    <main class="">
                      <div class="">
                        <h2 class="top_account_heading" id="kc-page-title"><#nested "header"></h2>
                        <#if realm.internationalizationEnabled  && locale.supported?size gt 1>
                        <div class="${properties.kcLoginMainHeaderUtilities!}">
                          <div class="${properties.kcInputClass!}">
                            <select
                              aria-label="${msg("languages")}"
                              id="login-select-toggle"
                              onchange="if (this.value) window.location.href=this.value"
                            >
                              <#list locale.supported?sort_by("label") as l>
                                <option
                                  value="${l.url}"
                                  ${(l.languageTag == locale.currentLanguageTag)?then('selected','')}
                                >
                                  ${l.label}
                                </option>
                              </#list>
                            </select>
                            <span class="${properties.kcFormControlUtilClass}">
                              <span class="${properties.kcFormControlToggleIcon!}">
                                <svg
                                  class="pf-v5-svg"
                                  viewBox="0 0 320 512"
                                  fill="currentColor"
                                  aria-hidden="true"
                                  role="img"
                                  width="1em"
                                  height="1em"
                                >
                                  <path
                                    d="M31.3 192h257.3c17.8 0 26.7 21.5 14.1 34.1L174.1 354.8c-7.8 7.8-20.5 7.8-28.3 0L17.2 226.1C4.6 213.5 13.5 192 31.3 192z"
                                  >
                                  </path>
                                </svg>
                              </span>
                            </span>
                          </div>
                        </div>
                        </#if>
                      </div>
                      <div class="${properties.kcLoginMainBody!}">
                        <#if !(auth?has_content && auth.showUsername() && !auth.showResetCredentials())>
                            <#if displayRequiredFields>
                                <div class="${properties.kcContentWrapperClass!}">
                                    <div class="${properties.kcLabelWrapperClass!} subtitle">
                                        <span class="${properties.kcInputHelperTextItemTextClass!}">
                                          <span class="${properties.kcInputRequiredClass!}">*</span> ${msg("requiredFields")}
                                        </span>
                                    </div>
                                </div>
                            </#if>
                        <#else>
                            <#if displayRequiredFields>
                                <div class="${properties.kcContentWrapperClass!}">
                                    <div class="${properties.kcLabelWrapperClass!} subtitle">
                                        <span class="${properties.kcInputHelperTextItemTextClass!}">
                                          <span class="${properties.kcInputRequiredClass!}">*</span> ${msg("requiredFields")}
                                        </span>
                                    </div>
                                    <div class="${properties.kcFormClass} ${properties.kcContentWrapperClass}">
                                        <#nested "show-username">
                                        <@username />
                                    </div>
                                </div>
                            <#else>
                                <div class="${properties.kcFormClass} ${properties.kcContentWrapperClass}">
                                  <#nested "show-username">
                                  <@username />
                                </div>
                            </#if>
                        </#if>

                        <#-- App-initiated actions should not see warning messages about the need to complete the action -->
                        <#-- during login.                                                                               -->
                        <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
                            <div class="${properties.kcAlertClass!} pf-m-${(message.type = 'error')?then('danger', message.type)}">
                                <div class="${properties.kcAlertIconClass!}">
                                    <#if message.type = 'success'><span class="${properties.kcFeedbackSuccessIcon!}"></span></#if>
                                    <#if message.type = 'warning'><span class="${properties.kcFeedbackWarningIcon!}"></span></#if>
                                    <#if message.type = 'error'><span class="${properties.kcFeedbackErrorIcon!}"></span></#if>
                                    <#if message.type = 'info'><span class="${properties.kcFeedbackInfoIcon!}"></span></#if>
                                </div>
                                <span class="${properties.kcAlertTitleClass!} kc-feedback-text">${message.summary}</span>
                            </div>
                        </#if>

                        <#nested "form">

                        <#if auth?has_content && auth.showTryAnotherWayLink()>
                          <form id="kc-select-try-another-way-form" action="${url.loginAction}" method="post" novalidate="novalidate">
                              <input type="hidden" name="tryAnotherWay" value="on"/>
                              <a id="try-another-way" href="javascript:document.forms['kc-select-try-another-way-form'].requestSubmit()"
                                  class="${properties.kcButtonSecondaryClass} ${properties.kcButtonBlockClass} ${properties.kcMarginTopClass}">
                                    ${msg("doTryAnotherWay")}
                              </a>
                          </form>
                        </#if>

                          <div class="${properties.kcLoginMainFooter!}">
                              <#nested "socialProviders">

                              <#if displayInfo>
                                  <div id="kc-info" class="${properties.kcLoginMainFooterBand!} ${properties.kcFormClass}">
                                      <div id="kc-info-wrapper" class="${properties.kcLoginMainFooterBandItem!}">
                                          <#nested "info">
                                      </div>
                                  </div>
                              </#if>
                          </div>
                      </div>

                        <div class="${properties.kcLoginMainFooter!}">
                            <@loginFooter.content/>
                        </div>
                    </main>
                  </div>
                </div>

              </div>

            </div>
          </div>

        </div>

      </div>
    </main>

    <footer class="footer-area portal_footer">
      <div class="container">
          <div class="row justify-content-between align-items-center">
              <div class="col-12 col-sm-12 col-md-auto">
                  <div class="rights_reserved">
                      <p>© 2026 GovCon360</p>
                  </div>
              </div>
              <div class="col-12 col-sm-12 col-md-auto">
                  <ul class="terms_privacy">
                      <li>
                          <a href="https://www.nirvanalogic.com/privacy-policy">
                              Privacy
                          </a>
                      </li>
                  </ul>
              </div>
          </div>
      </div>
  </footer>

  </div>
</body>
</html>
</#macro>
