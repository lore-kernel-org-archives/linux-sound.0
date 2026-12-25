Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186398;
	b=z1ph7Q0C3cbaFKjgdqKpqHCSyFaupfvsZZLOq84Mo2RH2TIBhdmLCIXCNQsh+NPNUiOT
	 LbENVhYFqhStlgzp6jggFW3jN8bOeMIhprChSXLYrJ/h67Tf74Te2qh1UzqDvQyuHPWp6
	 UQcyzgzECM9j2k5Wzvgngn+pjjnY8mDbx8Z3YrFSlnAukp+QoAwNKepXr0FQiu9f+Tmoc
	 oPZWTOeuccLSzpJdhOnW4Pn0p1iUHQmcjQZtnwG8o4r4FoEmQecdQ0XVdcxa9MutAn1J8
	 SRhINuW1oALQNctCYUG6KSDuuzryqUAMh0C/VTAuqFJtaUxpr7sxFHiNn4eZjOQFUKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
	b=rF8708tS9HU/L7rWA5MqPhRDZXLwXPzJkXIjQtr7qMYCs8NQd66pGqL3F8exxANUKR7f
	 wLfgDiByvI1e2zmJmrUxXC0Gs4vqRdO6qF2E2ovnkKriwRxwMXoY4oAFvOsv6DsSgIPm8
	 5sTU/3EFrmLBuf1+tO/K4EQ0Ys1eRPsOaoiLhElJjstDS6il6vvQeVNJe0oIVhWN9HV6u
	 LWue8XZONOm6Gh9ank2T4iErPQhgXV1qhhy/3XALNz8PiAFty8k5RFaFu9pfPMXbmL0s4
	 We+3G5hj3V786pmg+OiAaWlTIJq8fmkXxLOAoH9j4mbImuzz6aA/538pyp13wuo6PkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzYG66fy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCF6606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 08:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzYG66fy
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7d5547177so28555847b3.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 00:13:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186397; cv=none;
        d=google.com; s=arc-20260327;
        b=T36VGqQFPvoi8eZOzZRiJljJsM0tSvQIBm73nkrzy0wGVsOGQhbJfLGitdoaQ4wGF6
         cDPqx9rgz9tBNHI/RwBv0YOrOs4LWSVfIEj4Bt1UDPZtQ25sWum4fE36MDJoxlYK9hrk
         //d7K7Wh5dvTZEx6pmyiNvwhtz50hG6+u7Whq1QIqPSaIrc7mwa1COncLMPoM8S8Xyex
         Zda4pDRmd4W0slDQV3zs7jqfbnCbbXq7kFsw+XE/5IVAYUiAXWlpFI8xncYrgWPTfd+Q
         ThQNaaGtY3m2xAqsl4SadKi+KdUz7D+9T9GiIzlfyu/QaTrOAzE0JyisLchKW65i2MGX
         FYYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=ppezLCrpNomAcrkCPA5QGiIPVvXILFgLGtBg05tUTtyEUEMVhA0jOU7S+ScIy8/W10
         Hv784W9SLt1ihKBdC2KLGjsl4GQV8IgGpIRF33ZB6aqlMy5nA0nHTJSgzxCHWEyU55U4
         fukVibaMtqo3zLU197bXyATU600LXjiRHsJffAK/zETLPqFidHs9ZXXVwqINn5CpV6gR
         mFStGtoZnsxbPMtp63OtROCtY/5QcR1RF9HPJLPhd6cQtXRWHKNi34rEQ7AHAoF/mNyX
         mK69mhKNn5sxvU5y3b7RhLg/IQYHU9zgAxVRZtrhtlheDUuQ5eHKUyEusSpx9qVNtuKC
         diew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186397; x=1798791197; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        b=tzYG66fyxIZdKHSx0/BQfbYSgFt/qzbauBb7TUQ6yorNGNcAHj75UvynCMJDgN+Bwp
         BDbrBamOobPgsHseKQ7JWWPN2uUfgxYcncAlBsf2RGP13AoPUGgEDdvRnF72DNZV5YEg
         m+CmcOBhHZ4d7E7bCtvMcXAF9w6AYToNzboHwMEb0Au6SgHEILSM7BSGKOcucdVlI1Cs
         Quzu9+rFo4lZMVG6yryhGr/xp6+iQnAs6uZppFTO1E0MlIul7lK9QyzLS8GxiE6hz62Z
         RgqyHZ9zTrv07RQ/qG7Nv/a6YLWQ4tHqBfAmWjGIRBZufCx/a8OjyFchIOdU3PNfYTh1
         5tEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186397; x=1798791197;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7rp6qEFWJODlNWQRRoZ1F6FSXPV7gpnwjTSJS0boC4=;
        b=wngnhVOCxH7uEahT5zgbXZQ8jFa2kt0GkgeysK5aFGNQ572ag9OtwewnuyqN/s8lIV
         YzZ7o80S+vWXjVZnEetchVL7mbu/pGQo9Od23o7PwNDKnS+gnT1ltRk+gm8GPVhzU0pA
         mLWn7IDLEiOZaonHZO03U3JKYSuvnXtYkcILplMxQQ5AHcZgF1A9jnXtPoczsfXx4Lbt
         PEiXKzYVFKXEBxnv9dIfq/vOD+QYPLO995evbjXaEqnGOjRuf2D5KvZPD3jviYogwODC
         ypwYEaU2R4HCuKmjPC2H6O9666DG+O2wRnniaAwd4b/RDUc7t/MozKm6odx+OXVBFkfD
         Hl4Q==
