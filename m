Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300013;
	b=eE5t58EjuPCnOPtZ6llzpRQlBPpF/dmOwYZQRFuKgS1/fEPxH41tx4Y2yCa1UnrKyeZj
	 W34PLIKvjnHETYGsLPEVzUlcEcQSjdqFDs65naP1vU3n+ukNIdqpUqWSJjmfIS7efeKk1
	 s6LzzkVl4zNS1IC3Y3NZsVN/YehWC5mxc51JFmxbAQrnlQIPCX/5rt21EEiviSxl9BseY
	 AY0vt3WD05fzPm1JKUfS4fwGnXaDmt6Njesvmya1bmm3pA4OY6SJ4vqfVYvbcYrIrfwzv
	 NpLqh/iAKsABHAZulEhMVJxTBBNJnfDI2tb0wwM5TUwHwS2LeUpJmY90euYhJiMctvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
	b=ZxV4PMGvpuFtiNWKhXVsC6EKe7mE9pPk0KoVDQUtIRabm5pW9D/Ans1qgzTc21ePCeGI
	 1LH92JaONh6Hjl14nnDrifcgVmQ/s66DGnDCQrKorptiuFkvX6dFVxiHTHYtKTSKn47vi
	 W9pHEGg5wJikn5nuS6JktRSPt+fBO90QKEh7ugj0KUdalkgm+lQSBL/RqRs9BedkqDit7
	 ecx2nrwRobRPWSzriC6BcLcowLs/QmTQRsDWeNuwPncFzTfgmi8bbZo7AqQrb+VDE4GlK
	 L8gAwTuTqRuRJytWsXR8WT+pFAAveauHbYkv7SHjRuZ1+bH6hrxam1qkbglJIQyMr5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+OPQg2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4C8606B1C9
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4C8606B1C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+OPQg2f
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67c0bd676eeso9964403d50.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:13:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300010; cv=none;
        d=google.com; s=arc-20260327;
        b=dTBXim+EudIgOxf3v2vt6tRMM2XcB4pSFF1KKawpNQql27OTzITsDlrdFHpMwDPenH
         L4XRXA10yMxVSrVT2ttEy6srZsTD/IjFinvy1gZL25j2/e50c++vNV9AauzByiZta8/x
         njJuLZyeJV4xfk4SWIBH7RLbuh35muTyjp/xTUwOUoYZtS2Wnt04tznDvmUqCbULk757
         XDZ88sL5oPtkfSbeP6zYhlfjuJsNUTJhQDh9AlSOO/YKl8lIiup6WqgZQHBXWrjvxXhk
         AAO2z8MMUUeMXcA7+PRoz0glEcZhqh099+2HkZvHq4Yjw8lXhSzkifx3jOcKnI7b8Uc4
         1IuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=WTiAMsfTQQPgGansBr6xbVGQkz88O0PkhFZfDeSeQHnSnNb7Q4ubhvtBLPj4IqWekc
         7A2MFNgNGhjcgfbfpfG/lY+ToLBkIvb9AXyeAY/FS0JokW7mJ/HyLV7QJJh8BVwyOl2t
         wMUWu7SnNe9FP8qixLimN3k9FkWF7CHopWE5lnSOIrRGU5PihPnydgjBM3dl/tbHgDVq
         7P6ItroEub/73Oys7AJHAkSMU3bFOqfefPCH7iS/o7yeuUW4w7IQ4L2TX39BVcukCXJr
         9nhuQp0UiUAnSIjTu212dsbizsV0slvaQoHT4i3lR7pK856onU84+kfn4CSMxUQ6j9x5
         NFMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300010; x=1796904810; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        b=p+OPQg2fceS7hO3eNo1b6rrApZMeKLSBONVVRZgcPyXfqI9U5tmQY7SXtBNIaM748V
         Jr0YnEby8lEchA62fqllTJGv1WOSojZkRbHKZ0DXroOPVKN+LrHD8SYLlgXh/Jh6hgzZ
         Atm9dOR10l+1ziIWh1myqOQN6766nPu+q3PXyJeVo8jIll2r/twNDoTN/dq0cg2wrLwF
         xtjSLKvkwjoseBxFxv20T7pgcOD3JE+i7PuXYl1Gv49m+uaGDCFiexAD0qs7NQn3NhYR
         VWXDda6S5dkjtg1xQitQEMmrP2MXOW/hyLDimkAWlEgVWiUfx4csVqX5odVvJlyiyEnA
         4IJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300010; x=1796904810;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8B/F5Qnauy2jAhDk5T6q2c4nVqmsIz+w3+UstszNx5U=;
        b=NYaQvlYsqDr0JoRP22853ptYZHmGpy/9RbgTmb/M1oPBkASWgomgoVV5YgWNGn8Dnu
         sfZqBFkod+w6r6oTntbro4eeejR7IqTZUSdbuZtId2tKdcXulqoRgEIkNtnC/2J0KKlZ
         qpH+wiZhpQYynJEIRiKGQbG8fzWQNFHWYJAKmPATsucfvhwqAsPRk/df9QMMcNNvaFED
         V3GpS2+6iOqGQuELa8On02L1CuXnfRiRl/2mrLEU5FXU9iw8I2Kez+OBsjDHo17i51lE
         gqkzab5twAhT4clN9D4W3NISsMTnTy3ppsy2mTuBMcerrFTTP6IrhfgvBRfhUOz8zRZC
         qXQQ==
