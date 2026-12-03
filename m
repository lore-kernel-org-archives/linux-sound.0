Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322637;
	b=tlMcH1qMLxqbS/yrhQLf2R4PiPyubPJmpEkE4kZrv76i7R5qRQKM9cxSIiFXLX/BXckS
	 8l6ZNbDwCmL25T0Z/d4FYB0xhZbl8jfY4gvf02s7dRUiZT3U//SxIiDRQsxIJa8ftBhw4
	 PBahVSN5CAJF7JM8MR5d3Y/RSn23fSD21uRSObv6Maj+VOTJ7jrbp+rznDQ3BZBT8tf+g
	 dIVK4AZqGxY8a26zxZC8hPpYSLVHNoCvMVDOertG5KHlGANUlQtzl1mu53PrPAYEcI2uy
	 Wd/MQjm2K8O+FswM1MkmfiQEjaH2IlbP1QoL1J28oS7IoVZxx4GrX23oAP77ewBTLCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
	b=00krtnkB5F5ecfoREoieM/qByLunQNSFdNGsX4V3EIOxDDNXwQfXdfuv+2i9kcPtPMbN
	 a9ThcqzDULv++p1QXkQM8Bn3n56PRc8uPTEaYvJDTiCzGVb2PVYFx5wuYDhRCzAPGdL9L
	 zWpqoN5rkGeEQDHxYCSBvjooXv7BBIp1EfEbyDJDc4FJ/mm1goFOaC30FHItrgbTP4lj0
	 dKEQ5ceIjHUd9G+Lq96y1CmK903AmQmm2n2DZ+12s3jTg4ZOCFtNfcxIcTUjWyh4C9S3D
	 cUQnuVBZ40gVf9+/9iQEyNo8eafcWyi4utQoVqVqjUDJbiWhNmh+gdgE3G1rS5pgwTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zeP6Vi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0881E606A336
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0881E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+zeP6Vi
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-677bc4704cbso139742d50.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322636; cv=none;
        d=google.com; s=arc-20260327;
        b=RzYHLev+6v6cVkX6e8kVcq86uKRxIrwvcBJeMLVB/PHgng4UWLNeHEKM8+3ego+CZh
         n8qfFOeOy+AxmqK8FLXBNDWTRNdeaSXPYiIgF98Lftf3UXpnET+lQ8+k9gZDOFts2QfC
         wfKGweK0L9g7RHiGoGZEt4tGZVkFWzYQM8UrnCSmv08bBtZpmxoMveooRorSKCMRJ3c+
         KF25M95JIkpTO2BLuIz+7V3dNbUWH7LwAZZ17T26tVd59quiy7AG8P5p3HwpeRKMhTDE
         I6m8sVajzaZAkmjUAld3KIlXycJr7HZoDgjk73E7GUz82JzqHsu+tzEZrhfvfmN7cRkV
         lGhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=bUvSPIzyFYcOjiCPhAQWEroS63+kz6Ta93ie5X+D5k+L/t5yi8lO+KGZlCXnw7XdsH
         sBiZyCBiBmU7bkQzjR4EtOU81VzQlVQTJmM+n6TsTf4XASFTbTYl4VISTnOGbH0xNzcf
         HiApjkMC21fRsU0QAANNwGYIZZgPywamxaTqtF2RszxmhemE5Ba29uzq/xVEx0HFqDRY
         nqylxu76aywPM9LuiClG/WVQVChhInpEpMBRT6rPS1Pun64nFOO+UtvdWHiOrKC85fJr
         gXkkF2UNKuylYEtkOh/nN31Jx/6SkwjxqrDUNyyxr0HjPykKWivobgVAeVgLd3RuBCNW
         o5dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322636; x=1796927436; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        b=t+zeP6ViyR56ZQTyHig6jVQ9ezZfBG6Pwi0g+b77B++q89lmFUSTVVNRt56IfvqNj9
         2i6JqbFYn8hjgNW8IazsSKJ6AZFcFEaXnQqccDJPG6Z5EHCcRYLNNa/sh5o7dVlwLtVU
         SSJ2HZ2ArMBBFktYRBn7Lk2xBjzSZK4qa1zTD1pKEo5m2fPGrXEEfIwUHWqCXDq5AFlY
         1MUAI/zcWwNHORDonf1IwrBL1sKGKbl08Nbhjch+wbXB3GD8HHD6DvV2hRY4+WEJ25AL
         O9Uk1LYQ51meU34pSGk4r/yebdpKixZyBqJtrJ3uY+vS1/pAgPkkHwr0kNfE3Bbd5HPh
         ddnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322636; x=1796927436;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jHJwurvyoeBxMNi0NR9DaPHbD6+bovLkXX2ZM3MTyQ=;
        b=nOW4xnjDLdf7k90qlPzMBNAbhqmMUdE3tGphnXQSZ/BfjUcUGArSdLk4B6aa+OCNOI
         ZsirwYDUWJSCgZyJzf5TuhmZ9OAVbpou2KJXLZraNSvkFdh5TfMkp6ozrIqo8EXDF4zk
         tJRHyJFmrM/JUAMewfqJUrpsIdjKTEOjH3pI9sBqpqd+tmQEe7BxMESGGYer/L56mE51
         qzOX+Scnvonw/E4JTgQNSZ03TxmTHHPPlnXvc5fK3GQFaBbK+SwI88F0DbkdcMNfnVXg
         VzN+C1XR+0CZoQ0aM+YQQbufI9sT1z6RKqkXy7E1izm5RXjqAi4jXzC+qG1tjVPjnvfZ
         s9DQ==
