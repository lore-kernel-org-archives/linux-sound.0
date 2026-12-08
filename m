Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728496;
	b=eKf+cdhlpY1z6GBUV9Tb2KlBERYhiYjtSjENQzOp13ijpuhs57D0+OPmP52wS9vA0g7e
	 4bWxzJctCSSsMKyvrpsawYy1WLFrrG9Ujzo0Iz0BEwT2zkhWuXl4snGCGZxE9VWsPkuls
	 F4rLuMqvUo8mS01PZnsOuwRxRkwzEuG5Ffgrw3I6oWmvvehIDpPOw2QyqEyINU7xCL6Ej
	 tI830iJ5QVnNeZYRDvOR653/4asyJvIQBzjxhc7ZYlx5wqS2afxQItA66A2sfS+78J1Xp
	 xDyVaCVXdQ5gNyGMlsvnp7lwYN8N9P1NT6wIP0P5qQgJxHHnrBOW6/oRx1YxSaMaprQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
	b=XFv2nw6c02iU62NI3EWVz5QzpJLGvLAXuNm3SSU5Qd3Keezd+425iR+2//Lx2H3m/KsN
	 nfLEXUgvBZ+FQqVIVZoMLdyne7Ahmpla+AQnsdurokZ75GksbynL5YY0WfAY2TNLTLjnr
	 wEZSN1LsKk5G+F11gCRNF/Y8z/1223eZUORcx1eL0WLpmZ7/lBpwjha3aFLwzWNcQJdP4
	 9ypGEUmnqbQknCqlSvPuOM3WoFsHe90mM9kKiSWaCq0CLxpT+WcdT3ZtdaovPqGS1A9VY
	 aLzR0BUzbw5B0nlxdVvH41CfB71X3NcVGhzfDFlAkv+mjSi7cr5Ho5el+ZwBUMG7cWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3XuNsRD;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BD5606A334
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BD5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3XuNsRD
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0213202fdso4508275ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728495; x=1797333295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
        b=J3XuNsRDmgD2tb5+tLL/E8XA9s6SjEsm4WD7vaZcwl51hSYmAiShVHW5EUF7sLQ5KE
         oOw2YUnddpwmx1881IHqIfXOXUTic2YWlz2HQvskcFCydkYtSUknJ7W/bxCZLbmCpOY3
         Ttx2i/nild/E5FNnNNoWH+tRylCVuWxHbmODCZefGtw8xWYr+5xetxeLJY00D3JivCI1
         FRhCg5VamkbRJMulQJdQyceKBKr1gnPi66v5XgMIh3dVuty/Y+DE6fwX7q8AJY3dvVo0
         XKksVy/bCRxoQBYioInTgt726gysrsH63Yf2UbmPNtV3qW0dq1hJH2bvQ6HFJg5aYqE+
         gbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728495; x=1797333295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzuTYZ5hKCBrH0x1Evnn4hy2BQr3oQpf09evwVeJrHo=;
        b=juv824hTEaJLfIxzEmMDcpKkYpdNzlK7cJg9Y7WrvgQXn9KUDMgMyrMpW8S66W0eLI
         JYpztkUmv3fwvlXCJVWUdvVkLu1QW2xIqYAQiFIlFQm+Q+EIaWydveqHT4sk0+JVjTUT
         62Yx5LyVz08G+EYTVm7AVZpDH8rqGdHyt7QzbJ26VkA7Y9BHpmHGgPvInSFLVZFSf6ml
         UOUF1uRx9y5fUuElJkwpzezSxVyQduC49CSyqv4PpsaYcaMwEf7cl7HobRNY3dZM4NgP
         URYGA7KISDY3k7Wgdc6EFELlShs5j1RAGKQ01bGxQouPoF+dFEfT1p8gCuE5deRQZrnN
         ZPVg==
X-Forwarded-Encrypted: i=1; AL+hErGnUXt/kDr7olml9flJh1cB8Dlqwd3M8UJvXMHBKcQsfUXFHl7hX2Ew55UZa/Tb210Sw/8SU4ig5uuO7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuA2Lfvkb4jr4wDANzBi7y6NhF4zNT5hPBcU8HxFuqixtSgtde
	Q4Xeuf6Ir6beDyobFOYeS8Lg8pv5Utv3oGeIsHmOrhyrPlzenwLsg4nQ
X-Gm-Gg: AZFdTZeGfX+PSVuAOEmG4/br5OqKFHEE3/kpnUzS53cIvcdp/eEjI9y6Hojy7NO6lyZ
	/DNu5u/v7jZ9hrtABlAU9DbPOQGptIFyudxZNHjv6KMCJw1tLuerYRKULd14nv5qBSrogvUvHoq
	3ko5pBFXqjg8Oh+XRhez7srGcixn/kiJs0dFrSPPJYisoP4KpSwPyr6H7o0Sq76XtfflZTdYWCL
	W9LapKVlNuF0H7XYdTu8RIyvw42gu2gwTebqzyCbBeu9eNMOh6xQrPb5vHYeiSPsC5sSOhZhsEV
	m1hzlnG+2psBVT2VJiNvhgaedwcGOrnLDpYAUnTguhNye9ou7xK3gj27YrtW2DVyn91jrpNKizx
	/EPdwStB5GzfpPx4uXsf0RGh/6I925i5tBxaCGD8K3TYqohjxOynbrBq/2EZvfTrLM3cyDRtdRM
	PyOYkQPU3L6mGF/vsqSCH/Wcjm2tga1RAQbmsCN/MtYtUrKHTZSxDiEZ/quAqxkmz83IlJuHA3H
	TvLFyN999qaUOUczlMhb791mgMF1ZDSjyPtRn05mpVOYbHPEVK/1De9kxZpdSQZ4gk7/UxRG3Gv
	PRNLUaL0I0Jre1+LJqLz4y2Jgi7dte2N5U4WJxH0dByRxxI4dWhwXr2NiHYo0vFJ4tyvRkjETWM
	GbqwVk5JpapsdaS89GFsoFhpECLoDKbqaVnnAWBDkLReM
X-Received: by 2002:a17:903:3d06:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f1ba12d4bamr128562305ad.21.1796728494998;
        Tue, 08 Dec 2026 03:14:54 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:54 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:06 +0700
Message-ID: <20261208111409.59054-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: bui duc phuc <phucduc.bui@gmail.com>

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear ACP_EXTERNAL_INTR_ENB. Set it again after
requesting the IRQ to ensure interrupts are enabled.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..01c1e8c8c18d 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,6 +400,15 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
@@ -413,19 +422,12 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
 	return 0;
 }
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp5x_pcm_resume(struct device *dev)
 {
 	struct i2s_dev_data *adata;
@@ -504,7 +506,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