X-Gm-Message-State: APuU4Z9zJ+s60+sFm5qGwV2x8GpeUsg3M3VzkGgLf6OpXeFA4HaAApZF
	s4q1r7ViKIUnClYlsyXwkBvyvs0QGcyiObuiaJsUg+DhSUOKcDfAser24qC4dk6vl5kbHmUkUF7
	0QtyjPXxdkGRUKeNUd9NrBr4FUrD3MAQ=
X-Gm-Gg: AZFdTZd/HyDdQClL9ca63fGic+Q9/vpCDUGjq8gT+Q+s+dPFkiSgEb0t+eROBh/BMem
	sWWqWcTp4PkXLoEYhxVTgyS45VV4tpk2WUdlsfm/6pEH7p0A2nOmPeIpih3hOeLPtPnwoXJZIdo
	1T5AJsLoUpi0p/BnYJM1wNBmKncKO+LbUdxdyBO5Xf7eZ5DJLwdZPw6zj38jUFV2wsSqTgA2Yy3
	T+ZQvypDyfEbWQypgLzId48GQ/GXNvDOmkKqVguZQwbFcWxFXvdIx4hmCyylXfQCzPOKCsxu6eH
	x02Ui2/qeRkxU1+z9b8Ptd9ar2/HudUuxbTi44ivpNJ97pdEn5bDwGqT23VcAtYHx8WPI+jGsVg
	IQzSZr8Fy6IyUhhz0yqHKCBluNMAtVpk7sG3X
X-Received: by 2002:a05:690e:128b:b0:675:5d66:765f with SMTP id
 956f58d0204a3-67df43d0935mr19973248d50.28.1796300010438; Thu, 03 Dec 2026
 04:13:30 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:13:30 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
References: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:13:30 -0800
X-Gm-Features: Aa3M54oA1u-wdRjaIXwncTjRpqscV_F_pfGyRM07L1epo4nuSLPldmJPsiQ-My8
Message-ID: <CA+gYdc39uGJyXDomY1M0r10a4CGApsx__r-Wx33M-kfFWVA1aQ@mail.gmail.com>
Subject: [PATCH v3 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
index d5dca8b..e8d1ab2 100644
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
index 04c07eb..d6df3b8 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -869,4 +869,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index a961e38..c987f6c 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -20,6 +20,7 @@ struct acp6x_dev_data {
 	void __iomem *acp6x_base;
 	struct resource *res;
 	bool acp6x_audio_mode;
+	bool dmic;
 	struct platform_device *pdev[ACP6x_DEVS];
 };

@@ -152,6 +153,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	int val = 0x00;
 	u32 addr;
 	unsigned int irqflags, flag;
+	bool has_dmic;
 	int ret;

 	irqflags = IRQF_SHARED;
@@ -171,6 +173,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		dev_dbg(&pci->dev, "acp6x pci device not found\n");
 		return -ENODEV;
 	}
+	has_dmic = snd_acp6x_platform_has_dmic(pci);
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
@@ -195,6 +199,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -249,6 +254,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
2.56.1
