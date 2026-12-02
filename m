Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242637;
	b=PkiJ6SBdNQk5kufWZ3LtCtFA02uglRItd492UTrbHIAj5ATrbEUGimR6ZkvKtioJ1T1+
	 GtHmF+PJ2QI0dxqy0bhI35n1GYAJX63uxbN1Wpkvevnk51NqScNtuWcnmRQBEWP3fhGXL
	 ES0sy+GELcnRemnz45hz//JdCxqsnjx49qkgPBcYMGtzSPBn62j1WyTDVbzYWcFktMlOx
	 LqXBLHWx6mm7vP2Gkp4nuOh9CgDU8xTXCrusQTZbNVhaa/2ts6OvvpExSF6T60yCDLt4O
	 acc0izDB6nxu2y0/yyRDnYWdYiNywh+4zYT8rcOoGR0rIRqHuD70GkpwiloG2YnkTAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
	b=z3lmwfeXs09itwkaHqhSgwaY+wt6GJZGRh2Xf3gH9HjTd9ZKTNizlRyThQ403xV1HL+U
	 lLs8u7dAI/P/oeuafXDCHD4N0uuq2VUQHWIbqaeY4m/OKgQwzhkU/z4g+QfYhq2i0OxDL
	 9dZYX/wvQ8YlbXyvnYLmfQf2aITTnQcEL5GWHyJvzEBU1cX3k4+EKFLHsvrAhC+4JNs8p
	 HGNvfrkJnR/pzSiKxiOmOB6Vwmz6lmKkxj6EPYcZMfd6fBDvVnoqm3Y2GEcbbZ9tk8qUq
	 Q1gCUt5yl6egPladHArZvg3hdmIxEuemC3PMKhqoeTpcIQL6S/v5Fh4Mq7Y8YXWeYgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cknSn2uH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9A4606A335
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cknSn2uH
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b0d126f631so119735437b3.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242636; cv=none;
        d=google.com; s=arc-20260327;
        b=Yz5feKmCgg0HhCufr+gjL48TIB1gnRMAh4GAhZn0Y/PZvRG4zkw15PZ/g4nS4Br4Fr
         veAtkCL/sFNJUBhl63c8ytWC7RIuL5gsst9Y9xPx2z4K1yMjFxCUd1YDVXgJFHYTLC8Y
         o3jAx5y2vAIOIO7zpreFi5/fJauDNLBPxm0WP6x5//J08Uv33z3shMrt75vc0ESEFDf8
         IPWqAaSdEVAHU+M5Dr+x3AUBLjr5BDYEcHbxlR993RzLy+QK+BL+dCD0oz5dYobZdwJe
         8h6HvBArB7SqpdoTNiGekfM7oNCaQ+TiLYksJ6lsEOniwpGNAEJ98IepvSAgcJSV+XZJ
         pK3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=pY+2Ro5ryEKWQ3JqV48no38tD5+yv4vQp3YymWUOnRi/npWoiIUVZ01KhRvkzYMhzX
         BidWhIFzxMpmExt7Ks0CoiO8NSg0VW68e+JcKDl0RfOuiBUROcWSgtqgPNmvbSGWgrTS
         /hGmX6ejmt+tNG0ckiUwA5TJOg/uUjmgOlGQ2LeQE3T5H6rFj+fY4kFvnDGBZc72+lj4
         9itj+SzmJOZEGTV2HB5Ckk9jEDkU31zgSgJBGfr3pSC5dO/LFGpHKXrHuFTYz5wxufKW
         wTdw+lFnjKSUi1Wyj/7MWy6o7nZOj3A+vm4vHQAzuWuk1CVszUQREjBzEeBP3ORWOWJA
         gB3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242636; x=1796847436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=cknSn2uHEL6INsatSm6QJnDxtFtNLohZ1roR6/R5AN+0M5MF3ucPWa4jmoCsCwh0/U
         NpnuUFlh2PhhnUpm0EG/gMk2lzqxBn8TBXhCKEeZBuGbCnQXi7cp2TbDT2FkbmdyCThi
         KeDnKgK3IuAnNs+JWvAafBNDuNZidXFb/MrjdBFYXJx7N0O+uvjQPBE/aCwOVR0VURoG
         MDIpYel5uLCxG5kEN5Ij7222RzeLSCOot4g2zaJ+zv0THFYRXu30UDviUnTLLzNQraIh
         ogRCfJ3uBQop52Ys6KR6OxWUOHhLuaLFd4109rtn4qnTaEEM9YF4gaNYwVObg2GKBz6p
         tnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242636; x=1796847436;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=AOFnhpjYbS+Bb9PoQMHJgUQKYrFrdHyGzOFYmfA4MllrOLtPuyfpHhghRQTzwAmQiR
         XnQqp4sNuyCQ5HzPrkxq1d1uoqANR6MRjCqeEryviuHdfiZtmLFOfi2coctUtG59yrRv
         lARtyZy977pkExCh9WN3A3hC1ZsbUflm5RpayKVVVnCunzBQi49T0YnNXWiEkHOWEXf+
         T+abrpkR/MVrx0CMOQrfFrdtxBEp0kun5St3rsXl9PCFqGzP/lanqgbZ4mJCiZj1ZOt6
         pmR1rs+Kv0u4eJW3VQDn+G3OQpaeJz8JQJbS6A/X9jK5utv7wfbnyMeatsKRdg7CaDjp
         TTVQ==