X-Gm-Message-State: APuU4Z9qSjRDHixUpXTm+pW8HXasWvwPB/VzmU/QqclCPIynUtkLI7pw
	KT3fNkHJAm+sOmImhqDSdnNp3vsfQS2VHBJz6U2JaetqymEhIALX8CS3ldiCFux5sTrPIvp/jVq
	Tll9hqburvrxK/cVMOhCOMrCvtTRf+hA=
X-Gm-Gg: AZFdTZe57CuLICHOT7guSRfyiHozhDGKmYF0MiG0kfY1oxNafJ9V3H5aK3Q3X7XUEWl
	ckBDKi0+FAKRL9P7q6wuQpcP8gGxK+b3YxZsT0D31C4Yt1rKn/lslZ2FxFm8sciBd991SmE9Dl7
	RdTUtEjCWm4owfnLtE5HII7qrk8bRm2nqID2fdIzXdjanUCTot5GMTx2PV2jEIhFCUan2Z9uz/9
	EiJsqTebo7R+z4WPkAYy02f9t3JIbHkggRtDHN4OGTyLzSXWsXCGAQ93KZREcvylUQlf4lpr9Kn
	PnZDvybRb1JZoL+uA+gBUzc6PpfVny4ucgVRsNx3Dqclw7JI1OQw/4qw9sWdS0M+3UfrwsD/57G
	flbeDC83DfozneQWRX7CTd2cqkllSZZmi3A==
X-Received: by 2002:a05:690e:1449:b0:67d:b6db:e65e with SMTP id
 956f58d0204a3-67df43f32f5mr17333509d50.44.1796322635790; Thu, 03 Dec 2026
 10:30:35 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:35 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 12:30:35 -0600
X-Gm-Features: Aa3M54pDs-kQqNZ82KWg849hsacvkc45SjLAVU1mdQMMGkZ6WcOJqc_gjeMl_rM
Message-ID: <CA+gYdc1xNH9p=jxen09U0EcmK8G5cXnBRLJPAs6=h7pp1txMQg@mail.gmail.com>
Subject: [PATCH v4 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
index 9c551af43ad7..4fabb38b0427 100644
--- a/sound/soc/amd/yc/acp6x-quirks.c
+++ b/sound/soc/amd/yc/acp6x-quirks.c
@@ -881,4 +881,3 @@ bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)

 	return !!dmi_first_match(yc_acp_quirk_table);
 }
-EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index a961e38c25ef..c987f6c365af 100644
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
