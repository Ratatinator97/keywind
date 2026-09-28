<#import "template.ftl" as layout>
<#import "components/atoms/button.ftl" as button>
<#import "components/atoms/button-group.ftl" as buttonGroup>
<#import "components/atoms/form.ftl" as form>
<#import "components/atoms/link.ftl" as link>

<@layout.registrationLayout displayInfo=true; section>
  <#if section="header">
    ${msg("emailVerifyTitle")}
  <#elseif section="form">
    <p class="text-secondary-600">
      <#if verifyEmail??>
        ${msg("emailVerifyInstruction1", verifyEmail)}
      <#else>
        ${msg("emailVerifyInstruction4", user.email)}
      </#if>
    </p>
    <@form.kw action=url.loginAction method="post">
      <@buttonGroup.kw>
        <@button.kw color="primary" type="submit">
          <#if verifyEmail??>
            ${msg("emailVerifyResend")}
          <#else>
            ${msg("emailVerifySend")}
          </#if>
        </@button.kw>
        <#if isAppInitiatedAction??>
          <@button.kw color="secondary" name="cancel-aia" type="submit" value="true" formnovalidate="formnovalidate">
            ${msg("doCancel")}
          </@button.kw>
        </#if>
      </@buttonGroup.kw>
    </@form.kw>
  </#if>
</@layout.registrationLayout>
