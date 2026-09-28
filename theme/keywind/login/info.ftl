<#import "template.ftl" as layout>
<#import "components/atoms/button.ftl" as button>

<@layout.registrationLayout displayMessage=false; section>
  <#if section="header">
    <#if messageHeader??>
      ${kcSanitize(msg("${messageHeader}"))?no_esc}
    <#else>
      ${message.summary}
    </#if>
  <#elseif section="form">
    <p class="text-secondary-600">
      ${message.summary}<#if requiredActions??><#list requiredActions>: <b><#items as reqActionItem>${kcSanitize(msg("requiredAction.${reqActionItem}"))?no_esc}<#sep>, </#items></b></#list></#if>
    </p>
    <#if !skipLink??>
      <#if pageRedirectUri?has_content>
        <@button.kw color="primary" component="a" href=pageRedirectUri>${msg("backToApplication")}</@button.kw>
      <#elseif actionUri?has_content>
        <@button.kw color="primary" component="a" href=actionUri>${msg("proceedWithAction")}</@button.kw>
      <#elseif (client.baseUrl)?has_content>
        <@button.kw color="primary" component="a" href=client.baseUrl>${msg("backToApplication")}</@button.kw>
      </#if>
    </#if>
  </#if>
</@layout.registrationLayout>
