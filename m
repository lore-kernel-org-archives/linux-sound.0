Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242250;
	b=cyiR+uQsWjzaxK58ByMqeTn8Qi388l1rYJDBT3C2EDMRd3r4pZmCM4H6FQnB5B4fgBH4
	 /2URYdnmMcrJUhKFSX8NWz+AI7gddpSAs/zhO5FNh09xP4L1dIFrrEsLOAnjOcIFzKFXx
	 Jtl2Zb8ABGsdTMfKosJ1cQz8bQcFHfqo13FKAUSk9+pa3/hnZ38Ju4KwEMa78VdR0yNuO
	 HE4tK9e3GJ4a4qDzQ07IDPkqObbpTCzuP7gpIhwtNsmfv0nbKr7N68yxwbV/b/TwEb0Wd
	 b+26Ebju5VcHnNwya0HgVraKmZbWG0U5kp2NRPclrFdPYBMjiR3+oY/zQuXY68yvQzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
	b=lKh16nKXTsRgPR7sqbXjjh+xkyfjGeOxm+GWa0t1Y37fZJ81Xo1NxLWTfY/4orvk2sE8
	 +JP+KSMwfcbQjc/Cs5eaOiPmKjj2lmZpdONXQjh9WxFUuvgnvdJPMAlbv2xWT8sj/bSpl
	 cJd3l0QVwwD/bpsc5XmIIzBpwe2u5A+0h5Nb2PMu4ft2joBkhk8BZuvEyUdNKC1lZ3ueX
	 2XEEt3ix1nt1sUNLVbgE+g5kiNvxHorjxy3+me4t8ipQypGvilAvwYOCtbFu0iq6mdJ5L
	 4gm182cgujSFDg6ABTdHkAMmfsR55BBgnzElmkvU3vNo0lvUXlc0qguYELha80uHDHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fow3dmox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE139606A686
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE139606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fow3dmox
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d26094beso117150597b3.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242245; cv=none;
        d=google.com; s=arc-20260327;
        b=PMe5fnW63wUxcBv4E+O6GJxyO0ny+y9Xx8Tz45HdkR/0kYBb/oD2Pb2qIwLje1x8XP
         yfXNPNn8cGrv4f1TfgIlCMRfl+Stk2/EtGyIIH5+mmqRjX89UQkHXbM8Js4NF89vvLCr
         eme88TLQyjvKHUizljBart9nb6x/h7I9tGKZzCMeXUzoPBNda5+IIVd9S4tENWF9rhaD
         ssFSaxmUYUMmfe1fknTdeh5gEh9jbxLKTbhSL98PcEWEQ/Hik7vI1GRg/SeQyR5omYLh
         PQOhp+tGY4G700e+ZObqXxAMXXRMNjN8zqRR7i+Fdb9qUUnK0m8Lb4nVrFhp9mDtM4MF
         C1TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=P6aKBEkNkkyigkzoeG4dk208/TdfsAHus8hy/Brha5bxLvRes8/kofmPrf+pzYcfg8
         BOIMh0H9BSwA5ISMp5pU0+ExhtH7R56PnY6A+5EDLrxDv5C/vBFS6wzB08Bd9Y6mcYwC
         0ALK7yJFbhi/oft0Lbt5d9Ru1u/LIZe4m56wiPdSLlDHPqkFUpvj4AOGCYtNQSJqMsKF
         4khkK+GlRUaQRjyds+EeTTf1TbkQRWYcz9HU5NIDlp6mAw4FvbrT9dA/6+OTC2vnUQfW
         1lVSi07ynQrfpZjnKswp2oFi87IVmqH+Z8pa+5aNfxIuCjrK2izIAkhfgGax/C+ossK8
         ugpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242245; x=1796847045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=Fow3dmoxE+9nBkgzar3bD1c06DZPSou/UqLh/E16UDTp/dEtqi+MB7qbREmko4XplC
         aJK48yKgPT4h+041LTPiryWf4sFRpEYAVe8LF6r5pWY4PvcJ7i1V1h6li96/bqu1BrUi
         gUl/55/G377EHCpsHA+/bpofLTPDQMGl/imFEX8imEvVaUo7yyUCT5BP6iBgh2dScgZM
         lOEBgNN8aD3R59ySRvk/AuHfrCZhR9QGc6NE9nF9IS/MK5a73Hk1RT0tJugZSZ/P9Y2M
         H20TGfNErph6eAcyQ7fDL8+Ym6zp7bwrVgF/ulgLOpmM56iuZO5tlFQz7q6tlLmrvcGc
         z7OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242245; x=1796847045;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ho00QVuN3BJ0oFUMQ1m2gwoQ2b8T6+cptc8MahRYxJc=;
        b=eHfITKrIMRJ+s2QxUmOh1rCA4NJ/WikWLUBb6Qb3FMEJ1QDias89m06XbYJll96CuM
         7s/i82k0SpWlGasaw5EdQBlD09dpJTdVdntxu7Z2WLwK8+2qAe7PVODFW3sYQfZ3w8AJ
         yatXaEsAjivLgh9gDNhLcXNzB+bygwLWUb1/tXyxGICXWlfQfQ0Cz2O8rjGiXMxosgYB
         uq8N5lHZY+5sNtmuqxgnVU2oZPJ2AZedGSOwXWKtSJVsXmJxWy/SNrkSkTwWbz+b25A7
         yOIrPX0nUnkY9+UMw5RPliEzndIjjgfYFRit6rxRnSVytf1grB5nNBRM1ksvJHxmv001
         8rjw==