X-Gm-Message-State: APuU4Z+ub/raK5pTFrXcjUDAaKIrfTf3FTySmbwrOnYtC/poHpJbsubL
	rxfU1N/gjmq0oSHZ/3asw9GGMfdwWwzk/C7GuPCGiuI3m7/ERWzvWmW7CVciTwCL1e1fRCFnvWX
	KPtAOFsaQlRn0pluwW6D7mgpFkVJ2dZI=
X-Gm-Gg: AZFdTZf0FmKkIJigI/N3ebJiPZexP77xL7ZDCoTKFhuFvaOTftSCVwBL/zE3j0aaWiM
	pRKact5w46aYEvAcRgAoIxsZddBBVyyagnc+InzGb7e9euAW4MZSKHP84ffoFC46vCo+dPjUqZS
	QlQvJJaW1xk8toifvRfJvuzRPSwYJ/HpRAlB0kzhN8WcU8NFfchcw4Jd8sS2Mqc3LJpmt3t+E9j
	gd2je63MGL/74t4TUhjOnj7JwJFOwoylGjGubbSwFjU3vAU3cnsTfpsnQhSomlVhUGs1QGu39Q1
	P2/apRoT8ca9FMTt7QT0GlIwCpmrSLTDS1jgkHdZ148+/YQGee8gA/Prm9+w5tXDHFIgzrqKPbP
	hceIjdBFSwtc4xloKPWetlAky48FsufNX4E/kdA==
X-Received: by 2002:a05:690c:d06:b0:8b3:416:b1ae with SMTP id
 00721157ae682-8b52042f3b4mr193332887b3.16.1796242635870; Wed, 02 Dec 2026
 12:17:15 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:17:15 -0600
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
Date: Wed, 2 Dec 2026 14:17:15 -0600
X-Gm-Features: Aa3M54qtGRj8mLvYTcctQXQVkvPtMv0y2nkGi1JO-3G2Nig7v9oLe0rXdvqFJeM
Message-ID: <CA+gYdc2ta-5RCYko5ixE96sDG6Sw6ag6JAFKEg9PrQ+CV9oPLA@mail.gmail.com>
Subject: [PATCH v2 3/5] ASoC: amd: yc: ask the firmware once about the ACP
 DMIC path
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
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
index 00b086902643..e6c899db2796 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -11,7 +11,6 @@
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <linux/io.h>
-#include <linux/pci.h>

 #include "acp6x.h"

@@ -45,11 +44,11 @@ static struct snd_soc_card acp6x_card = {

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
index 864400c7ff5a..8b9b0338f7db 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -826,4 +826,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 23ee574592cf..6398c22d938c 100644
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
@@ -196,6 +200,7 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		ret = -ENOMEM;
 		goto release_regions;
 	}
+	adata->dmic = has_dmic;
 	pci_set_master(pci);
 	pci_set_drvdata(pci, adata);
 	ret = acp6x_init(adata->acp6x_base);
@@ -252,6 +257,11 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
