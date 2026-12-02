Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242642;
	b=3IM9AgXj90ipnCIBMwbWsP55WyLzeRJLvlMSGYXQLLdiCd5k64njtSJotRiLuWdEej8m
	 bniw3QpPNaxpVm8srarDTGPAWTuCULaNT99/pHdkHLig1w6/t0YI6r1/AS4GpeMOjpl4y
	 SfBhPjK6ggOYgHNJ+PCXnLK6sWWlLU5GlJRg2+o8zbAU8wmXA9wnS8mfAFCfEv/e0Gaxv
	 EvN7cL9xPB/AETl5EFaxMeOANiuVhOyQ4kXR5MxfElBUTWCAnISfFb0Pe8HDhmlMhane3
	 Yk+N04cUlVpBn242YKasY+k5FjNK2AYX57dS8C/EPeKSZhorCmSMpSF4a+hxPMF69fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
	b=JXkPO04e7hrE5HCL/qoKcdaVKBd0CYhOnSgGjUe/Fm8PcHVs7ViAQGS74t2PGL1m5u/d
	 0M0C+3AgPh4LJKk/px3a4yXnPXtMORX65OgRrtMpN/Agn3BygKB0JFNRivGbzs8gHCFSA
	 VT4U48rih+1zNecFoneFu2nqiVyGMuMRt0PJjW8FwdNLOo+nxES6Ait4yzzrFhJ8cC+V+
	 oZog0RRezzTfPWOjSknOPgXazyfHZ5bdQtFvmvtSRjIqvm0G0oLd1cwPqPFsoT9UowWL6
	 DCzvYzj3tGXQbDRyoa5d4ZOO4hGEF6Qi6e1gle0nbzQI2dXcm3R9Z3ejxNx3aVBvKUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YQO0zJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9A0606A32D
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YQO0zJ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5e346b658so11812567b3.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:17:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242641; cv=none;
        d=google.com; s=arc-20260327;
        b=IKn3gNkT3LLMCXClWgmQ5kZCiuFCnd5k3LrDZsvDrnXxvIEG/hL1vRVU8VlBiHmYg3
         4BpUALFY6EF3M8K1WznXmRsJuG7a/uLtLZYRq7lmzve4WlHT4N2bM9fmu8ODiA7ixZEw
         AmBYN5MV+lbfbuGAMEtIY7m4J2LPuFSr2CeyDqrGKo311oMwx3qGNbiCYzS7h5n/M5pa
         wJzqRqe5YY99u7YrvogZqCOMLU1m4t3DEpkabQEA0ndVZIjmp8Bq/Tp1gfTisc/LRrHC
         xvxyv01+jSi5D9lL3xFy/ceKhgkQPcpNkkkk2LeIoOXvziMDJ3aS498OR5VVMwlFVwqu
         BsKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=LsTz8ZIWwfuY9k2g8Yf2BiEvE2ztFmRIGri3mWTEsUDtf34c15jzwgbVvUWE8sE46f
         EUEOCdwqFsSCcPhZ1oONUBtqKQiHhZ986abBUYAVGYtcmz1ToAPZ49wKMOSNpdVYpRjs
         1noRU8hIqVnpJSNZm80+e7SLcXS/xICWSEQHoa4xETKUQTeKhdZ5LMT3PizKnyR5w0VD
         JIKOIi4YQk1y53dB/9VdycCoMLplWlDvNWqMGB0n12lZMGgFW58pCjYR9aSzyYZA3krU
         VXMSQppc8IunJcapJXxvonkVHd0PEKkeNTHbQQN/aqIb4K3tGTz9gENjw7IW953Nm0xk
         5Qcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242641; x=1796847441; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=W0YQO0zJkj8tsKwzYq20yj77AIgqM3oZcJXDRduZsLbWAjElgb6k1KoUl0ze2LKYUd
         Igsy6uaoCeDBnOKNuusIs8tGY/Eg/A/Ns2YyrZsx0PeYjF9Hj7223RGAKbX3QEu+Taig
         wWMrt/UtRYuLabItuRVuxYq+tGsgUlBa1DPSx5s3oPhgliHny8jv2OWrdwymC7s2fmHl
         ywAnMRfDTEWQoHvwcQLk+7TtfTuSaqJTsslFpropgv48dKvkzSq3GHNCi6eK1YRYrJX5
         0OrTuWwf1Ary7A0Dv7EJLYn2rLLZ1Z2uFYeM5TmqDkQXtKbjnPzc/dm+sw1/OTUsWw//
         5KOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242641; x=1796847441;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=PvYq9LzzuC15OwrNZeHk28SR1xSCp1uRWV4Fxg5Jz4GJq6/GzTehqiSGa9fmfWOm/Y
         aWFv2/qJfyycLDN1fMEcOj8TFkl8ZrXIduhlAhlaEp905koO6iPSx5EOySY1qcfc24wG
         4cf7XTaknQwc75LfYwKlUKHlg2qGKNvkWb1OlVSRS43HIaYGTWsZ7ly5rFzrANgClhNX
         4rTfLNS1FcLOsnjpjfgnIxE14wS/CnKO/JDt9MHvQSIXTzl4v3Pw+R8xVwytpjiEHidU
         7mSyBVPgtGi4OSpggzNE6pJTwtgMq2/EM1O8M1THOfW8A2unwb7G815e8Ul2MczV9b3j
         NRLw==
