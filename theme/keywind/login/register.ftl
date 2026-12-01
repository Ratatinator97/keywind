<#import "template.ftl" as layout>
<#import "components/atoms/button.ftl" as button>
<#import "components/atoms/checkbox.ftl" as checkbox>
<#import "components/atoms/form.ftl" as form>
<#import "components/atoms/input.ftl" as input>
<#import "components/atoms/link.ftl" as link>
<#import "components/atoms/select.ftl" as select>
<#assign termsUrl = "https://www.pictalk.org/" + ((lang)!"en") + "/terms-of-use/">
<#assign privacyUrl = "https://www.pictalk.org/" + ((lang)!"en") + "/privacy-policy/">
<@layout.registrationLayout
  displayMessage=!messagesPerField.existsError("firstName", "lastName" , "email" , "username" , "password" , "password-confirm" )
  ;
  section>
  <#if section="header">
    ${msg("registerTitle")}
    <#elseif section="form">
      <div x-data="{
        formValid: false,
        validateForm() {
          const password = document.getElementById('password')?.value;
          const passwordConfirm = document.getElementById('password-confirm')?.value;
          // Same rules as the indicators under the field and the realm's password policy.
          const passwordValid = password === undefined || (password.length >= 8 && /[A-Z]/.test(password) && /[0-9]/.test(password) && password === passwordConfirm);
          // The required inputs include the terms checkbox.
          this.formValid = passwordValid && Array.from(this.$el.querySelectorAll('input[required]')).every((input) => input.checkValidity());
        }
      }">
        <@form.kw action=url.registrationAction method="post" @input="validateForm()">
          <@input.kw
            autocomplete="given-name"
            autofocus=true
            invalid=messagesPerField.existsError("firstName")
            label=msg("firstName")
            message=kcSanitize(messagesPerField.get("firstName"))
            name="firstName"
            type="text"
            value=(register.formData.firstName)!'' />
          <@input.kw
            autocomplete="family-name"
            invalid=messagesPerField.existsError("lastName")
            label=msg("lastName")
            message=kcSanitize(messagesPerField.get("lastName"))
            name="lastName"
            type="text"
            value=(register.formData.lastName)!'' />
          <@input.kw
            autocomplete="email"
            invalid=messagesPerField.existsError("email")
            label=msg("email")
            message=kcSanitize(messagesPerField.get("email"))
            name="email"
            type="email"
            value=(register.formData.email)!'' />
          <#if !realm.registrationEmailAsUsername>
            <@input.kw
              autocomplete="username"
              invalid=messagesPerField.existsError("username")
              label=msg("username")
              message=kcSanitize(messagesPerField.get("username"))
              name="username"
              type="text"
              value=(register.formData.username)!'' />
          </#if>
          <#if passwordRequired??>
            <@input.kw
              autocomplete="new-password"
              invalid=messagesPerField.existsError("password", "password-confirm" )
              label=msg("password")
              showPasswordIndicators=true
              message=kcSanitize(messagesPerField.getFirstError("password", "password-confirm" ))
              name="password"
              type="password" />
            <@input.kw
              autocomplete="new-password"
              invalid=messagesPerField.existsError("password-confirm")
              label=msg("passwordConfirm")
              showPasswordIndicators=true
              message=kcSanitize(messagesPerField.get("password-confirm"))
              name="password-confirm"
              type="password" />
          </#if>
          <@select.kw
            label=msg("sourceMedium")
            name="sourceMedium"
            options=[
            {"value": "search", "label": msg("search")},
            {"value": "social", "label": msg("social")},
            {"value": "friend", "label": msg("friend")},
            {"value": "other", "label": msg("other")}
            ] />
          <input type="hidden" id="user.attributes.locale" name="user.attributes.locale" value="${(lang)!"en"}">
          <@checkbox.kw
            label=msg("termsAccepted", "<a href='" + termsUrl + "' target='_blank' class='text-primary-600 hover:underline'>" + msg("terms") + "</a>" , "<a href='" + privacyUrl + "' target='_blank' class='text-primary-600 hover:underline'>" + msg("privacy") + "</a>" )
            name="termsAccepted"
            required=true />
          <#if recaptchaRequired??>
            <div class="g-recaptcha" data-sitekey="${recaptchaSiteKey}" data-size="compact"></div>
          </#if>
          <@button.kw disabled="!formValid" color="primary" type="submit">
            ${msg("doRegister")}
          </@button.kw>
        </@form.kw>
      </div>
      <#elseif section="nav">
        <@link.kw color="secondary" href=url.loginUrl size="small">
          ${kcSanitize(msg("backToLogin"))?no_esc}
        </@link.kw>
  </#if>
</@layout.registrationLayout>