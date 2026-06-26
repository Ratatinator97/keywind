<#macro emailLayout>
<!DOCTYPE html>
<html lang="${(locale.language)!'fr'}">
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!--[if mso]>
  <xml>
    <o:OfficeDocumentSettings xmlns:o="urn:schemas-microsoft-com:office:office">
      <o:PixelsPerInch>96</o:PixelsPerInch>
      <o:AllowPNG/>
    </o:OfficeDocumentSettings>
  </xml>
  <![endif]-->
  <style>
    * { box-sizing: border-box; }
    body { margin: 0; padding: 0; -webkit-text-size-adjust: none; text-size-adjust: none; }
    a[x-apple-data-detectors] { color: inherit !important; text-decoration: inherit !important; }
    #MessageViewBody a { color: inherit; text-decoration: none; }
    p { line-height: inherit; }
    @media (max-width: 620px) {
      .row-content { width: 100% !important; }
      .stack .column { width: 100%; display: block; }
    }
  </style>
</head>
<body style="background-color:#f3f3f3;margin:0;padding:0;-webkit-text-size-adjust:none;text-size-adjust:none">
  <table width="100%" border="0" cellpadding="0" cellspacing="0" role="presentation" style="mso-table-lspace:0;mso-table-rspace:0;background-color:#f3f3f3">
    <tbody>
      <tr>
        <td>
          <!-- Spacer -->
          <table align="center" width="100%" border="0" cellpadding="0" cellspacing="0" role="presentation">
            <tbody><tr><td style="height:30px;font-size:1px;line-height:1px">&nbsp;</td></tr></tbody>
          </table>

          <!-- Logo -->
          <table align="center" width="100%" border="0" cellpadding="0" cellspacing="0" role="presentation">
            <tbody>
              <tr>
                <td>
                  <table class="row-content stack" align="center" border="0" cellpadding="0" cellspacing="0" role="presentation" style="width:600px;margin:0 auto" width="600">
                    <tbody>
                      <tr>
                        <td style="padding-bottom:15px;text-align:center">
                          <img src="https://www.pictalk.org/favicon_horizontal.png" width="180" alt="Pictalk" style="display:inline-block;height:auto;border:0;max-width:180px">
                        </td>
                      </tr>
                    </tbody>
                  </table>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- Main Content Card -->
          <table align="center" width="100%" border="0" cellpadding="0" cellspacing="0" role="presentation">
            <tbody>
              <tr>
                <td>
                  <table class="row-content stack" align="center" border="0" cellpadding="0" cellspacing="0" role="presentation" style="width:600px;margin:0 auto;background-color:#ffffff;border-radius:8px" width="600">
                    <tbody>
                      <tr>
                        <td style="padding:32px 40px;font-family:'Helvetica Neue',Helvetica,Arial,sans-serif;font-size:15px;line-height:1.6;color:#333333">
                          <#nested>
                        </td>
                      </tr>
                    </tbody>
                  </table>
                </td>
              </tr>
            </tbody>
          </table>

          <!-- Footer -->
          <table align="center" width="100%" border="0" cellpadding="0" cellspacing="0" role="presentation">
            <tbody>
              <tr>
                <td>
                  <table class="row-content stack" align="center" border="0" cellpadding="0" cellspacing="0" role="presentation" style="width:600px;margin:0 auto" width="600">
                    <tbody>
                      <tr>
                        <td style="padding:25px 0;text-align:center">
                          <table align="center" border="0" cellpadding="0" cellspacing="0" role="presentation" style="display:inline-block">
                            <tbody>
                              <tr>
                                <td style="padding:0 4px"><a href="https://www.facebook.com/people/pictalk-speech-made-easy/100086626416882/" target="_blank"><img src="https://app-rsrc.getbee.io/public/resources/social-networks-icon-sets/circle-color/facebook@2x.png" width="32" height="32" alt="Facebook" style="display:block;border:0"></a></td>
                                <td style="padding:0 4px"><a href="https://www.instagram.com/pictalk_speech_made_easy/" target="_blank"><img src="https://app-rsrc.getbee.io/public/resources/social-networks-icon-sets/circle-color/instagram@2x.png" width="32" height="32" alt="Instagram" style="display:block;border:0"></a></td>
                                <td style="padding:0 4px"><a href="https://fr.linkedin.com/company/pictalk-speech-made-easy" target="_blank"><img src="https://app-rsrc.getbee.io/public/resources/social-networks-icon-sets/circle-color/linkedin@2x.png" width="32" height="32" alt="LinkedIn" style="display:block;border:0"></a></td>
                                <td style="padding:0 4px"><a href="https://www.youtube.com/@pictalk" target="_blank"><img src="https://app-rsrc.getbee.io/public/resources/social-networks-icon-sets/circle-color/youtube@2x.png" width="32" height="32" alt="YouTube" style="display:block;border:0"></a></td>
                              </tr>
                            </tbody>
                          </table>
                          <p style="margin:15px 0 0;font-family:'Helvetica Neue',Helvetica,Arial,sans-serif;font-size:12px;color:#808080;line-height:1.4">
                            Pictalk Speech Made Easy &mdash; Association RNA W691105552<br>
                            69005 Lyon, France
                          </p>
                        </td>
                      </tr>
                    </tbody>
                  </table>
                </td>
              </tr>
            </tbody>
          </table>

        </td>
      </tr>
    </tbody>
  </table>
</body>
</html>
</#macro>
