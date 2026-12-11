<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=messagesPerField.exists('global'); section>

    <#if section = "header">
        ${msg("registerTitle")}
    <#elseif section = "form">
        <style>
            /* page ko content ke saath lamba hone do, taaki footer form ke upar na aaye */
            .login-page { height: auto !important; min-height: 100vh; display: flex; flex-direction: column; overflow: visible !important; }
            .login-page .main-content { flex: 1 0 auto; }
            .login-page .main-content, .login-page .main-content .h-100, .login-page .row.h-100,
            .login-page .left-panel, .login-page .right-panel, .login-page .login-wrapper, .login-page .login-container {
                height: auto !important; max-height: none !important; overflow: visible !important;
            }
            .login-page .portal_footer { position: static !important; flex-shrink: 0; margin: 0 !important; }
            .login-page .right-panel { padding-top: 24px; padding-bottom: 32px; }

            /* compact do-column form */
            #kc-register-form { grid-template-columns: repeat(2, minmax(0, 1fr)); column-gap: 14px !important; row-gap: 12px !important; }
            #kc-register-form > * { grid-column: 1 / -1; min-width: 0; }
            #kc-register-form > .reg-half { grid-column: span 1; }
            #kc-register-form .form-label { margin-bottom: 4px; font-size: 14px; }
            #kc-register-form .form-control { height: 44px; min-height: 44px; padding-top: 8px; padding-bottom: 8px; font-size: 15px; }
            @media (max-width: 575px) { #kc-register-form > .reg-half { grid-column: 1 / -1; } }
        </style>
        <form id="kc-register-form" class="${properties.bsFormClass!}" action="${url.registrationAction}" method="post" novalidate="novalidate">

            <#list profile.attributes as attribute>
                <#if attribute.name != "locale">
                    <div class="${(attribute.name == "firstName" || attribute.name == "lastName")?then("reg-half", "")}">
                        <label for="${attribute.name}" class="form-label">${advancedMsg(attribute.displayName!attribute.name)}<#if attribute.required> *</#if></label>
                        <input id="${attribute.name}" name="${attribute.name}" value="${(attribute.value)!''}"
                               type="${(attribute.name == 'email')?then('email', 'text')}"
                               class="${properties.bsInputClass!} <#if messagesPerField.existsError(attribute.name)>${properties.bsErrorClass!}</#if>"
                               <#if attribute.readOnly>readonly</#if> />
                        <#if messagesPerField.existsError(attribute.name)>
                            <div class="invalid-feedback d-block">${kcSanitize(messagesPerField.get(attribute.name))?no_esc}</div>
                        </#if>
                    </div>
                </#if>

                <#if passwordRequired?? && (attribute.name == "username" || (attribute.name == "email" && realm.registrationEmailAsUsername))>
                    <#list ["password", "password-confirm"] as field>
                        <div class="reg-half">
                            <label for="${field}" class="form-label">${msg((field == "password")?then("password", "passwordConfirm"))} *</label>
                            <input id="${field}" name="${field}" type="password" autocomplete="new-password"
                                   class="${properties.bsInputClass!} <#if messagesPerField.existsError(field)>${properties.bsErrorClass!}</#if>" />
                            <#if messagesPerField.existsError(field)>
                                <div class="invalid-feedback d-block">${kcSanitize(messagesPerField.get(field))?no_esc}</div>
                            </#if>
                        </div>
                    </#list>
                </#if>
            </#list>

            <#if termsAcceptanceRequired??>
                <div class="form-check">
                    <input type="checkbox" id="termsAccepted" name="termsAccepted" class="form-check-input" />
                    <label for="termsAccepted" class="form-check-label">${msg("acceptTerms")}</label>
                    <#if messagesPerField.existsError("termsAccepted")>
                        <div class="invalid-feedback d-block">${kcSanitize(messagesPerField.get("termsAccepted"))?no_esc}</div>
                    </#if>
                </div>
            </#if>

            <#if recaptchaRequired??>
                <div class="g-recaptcha" data-sitekey="${recaptchaSiteKey}"></div>
            </#if>

            <button type="submit" class="${properties.bsButtonPrimaryClass!} ${properties.customSubmitButtonClass!} w-100">${msg("doRegister")}</button>

            <div class="text-center">
                <a href="${url.loginUrl}">${kcSanitize(msg("backToLogin"))?no_esc}</a>
            </div>
        </form>
    </#if>

</@layout.registrationLayout>