X-Gm-Message-State: AB4q+uFxLWcE3in7DtaVldzUQpngzyHWK2wznmneBb5Nl/JHxzWwZkKz
	5qG+3Ge62R7hjBNIBA0szj8iyRWsg6eotjYfNkaAiSJUSdCyvfJQTARPfWNebngKh1mjuYEyk7W
	YmfVYCvDrHVJgEHbboMTLXfA2nIiqPcI=
X-Gm-Gg: AZFdTZfkEJcBI6PNMMxwR2FUp72EDZlYhIzmu2A7LgIwkZADKkCcLrsbbPGxvCLmvbV
	bLvFVpX2wiBFj+5cW4ecL/sMzE/KBhxicdQWFzAtNe48AMRQdBy9duvUgEXqobo8V4x5+PpjzJy
	kw2fzY0836vXVjpzNsz5XZPeh4Ic3fKNVdk8tG8uWnA/2ng7mqelN+5EW2BTET/ot8YNyyEYZuE
	he/YppKJ3lOkoK8LOPprvQ6++o9VJxwmXzjzOLQ2uF/MqqMUnvJ+0t9RFglzliDVQsf5qA8C31N
	x7O4nPYVI5qYSE939HLyn2EV6GpB2gFt2kMJ+igE/4FU7Fb7IMt7LveCt1XcyMsfXp9oieHyrIp
	3fvKBRSgCutOJ2eVS66iwkJVk+4jXqWZcBHA6wzApd5jvSpjGxOENiavC6NE=
X-Received: by 2002:a05:690c:800e:20b0:8b3:56bc:497b with SMTP id
 00721157ae682-8b9191397ecmr21352887b3.16.1798186397171; Fri, 25 Dec 2026
 00:13:17 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:16 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:16 -0800
X-Gm-Features: Aa3M54q07WhGMAdS6OpXLwUlklYKq7yQwr6e0M_lksVNaTwQAjWLpmjS1iFHIoE
Message-ID: <CA+gYdc02O1Zzzf6XUOkpRFOjvbGGgudLhWDkK3-NAfKD_MhRFQ@mail.gmail.com>
Subject: [PATCH v6 3/5] ASoC: amd: yc: ask the firmware once about the ACP
 DMIC path
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The machine driver used to evaluate _WOV on its own, after the PCI
driver had already initialized the block.  Have the PCI driver run the
check once during probe and hand the resulting flag to the machine
device through platform data, following the convention used by the
other ACP platform drivers.

The machine driver now only reads the flag, so _WOV is evaluated once
per boot and the two drivers cannot reach different conclusions.

No functional change.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c   |  5 ++---
 sound/soc/amd/yc/acp6x-quirks.c |  1 -
 sound/soc/amd/yc/pci-acp6x.c    | 10 ++++++++++
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index d5dca8bc36ba..e8d1ab2eae2d 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -11,7 +11,6 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <linux/io.h>
-#include <linux/pci.h>

 #include "acp6x.h"

@@ -46,11 +45,11 @@ static struct snd_soc_card acp6x_card = {

 static int acp6x_probe(struct platform_device *pdev)
 {
-	struct pci_dev *pci = to_pci_dev(pdev->dev.parent);
+	const bool *dmic = pdev->dev.platform_data;
 	struct snd_soc_card *card = &acp6x_card;
 	int ret;

-	if (!snd_acp6x_platform_has_dmic(pci))
+	if (!dmic || !*dmic)
 		return -ENODEV;

 	platform_set_drvdata(pdev, card);
diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
index 8fe8675221b2..0849df36aea9 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -906,4 +906,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 499273784f97..943ab3e304fb 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -20,6 +20,7 @@ struct acp6x_dev_data {
 	void __iomem *acp6x_base;
 	struct resource *res;
 	bool acp6x_audio_mode;
+	bool dmic;
 	struct platform_device *pdev[ACP6x_DEVS];
 };

@@ -158,6 +159,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	int val = 0x00;
 	u32 addr;
 	unsigned int irqflags, flag;
+	bool has_dmic;
 	int ret;

 	irqflags = IRQF_SHARED;
@@ -177,6 +179,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		dev_dbg(&pci->dev, "acp6x pci device not found\n");
 		return -ENODEV;
 	}
+	has_dmic = snd_acp6x_platform_has_dmic(pci);
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
@@ -201,6 +205,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -255,6 +260,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		pdevinfo[2].name = "acp_yc_mach";
 		pdevinfo[2].id = 0;
 		pdevinfo[2].parent = &pci->dev;
+		/* The flag lives as long as the PCI device, which outlives the
+		 * platform devices unregistered in ->remove().
+		 */
+		pdevinfo[2].data = &adata->dmic;
+		pdevinfo[2].size_data = sizeof(adata->dmic);

 		for (index = 0; index < ACP6x_DEVS; index++) {
 			adata->pdev[index] =
-- 
2.98.0
