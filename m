Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242252;
	b=SSPoRqZZNE+9LTNhfWMgydXuGgXzR5C077Svsf9XqYa2gOfvT6/oy57n9tO0U+EepfXv
	 CWA/iY1qOI3XIOS9UaUBFCjJwNL1D/T66lrYOZEHM/gXvCQP682RA6hDjAZmegArrxadw
	 gJOzmY5SQQnTV/pZzUIRsbCJgP9ud0jtkPBdSh3VFrD7RrirUMuuJlbdf+yu53kC9lmrt
	 ua7anzwCs85tucwaUY+4yfm9CIQQve3dNYXTupM8f+YVsiu/exDhbFeIGoIgIE3SIWTbu
	 vyeWrEobCppPWHwS4oKfzD5fiS/nqDDLrYqFdkOyTGmb0nQA8+3MZrd9olg6VRUgMcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
	b=uQpqyxd71tNHrUFrxkpxu26VsGE8iTpScKyGiut41XB3XISoXaairvgjNE6RKKccF84/
	 PjodlE0oiTcpKB8cIqNsXDd5Ir+CzGh7pAFydGndOvo2Qi3gmwaW0GBnIVpMBMwy86ukm
	 PV7nCGreCZlJ/MlBYGCPROprQJebSQetFwYscbQkEogF3tkXh+tqHwKdvzJpg1oOHM19j
	 05k2EZTnPLESjySxUUHHgCeQYguy5VtDQcpP7zzQte0YKNm+EcUnmqm7QPmsQPjF1dZT+
	 FTo2t8Qv/LWbTHw0oDA26L9Ib5q5kjXeX1s4/CE9apOqO02gNvJdW4If28Z3TJDL3Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvr4ZLM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987E7606A6B2
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987E7606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nvr4ZLM
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso14322029d50.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242251; cv=none;
        d=google.com; s=arc-20260327;
        b=VrXxxoqDl5BsEaVpM1xB+e1KG7m3JOIpMJhfgKrHLIqcQtuIp3zPQMjpnCrh4DfTog
         jTfbH4YD1a4nyvPPyGssfA40nOj1Ovl4bbRmll0gOrW3ewAWm9AB4QCy55b+TvCe+2b0
         5l888uA/sHb0LCtKLeWwHkdgi1rCMI94yQ9cF+HHH9Z+99noiJ8hQOPBkitc46IzXTjj
         5c8+NxfEEEPENFTK+4eJs3Aw2dmjE7icxsSq0VQDxIv7bW7PkEiqmYhDS1WaqzEpFXtk
         Vvgoj3wf6Jc2m3ezZG1BlydsoU9YpigHMYPtB8N65uqEGFUsLXgqWgkgnuznVsEZLiPR
         jBLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=fB1RrxZhvOXPjkDP3qPd+6bAWHoo28rWUxjgwzOml8Zrmtor2rWam87sdVYN5/Qr1t
         5QCgXsDIm0foRwutyeB+O9ByJIJp3f21F72qtu1L1GuxdtfD0JXPut8aKyf5qqDLZGkn
         e4s5n9ZYViockCNYLixF+cXwwiNq2/HeQmIbz5ycKmSGsUWvD6nkSpyAWh7XBxiDER2G
         09EyIJWSPHahf3darU8aILpwQVOHaF44wtb9HP6ZKoYnYuHs9785AFieJIn2EqwKe6lB
         N5mVJ4BpyfO//wq4eLy1hQi3P3aBlnzWgeBn0Wr4nr91RPTOoa3728UVBb/osqSA1uaq
         KpBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242251; x=1796847051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=0nvr4ZLMcbcfHlUGyvp8luqvYUkBZPESdY8T9qZ0WFHaPSym36YtaGCA4OPVB3laoz
         +tpbHhXEXzMIBTR87aGMUwHf4Gm4zXv1GYNLzIkUIDekdfevrsuxYENVY3V6wPiSHOWX
         1HyJ7qTif3LeDQpk4MM7WJXm1tK0ZnCBCfIHXuoOl/AoVkMAGhGDV4sDcUwYAN2gVOxO
         2IGmnKfHubtZ9fLgq1jYuPqcLQT4d/GOugcLuefQWbjt03bwpw1gnEiG8XQE5GVcfMjJ
         q9aem4KCdhUbKNnMaLgKy6o9YPmIQvHQIpj05JgcXkQq5BCzIP4B5zspq/9B4BfL4yuY
         pYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242251; x=1796847051;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t3ZW3Qi4saxFxDZW8CCbPp+rE8JlIDE3UgM3K5ZAVY=;
        b=aMvSrKQ7o0xA7j/etn+D2JEymZY6o24gMmteXlMuwnAW6tjgUflQt064hQvkPCasDp
         zWTGIlCORPeoRbB4aBaZv+186m4XQRypzLqc1JdjstwM7M1tvTp4DK5Xx1X8VUH/eHWh
         xmEjOwuBiB7cQ7L6YhOzyZ/M7avNT/A+Edkdmo6/VdwKbr+aOCV3ibbGMPi/V8zM8B4G
         IcbTm8c91oLs8aHlbVixOU+LLa1COA6o0SsQAB5VOVXXbVLVGhmRvStpbHgNHkz0b97O
         vsAbxPu/XPoT1Y6akzXeu98mZwt3oZFLg8swXyNcozn5An3GwKDD4J29+E674fpidozw
         TUVg==
