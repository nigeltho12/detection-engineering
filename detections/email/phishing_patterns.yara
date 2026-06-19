/*
  Generalized phishing detection patterns in YARA logic, of the style used by
  message-triage platforms such as PhishER. These are sanitized TEMPLATES.

  Organization-specific values (your domain, executive names, known lookalike
  domains) are represented as [[PLACEHOLDER]] tokens and are intended to live in
  platform global variables, not in source. Do not commit real values here.
*/

rule ExecDisplayName_Spoof
{
    meta:
        description = "Display name impersonates an executive but origin or reply path is external"
        category    = "BEC / CEO fraud"
        attack      = "T1534, T1656"
    strings:
        $exec_name   = /From:.{0,80}([[EXEC_NAMES]]).{0,80}</ nocase
        $our_domain  = /From:.{0,200}@([[ORG_DOMAIN]])>/ nocase
        $replyto     = /Reply-To:/ nocase
        $replyto_ext = /Reply-To:.{0,120}@(gmail|outlook|hotmail|proton|yahoo|[[LOOKALIKE_DOMAINS]])/ nocase
    condition:
        ($exec_name and not $our_domain) or ($exec_name and $replyto and $replyto_ext)
}

rule CredHarvest_Lure
{
    meta:
        description = "Credential lure language combined with a link"
        category    = "Credential harvesting"
        attack      = "T1566.002"
    strings:
        $l1 = "verify your account" nocase
        $l2 = "your password will expire" nocase
        $l3 = "unusual sign-in" nocase
        $l4 = "reactivate your mailbox" nocase
        $b1 = "Microsoft 365" nocase
        $b2 = "DocuSign" nocase
        $link = /https?:\/\// nocase
    condition:
        $link and (2 of ($l1,$l2,$l3,$l4) or (1 of ($l1,$l2,$l3,$l4) and 1 of ($b1,$b2)))
}