X-Gm-Message-State: APuU4Z97yohvuKJJRTMXo/h0p09VeDINKEECpeXr33iJwAfeOVhK9DPN
	exGVSgTVHgpjrxuYuXX0mdYS2MxpJwEpmmsM7A8podWUMjOKn+rrJyZDsJ95nxz49zE4kym8fr8
	vC2Jfy02uXIauzTCEB9ufyH9/tY20puM=
X-Gm-Gg: AZFdTZdIginSN3sfIK7rbo/1giA/CsaPfXUcv3OpYBT8iY3bJnSbhtvH8NSHtKxGUhv
	56b/MyzE7TovlP/GD7ZDST24Ak95ETXKBvkBZCZSlJkAsulVU91GAavlUOvs2q/yx2MLoo8L1bf
	z212J9Rf4Kwcurt7WVG+YlUGNFV4m4OYB0qWYN1ueXKhIpQoNyCRgYS0BBzFeohhcEKbXu1z6d4
	3zQGneUz5pJo/ZP+EdK+Eqtg8SKtybQ1BXCZEtkmb///Vfml+JWN5JGTUFGxBJzLwP68clnx9aK
	fa6x27FCQezJPCdjtMnkjHee2h7neanhX9h08gUAbyS9S7UQrZ9ZP+Q0TBLZP2fCr6mm1DBML71
	2IIhfACUMk0nHYrC7dNxV/T+9hugQwERH9J1O
X-Received: by 2002:a05:690c:3707:b0:8b4:e17f:f7f3 with SMTP id
 00721157ae682-8b52045732fmr211852137b3.22.1796242244815; Wed, 02 Dec 2026
 12:10:44 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:44 -0600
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
Date: Wed, 2 Dec 2026 14:10:44 -0600
X-Gm-Features: Aa3M54p9wJJs_U98jH77Ka7kj7jRxUffJT6zvWHDa7TbxzgETLjFdfwI-UJ9ZDs
Message-ID: <CA+gYdc3PhBYak45wzv28sEWQasPaCzZ1yjnE+8DObYh385TVMA@mail.gmail.com>
Subject: [PATCH 3/5] ASoC: amd: yc: ask the firmware once about the ACP DMIC path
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