X-Gm-Message-State: APuU4Z9FrtrGNthOVXpimcweaTkTj69CPl5NouWEckA1WtsCMk5u1UIz
	2QGJhXqwrZwVBkykrWZODYXKJs/Q0DRDIXf0mF8ZJPOEucHXctr298qs7jRLge7GC+V8VOmqfw5
	SWsYgtt38re3D+hqilPFvVaEngp4mxsg=
X-Gm-Gg: AZFdTZeTC8LlRkMsQN5fPoFfvkWZAZJvaMF/Le6K4+ocX3MAGtgQ3DyewkRpqEeXzc5
	PEEHPp+oHccaL7DNtX29b5Ur0cQUescd55lwdVycmWu+NyF3Q8Uv6L6wfqxbigNi+i6xADNUbKi
	IMMOKDOkngTLRqKFT6wU6fi4maZG/L/UKRHBJZXRnEjGK8ioU/dZfxheEdDhwIZrR2iLfM2i6ic
	KPTSb78IK3gHsOcSmxS67gGlwPYsLoM4H72wg4zeAUhBwJLH1YiT29oCcsDUH5MkC023FlbBpX8
	GZa5o8WqFPBbPIU18LW/bA0IQK6wLj0XVx3HbhU79FeZ07mVzpgv2FWWTCpS8WkhmNIxbubt79D
	cODEYUsSuxF1GFe6nX5kLjPcQgkrlOEZfqQUh
X-Received: by 2002:a05:690c:3589:b0:8b4:deb1:4aef with SMTP id
 00721157ae682-8b5201f190cmr211975567b3.0.1796242640901; Wed, 02 Dec 2026
 12:17:20 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:19 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:17:19 -0600
X-Gm-Features: Aa3M54qMIOKmkFmmo77JHsMtWyb_5HyBbGeQEvNwKVI34iG1dggPHPxsdYwZPAo
Message-ID: <CA+gYdc2tzXdn4mRBuv6RpTob7MF-9PrkdAenqDH=Jfg=W=onNQ@mail.gmail.com>
Subject: [PATCH v2 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Board detection can be wrong in both directions: a board may wire the
DMIC without being listed, and a listed board may have it disabled in
firmware.  Follow the snd-intel-dspcfg.dsp_driver convention and add a
read-only module parameter so the decision can be overridden from the
kernel command line or modprobe.d:

  snd_pci_acp6x.dmic=0  auto (default)
  snd_pci_acp6x.dmic=1  force the DMIC path on
  snd_pci_acp6x.dmic=2  force it off

The override is applied inside snd_acp6x_platform_has_dmic(), so the
flag handed to the machine driver already reflects it.  Forcing it on
initializes a block that shares its clock domain with HDA; that is the
caller's choice and may break HDA on boards that do not wire it.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 8b9b0338f7db..44c990f68e07 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -19,6 +19,17 @@

 #include "acp6x.h"

+enum acp6x_dmic_mode {
+	ACP6X_DMIC_AUTO = 0,
+	ACP6X_DMIC_ON,
+	ACP6X_DMIC_OFF,
+	ACP6X_DMIC_LAST = ACP6X_DMIC_OFF,
+};
+
+static int dmic;
+module_param(dmic, int, 0444);
+MODULE_PARM_DESC(dmic, "Force the ACP DMIC path (0=auto, 1=on, 2=off)");
+
 static const struct dmi_system_id yc_acp_quirk_table[] = {
 	{
 		.matches = {
@@ -807,6 +818,9 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
 	const union acpi_object *obj;
 	acpi_integer wov;

+	if (dmic > ACP6X_DMIC_AUTO && dmic <= ACP6X_DMIC_LAST)
+		return dmic == ACP6X_DMIC_ON;
+
 	/*
 	 * _WOV is the firmware's own verdict: zero means "no DMIC path",
 	 * anything else means "look further".  Without the method only the
-- 
2.56.1
