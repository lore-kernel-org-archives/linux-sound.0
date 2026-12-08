Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728478;
	b=A1vvZcwjU6CbGWY2rNVmHjsbbcF+yLrV5t2XQ6OqvLIEXqBNBeYXKKiNGM3TofFBQm3j
	 ePRv8wTRC6WrFtsKPzJXRH2s7RHXMD92clk6pUv5oBLSmJ1RaVAtu3IxTEEzfhKPnB0nC
	 V6w7+EuT0SPgUoTE9XohvKKBcg8MCoR6lXOMOKYW/rmHiNEPI26qqFRLutjkfb0C49UQi
	 i7ND1pvT6DH5wlqrszKS29v0ot9usf5/zqwrP4EwFHj7hAm8IZLd1eIhB35IdvNwBqBbr
	 +zyYnUCnA2YMpowyClnCnXgdOSBDtGCuhAPo7b/5V4FdJ99gZLoQ6UIx8tkz87Om+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
	b=hZ5xbwa+RmH/49yie8jYQWNemMGjVLecwJI527ZlfrRC7ZiFKT/njiUPy3RFbImjTIyq
	 pcjozGXmYivOU8McJ6xrYFygfFayZZyZqtn9TCKWRREfsDmOh6OrqpQh4Z8BRd4TWunfR
	 XSAcAG2QdvZa/DRLndyFsSMeuML/Q1xOYMW6yLEnwyM93EdVlz02SipajMp8UPkGICLJV
	 xxSE7ocqk0d6qGmup8K01t0qQ8dRw2SyqSBU9VVZbMY4Q2le2yRo2kGe4EecDbdceUWRz
	 FkhhthlrkP7wgXfVvFZhN05IcfyaYU/QOgzeKy1ZNnZ7G8AqdRaEdo1fRdURYQLrSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISSSAI6;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C8C606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISSSAI6
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2efe591a1f6so15928355ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728477; x=1797333277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
        b=IISSSAI6OBv6s2k1fs9zCk+i13XjAftYSuY/O2OeEq0UlpgNmzTQ2jrWEeuL91gWbO
         zqGpY0ViEcPch6Qx7psQJpds+VVk1Ywfg03IL7ERruDaXKdz1GRRjpfdvnaIHvQuVPso
         bceegkkqopMC57F5BkwKCO4pN24USKcbUS6uoFED+0XiMAFqdIRfM/6InhiuVF7L/pln
         7fFy+V4nj+dUJ9Det8o821KO7SDI4XG9Q3N1No5bDG5EFzoAqCWXIq6mDSoSBrPLCFkB
         YZNTEUaslpMZx+JNg928qdR/WPyqG1hUiGdokhWj/CRp9zo5Fj5DFMpKQijkWV1obNRV
         ZxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728477; x=1797333277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
        b=Q2Cb2lNm/AZQpjTCcwB2VS5nrsFhYQIPoAn8XSQQ6bbiuU/9jnIIgbtffWIRqDM2Sd
         zapFXDYw7eZ5b+sCs9Ni0T5FD9TmIdnJpHbPnFQCDy/jpYbNczfgFuLGEI3KXsgXtxQ1
         Uk5vAjueZ8jY/l/rLxI9wUPMj0kj+IRqd7btM52u0CUY3GwrFOr2uIwUHgXl/9SSd9HB
         wq9aZlIWPauE3PqmCkBTCwjgUgL7ixHemTS92fyqggPuz1Fxc8qrJttmlaKofKqG5s0V
         nkBxF0lU/QGE9YTw6I2STr2vahcXyXNpi4oBgDXWwBBrVEjDf4Pg/UiTelPTn4y7UIGb
         /3SA==
X-Forwarded-Encrypted: i=1; AL+hErFKSloCLUgjdcBavVO3J6c2jc/fG7h5pjp5XvhPcACQxUzVBfJnVdkZlzWtDC6gaV/i2tVo08iUwOOZ4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb5IS7IJjVUCWNEjAVwwWTulQmJuA4gmeR8yoX3wfdzHfhLstB
	KJSjZ+8Jr3Nn0CNqPlxIXVAfLlazLGOeJQkX4imw0mW9RjL4wAO6LoKF
X-Gm-Gg: AZFdTZc1CtSj6YcRIfI2szAkr0dCrGVNZn+nfiBteIo5VrwbbmXbppukKFzSl9ZgmUb
	rHQTtJDAVacsgmnoc8RRY6YRF0zZ3Js1IZlv0DCrBvYRimjlUznN5SsuehECAHY/Y6+sZZvPw2y
	CMVpHChtYSESjBITQJ0I7pb0Z36UTGRBsgOI5vxDO+IafKhoFEVXCmk7aZxjThw0UXLiBJg1aXc
	IhCAJEZ9Yg8jirRmDYJT6hhf/VtIG8PCF4vUee+LgXmzxdHpA5JA0vugVg80vk60No2ls9kdfeq
	dwQwa6x1MdW8WqVSafEQkBssH2kaYXqL0SjEWMfKTvJ7aALsfyFK+pTbtC9MxeuLF87R2XW2yu3
	3q+aO6VpowQM8KIaOcpYkBg1Q92Ty2SME3WLpaaqCFOLnIhvFhZxTBYtEESRlqWvlXan9+D3d8C
	QjA86Apq3Z3vbzzpYK9czbalptTl1R+/1NZmydvfjeIKNjilP0PEkCumlrKMRwCyaikYSziZTr2
	pM7rzgdRE9H3XNZ23zCEYsjnqiswwLznmCGrphepraUk69C9dKr+C6xCBSf3COuA926IlDGEiC/
	fc/vTmUyKReAUoUCIRAo8NObHxRSUpMSBUle6sFoXrrRuxtCSpAvICVND34x5VEB7xDfSIPRTQ/
	KoJC3xYy7v6GxzpBjt85KPiZQK7BdkFpBlOxcZamz3eUGkE9DwfdpgSYpxgb0reZ/7Q==
X-Received: by 2002:a17:902:d54c:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f1ba15bcfbmr132425925ad.25.1796728477380;
        Tue, 08 Dec 2026 03:14:37 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:37 -0800 (PST)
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
Subject: [PATCH v3 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:02 +0700
Message-ID: <20261208111409.59054-4-phucduc.bui@gmail.com>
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
the device and clear mmACP_EXTERNAL_INTR_ENB. Set it again after
requesting the IRQ to ensure interrupts are enabled.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..b397559143bc 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,6 +408,15 @@ static int acp3x_audio_probe(struct platform_device *pdev)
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
 						 &acp3x_i2s_component,
 						 NULL, 0);
@@ -422,17 +431,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp3x_resume(struct device *dev)
@@ -517,7 +518,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

