
<#import "template.ftl" as layout>
<#import "field.ftl" as field>
<#import "buttons.ftl" as buttons>
<#import "social-providers.ftl" as identityProviders>
<#import "passkeys.ftl" as passkeys>

<@layout.registrationLayout
    displayMessage=!messagesPerField.existsError('username','password')
    displayInfo=realm.password && realm.registrationAllowed && !registrationDisabled??
    ; section>

    <!-- Custom Login Template -->

    <#if section = "header">

        ${msg("loginAccountTitle")}

    <#elseif section = "form">

        <div id="kc-form">
            <div id="kc-form-wrapper">

                <#if realm.password>

                    <form
                        id="kc-form-login"
                        class="${properties.bsFormClass!}"
                        onsubmit="login.disabled = true; return true;"
                        action="${url.loginAction}"
                        method="post"
                        novalidate="novalidate">

                        <!-- Username / Email Field -->

                        <#if !usernameHidden??>

                            <#assign label>
                                <#if !realm.loginWithEmailAllowed>
                                    ${msg("username")}
                                <#elseif !realm.registrationEmailAsUsername>
                                    ${msg("usernameOrEmail")}
                                <#else>
                                    ${msg("emailAddress")}
                                </#if>
                            </#assign>

                            <@field.input
                                name="username"
                                label=label
                                error=messagesPerField.getFirstError('username','password')
                                autofocus=true
                                autocomplete="${(enableWebAuthnConditionalUI?has_content)?then('username webauthn', 'username')}"
                                placeholder=msg("enterEmail")
                                value=login.username!'' />

                        </#if>

                        <!-- Password Field -->

                        <@field.password
                            name="password"
                            label=msg("password")
                            error=""
                            forgotPassword=realm.resetPasswordAllowed
                            autofocus=usernameHidden??
                            autocomplete="current-password"
                            placeholder=msg("password")>

                            <#if realm.rememberMe && !usernameHidden??>
                                <@field.checkbox
                                    name="rememberMe"
                                    label=msg("rememberMe")
                                    value=login.rememberMe?? />
                            </#if>

                        </@field.password>

                        <!-- Credential ID -->

                        <input
                            type="hidden"
                            id="id-hidden-input"
                            name="credentialId"
                            <#if auth.selectedCredential?has_content>
                                value="${auth.selectedCredential}"
                            </#if>
                        />

                        <!-- Sign In Button -->

                        <@buttons.loginButton />

                    </form>

                </#if>

                <#if realm.registrationAllowed>
                    <div id="kc-registration" style="display: block; visibility: visible; text-align: center; margin-top: 20px; width: 100%;">
                        <span style="color: #555;">${msg("noAccount")}</span>
                        <a
                            href="${url.registrationUrl}"
                            style="display: inline-block; color: #2f63e8 !important; font-weight: 600; text-decoration: none; margin-left: 5px;">
                            ${msg("doRegister")}
                        </a>
                    </div>
                </#if>

            </div>
        </div>

        <!-- Passkey Support -->

        <@passkeys.conditionalUIData />

    <#elseif section = "socialProviders">

        <!-- Social Login -->

        <#if realm.password && social.providers?? && social.providers?has_content>

            <@identityProviders.show social=social/>

        </#if>

    </#if>

</@layout.registrationLayout>
