Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364149;
	b=psOzG23yIHNsT5YRidsm2QxlNHEEGabdi/bwBCZBagpyeqBTZbFgCJ2RBXgwjnEeJbpl
	 mq9Ho/wXKutaWfDFj4zdtcbloLARqYyJpVNCeUmdI+rgudM6aueVUZA3nwty3a5rPXLVD
	 1ofppryftY3oNSlIolDYEAVzcQPfCbdqPLg352DDorEKMsTAPC30GMMlQTfI0JQp7u4BC
	 /3KmmIzlgqcn88on7XqwgJhDrhyxtkWWa0CHX5Np6Za/xr2jkz8yEQLHj5wXw9HOHLLP9
	 O5IWPZfe5Q4W9wkmyQlvFmR85hwl8nwmGNQOifHlK0nhrD5Lr3PgvsPYiMpuvV1H4CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
	b=bjwHk0cWOj6IG4Rp5iF0HT+uiNSGN7XWXGOZVPXDEPYyL/YMsdcr/vEopjAVZ1dkubq0
	 6dl7jSkPBIOpmUv1EgmJqAYJpG1FaswSvMgH5WB//dW4XbQs2ZsOwgLKwMCB5BebovUnI
	 x//7LomSoi0DQ9T6b1vZy/NpgWupnYXOXoXAJJfC9TqNPFOXVMkP6TijQ92LNj41xhBbL
	 MyVFJNFBVkZrsJDgVxGeNNezQL2KhhU7qvRRjo5FCa1k3FMqvneSf8yjXMffRf7T+kjnc
	 FBVOxtEhJMFH/EwvhHIi1Wmce5QyHV59f0M0o9XRC6KGQZOqzdrSjlAYslh94WtQRZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em1FKWG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A8D606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em1FKWG6
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-679a2b5fe87so299789d50.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364148; cv=none;
        d=google.com; s=arc-20260327;
        b=Yv0ne6GpV4t8d7ampKVD+idXCdesa/8Ffru7h/+Sre5sXWRr8lMzjIwb2TJnFAOuKf
         qkKJEg7fnDe6jgQGJS70mQIDsK05YYrJGdtXyXE+uq09nPuec4JHoj58vCauHXUq7xTs
         9T/zMcmFUdgsFuj9zZfJ/brQXxeS3rCtAZb9B/V64BFUQPBg4feDHeEVGBWo8hJoyNWh
         PVMaoNhdXxkbHSOY1xHdTE8hLC6cFK2nUOzldsKJ25FoNIrUvGWCQ46gZNcFNlrcbFMg
         CXq3obI8hWQb03NYbQXYizJA8U1TRGW9Lr60T0dEJji3ZtxOjI3TvEKUf/sRPp4ydBGx
         u1YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=M8SjQdqb2dfhyebRoRGUe6+RxgVw3tbO2HXBCQIHfAZaNyH2cHr4UADRJS2Y/7EE5D
         yZ3cdasfObF51rhDP3mDtXaVlslXW/23yCsczrofM8hTaDEcLBIPGVEgf1F3+syt0KO2
         fde8Svr8Kr74vKJKYQWdzLzDzEqLWR3xn5zFyc08xpzQPqhzEQ9F0HazOxNDrH06RVjA
         mMjJdlDjYvpC/BCyi9ZZyd9DIL13kjmpNMIdkDvGX3UUsiDj9rNp00besZTqkPv6uXra
         U4CAoz9hhznzEBAVm5edV1s9Xn8pyBGxwpY4Mo6UJPTnso8YDxfEezV4KjT5DeSBE9TK
         E01A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364148; x=1796968948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        b=em1FKWG6NDjR3HSa2mTcP1PjnTFkAKRWgmPAoWPaD8n+cNxI9pyAAccyGekrPsnand
         CzT+oCew/3rTFHYsikxE6V2uTlNvTYZXFPHE4VfToJ8go9yw1Z1u7jzisrS2zsFZkA50
         /IluR7VK0zQiiHHjNMgkWe3PJAyk9NpEcFkZ+HBd6AZuY7RyHAvNkVX9kTrgmmm4rNbg
         f1q2ggrZScnGcb1tTNVDMmkQLuUWnMcH62z/I/m3lBFYYsMhcB/pBqRzWa8z6eLz6rDU
         nFjOt5Hukb4KLsAxq8YmMuWSUl1FoYRAr//cENaQ271RI3r7nHdEYfhltkWkI0QrJVQF
         XQsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364148; x=1796968948;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GTPpiFuNMdaJOdHeGMxsrxSN9keVIkRKvymjSyia5o=;
        b=rUvnG26BG/ykC2rShbOY0PynvIypHZXjLWzaVuN2ORpsVMbgVvXJZDdj0r85aVoKhy
         ruBNTLArcCwSg0c9Ga4Qqv4UXp8euOoOco9RFZp3Dth8JyeZ+5Synr3Y8fv8Z+M2i83o
         +jPRbft4Ac7PT+N8jutZmeGMqvprUVKB3K2I7/BG7udyF+hDnSjXpN0HFhxnWvXCxa1u
         +83ZMuDU7d7dQnIsGGMSGc9cspZnFDxFUvowV6pzRVxg5fw8eOeg/DIolx9Gyai2UiId
         8UAk7i6DeFV26VWVCGcj0UV4dsCJISpsHqv59rDslJ7XPPEtamX57djNn6tBaW1RECLb
         wgHg==
X-Gm-Message-State: AB4q+uGcMKPs7fV/pgb1dlMwyqK5X++47WkpSjVjBHvL8O1s4t6tMXxE
	CuB8Jbazd65EftEXguDp5TPxRkYS0wqd8vUQ6uVfUaylmBVa/v6h6LvnGKWxQ7d6YOMU+C/b8iU
	ZoPwbPHGNpmxZMuJl7lgKgIFpqOjWm9o=
X-Gm-Gg: AZFdTZetIK1akmNcRa1f29MvJc+iEEl8F8Tfc/f5t5rhoM/oyedmomfC/YEJX5kv5Dy
	0YG1q8HrX4oCEQjS7aj0vqcOkmG5ojyl3MJ0fMTGl8zjT3dEzZHP5hmSQ20jN3Qgiea+bI5J0sY
	jN+D6144A4zdjarEViQRGH3KghaO9O/dV8trKdC9aoHF/2aT2Rx3F+/sIcnvZUGg/m3OFhMdE08
	dYFI1SUwXJZbVRnopIOtH5EQ6t7dn+PUqdoEH5UZZqxczsdJIiDYzCFPFJI0iIcAxtyAupl5ijR
	diGIh2yf/yECQmc3jM2ejSaWHSPKQhX+D92nyL5tnngdMzFrQcQENbicaUxwJpc2GsC4HZpyzBO
	BuinbVq1glbwX1lqIFH0U7fnLu4ezy9Tv+TteBN0tOtXycRuK+4TuK94=
X-Received: by 2002:a05:690e:408a:b0:67d:c7c7:f904 with SMTP id
 956f58d0204a3-67f6a40ba99mr623247d50.14.1796364148034; Thu, 03 Dec 2026
 22:02:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:02:27 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:02:27 -0800
X-Gm-Features: Aa3M54oUeCLW_1n6GSszwpSlnbBO8r0Ab_l9RmWM8bC-a4d2TShKRBqlMbEYXjo
Message-ID: <CA+gYdc21GSwJVXWnvuvzEo0OEp78+x26iotF7uAA7-bQUgX1rw@mail.gmail.com>
Subject: [PATCH v5 3/5] ASoC: amd: yc: ask the firmware once about the ACP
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
2.56.1