X-Gm-Message-State: APuU4Z/AkDKaf1Ojl1iZIGl5Fm0MjCcET8yCwXL0C7CnuTAnT6Y1q/sY
	uxb78PsXy6Y8wx05SPRhrl4PFNHZw4Rn2gl8DU78jq1wYd1K0P35uiAr/87lZbtVd4r4MJk9E9f
	HKfxiY5SG7f+hVJtJp0CQ3d8brltLQNg=
X-Gm-Gg: AZFdTZeJzvcqMWQCyNjuGj+0pdqlLalmcAGqYU3jfb9iYdfdb0B2yCHCLipUjG8c0I/
	8T9Tr0b2PrXFIIwtmEALG/giwkBUGvtv7ebPxxRp0UJTOuvsKjWxk2bB5a7M+LVA2eeRNgDkby9
	fVdgwtBdffQv9ZM/tVM1D1QcqOUxliXKp+bX36z7YC9VHj2n829xyNWr0f+Ipz/M7QQX/BKmabv
	eTGleGGpJhbhLRI7DstbPjOibu+S5lg+cgCFMAObTWEtU1zzEcPmBjA/Jh3lPvy40wLM+cXeSUi
	3aWxrhP7wLTZuCOJf1PLWSJefk+wmi3w1YYY9R0jhLa0UAk89AXYFbvzygRr11xqq9J2pUdfRx2
	tTpHZax+z+7f5a+k3qsW/T6o01YK4x50frSbh
X-Received: by 2002:a05:690c:6512:b0:8b1:60a1:cd3c with SMTP id
 00721157ae682-8b5204dd9bbmr224881537b3.41.1796242250513; Wed, 02 Dec 2026
 12:10:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:48 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202201035.40454-1-a18165943161@gmail.com>
References: <20261202201035.40454-1-a18165943161@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:48 -0600
X-Gm-Features: Aa3M54ocuRk2rz6Pd-0GBUS3iNTklXeBVcuKH0blcp-nnrOq76kKJppR_7N33ZQ
Message-ID: <CA+gYdc3L5cRmc9z2=XU6patnzZtkQzDw5WiV96Wi6=vx0Be_-g@mail.gmail.com>
Subject: [PATCH 5/5] ASoC: amd: yc: allow forcing the ACP DMIC decision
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
