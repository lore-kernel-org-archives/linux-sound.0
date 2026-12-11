Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989619;
	b=jHs8aoYg1z4P49XE1FY7mtuHEVsrbXfw0c0kvR24PbiY1Bj5QSHU+WEP1xAn9qoy2GZg
	 oyXAnkBSzquU7p3MtO+ZkNC/UNeKGsaFmMZPYYUX2zos+v8oCjIdJKss+B5cs+UOFRW1o
	 UgEPGaRmYLRio63PzQAGBy5zvSSPMJBDMCs9R/Z8antWm1jL/BQWse9aXWxzQy+9lujeX
	 w3N5oAz4doW6jYrWcJxBRjwwCctKsgIvJwoPd19tsFpuoDI6lvgIOhASnrwEulIH0ujoz
	 XbHkM5IfFCMwNegvpmg2wrZWEv5TPLitlPC1StTLv5kRm+i6F8HvuWWouRBlKwe5NGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
	b=pJKkxP11rbS/mjzPZ76Dsza0eGrXW7TEX5Q9XKtCHT3B0uytsXqbdlnJehqU34TF/iLo
	 R9YjXf0wnuVRccYpYZ1nBGA1pKxswGW5+/cjF4ZHDJEzAbrdgMof09H8QAFTHO8kmMmBa
	 WiWTZM00TxCFe5YuKbJ3RhWtvkdW8HTDuyQDGGUcQgR/XPTtw7xs0gtXUzdMzyB4+51RO
	 KO9ytG69fQYxL+dWEUzXX86cOvooIF60OAakM1QJnaCXpbcmmVaz2BnNJU5578DJYCm2z
	 UiVJM52TdLyvDrScDdeHH3Tjf8lZu7Vu9Wjv9WhqsLS1LMH/jLU1QJuvS7e1/cm3bDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOC/sy8b";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9576D606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9576D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOC/sy8b
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1525052a1so267984a12.2
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989618; x=1797594418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=JOC/sy8bHxtkCqANSMT9myg6li6aPfq0+YgL1cu114LvelfM4HSNXH8nd1Udh0HPVo
         9+d54Gq1Hz0ury5/2wdWWsAkOhEixsj9Zwcf/drH0Y9fV3Xq7xQT7QT9/tSUHnqASPyi
         a8t2EcqXodNWZFIK5sDsppABfP/0jIw227wedsoEbZCE00Y/RKQjD2Yb5hKh3/RvII8S
         LhEJW8LKatbkrsnJmQ3U4v/ETvq3XIU/v7fAn2fNG+kPvbI50aISzapgdkFJpJZdT6Sx
         htBBlMc+Eo1oksEV5Tj/03kIfD+fEQ+YoxHKegofKQNv/j2aCabJMMSdyUUX5q/vbP8C
         QQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989618; x=1797594418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=DBMWgg9hIRmvjIlCTRXj178nC4j4fs1y1MJ2/z+r/5mm0FzujT/MVlti3f3lfykAFr
         NB9qOFtDKDv/NnTG2FhiD1CKauIxcVRqQJWcIm75B9REt9jvanORJaNx/NJbxhazRI0O
         rRcvbLGBe0XU6WBSkbrVOfCc+UTh6GaF/ZPKgwb9nCDGtOlV+vXaTFuzQ+zX+BXPMGf3
         eAvbqM8rc2GvqEP4L0TE6L6HFu0Ym6w1c43Ohuyzu4e7lvOa/xcrPh4Ol5xzQN9vrukD
         GeR+3aLvmA58zOLXtcvQAmM/DTMGK7KD1Uo3cfzl0S0HkOwqpnFBoSYoZgKRDZdZUd2k
         yaOg==
X-Forwarded-Encrypted: i=1; AL+hErFCwY9WYJetFW5R939mfxb8qtqV2WE+LwWDOH+ZD+58pZssqGg5gQTBIp9Z2FgXUG+mmIF6ak2bIMbOkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQNJVXUlW3yHQEK7rDUwn9IrnMl/xW3uU93WHibsB8ELjqEcbB
	LftNs6r1NHPq6TqenY/C/M+NBicHsQw0nSAdY1KiW+qt9LsXGxndoK+R
X-Gm-Gg: AZFdTZf0OQJYIEXXDnzxI9FnZdGU0G+M9/ht1jjgXBPh2co3WVvKA49G6A9oa4l5bBn
	r8BItCTEcEAXtyUoDuK9Q3OeMtZxTgZ+eP8Is8gDX+JfiofJitk7sGE7ju81dnxoWqG/2SQG7wc
	JExFZMDbrM9K3oMi3D1PC8gZ+6Ey1PiD/sv3CRFa9H2W3R9AucTOxMsIPlxg34n3/whKpYrB+y2
	pgmfwjibZoyKPH71sgCPTalu00D9WuAQp/LKmE0hb7msvc+Ay17ZMb9kp5bhwLp2QYZwnXiUpJ1
	EfYH2JFouTfORV9inDwhUYi6P33+3/FbydDOuva/q8bFPB+iG2IZaCBWUURKjFi/fkiVbMBtGiq
	+kD5fssMD8zfdpUhLgGXU+SE2GEV2ZxvLHL4OdMCsuWX/sUAsOSU1cVyZtdcMT/pESNhWvL9JCq
	Fe6X9LT0ufm8s45a4HriRMK+F+D4Zfropb16zJ/7RxxEHbYvpes33AgoT4H3W4O9oRF6mrR63rG
	eHvxbbtg98NHoHM7WB79bh9V+thhQh/O31DVkJoRxZ5pcLLt6sRiQJpxGVnnANxJUcuhR9fIWk3
	04UDnvUG6mLFfuQh9ObwggB0NnwjhMzcehzy8gx+8TFAtHN5xyhTWdefI0uo/NcMzyqXmYmQmw6
	fzKFFjrNKUdkm2R9csucgZHShWIu3CPemX8Kqg47MPMY0
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr21317585ad.64.1796989617923;
        Fri, 11 Dec 2026 03:46:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:57 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 4/5] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Fri, 11 Dec 2026 18:46:01 +0700
Message-ID: <20261211114602.787526-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable() and
register a devm action to runtime-suspend the device on teardown
when not already suspended.

This also fixes a clock leak with CONFIG_PM=n, where the clocks
enabled by the manual runtime resume in probe are not disabled
on remove.

Move runtime PM initialization before IRQ registration to ensure
the IRQs are released before the device is runtime-suspended
during teardown.

Drop the redundant fsl_micfil_remove() callback.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.

 sound/soc/fsl/fsl_micfil.c | 91 ++++++++++++++++++++------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 0ed6f3152754..f70b82794b4e 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1502,6 +1502,14 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 static int fsl_micfil_runtime_suspend(struct device *dev);
 static int fsl_micfil_runtime_resume(struct device *dev);
 
+static void fsl_micfil_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		fsl_micfil_runtime_suspend(dev);
+}
+
 static int fsl_micfil_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -1588,6 +1596,43 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 			return micfil->irq[i];
 	}
 
+	micfil->dma_params_rx.chan_name = "rx";
+	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
+	micfil->dma_params_rx.maxburst = MICFIL_DMA_MAXBURST_RX;
+
+	platform_set_drvdata(pdev, micfil);
+
+	ret = devm_add_action(&pdev->dev, fsl_micfil_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = fsl_micfil_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   fsl_micfil_runtime_suspend_action,
+					   &pdev->dev);
+			return ret;
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret < 0)
+		return ret;
+
+	/* Get micfil version */
+	ret = fsl_micfil_use_verid(&pdev->dev);
+	if (ret < 0)
+		dev_warn(&pdev->dev, "Error reading MICFIL version: %d\n", ret);
+
+	ret = pm_runtime_put_sync(&pdev->dev);
+	if (ret < 0 && ret != -ENOSYS)
+		return ret;
+
 	/* Digital Microphone interface interrupt */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[0],
 			       micfil_isr, IRQF_SHARED,
@@ -1616,32 +1661,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	micfil->dma_params_rx.chan_name = "rx";
-	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
-	micfil->dma_params_rx.maxburst = MICFIL_DMA_MAXBURST_RX;
-
-	platform_set_drvdata(pdev, micfil);
-
-	pm_runtime_enable(&pdev->dev);
-	if (!pm_runtime_enabled(&pdev->dev)) {
-		ret = fsl_micfil_runtime_resume(&pdev->dev);
-		if (ret)
-			goto err_pm_disable;
-	}
-
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret < 0)
-		goto err_pm_get_sync;
-
-	/* Get micfil version */
-	ret = fsl_micfil_use_verid(&pdev->dev);
-	if (ret < 0)
-		dev_warn(&pdev->dev, "Error reading MICFIL version: %d\n", ret);
-
-	ret = pm_runtime_put_sync(&pdev->dev);
-	if (ret < 0 && ret != -ENOSYS)
-		goto err_pm_get_sync;
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
@@ -1649,7 +1668,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_get_sync;
+		return ret;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1659,23 +1678,10 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_get_sync;
+		return ret;
 	}
 
-	return ret;
-
-err_pm_get_sync:
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		fsl_micfil_runtime_suspend(&pdev->dev);
-err_pm_disable:
-	pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void fsl_micfil_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
@@ -1722,7 +1728,6 @@ static const struct dev_pm_ops fsl_micfil_pm_ops = {
 
 static struct platform_driver fsl_micfil_driver = {
 	.probe = fsl_micfil_probe,
-	.remove = fsl_micfil_remove,
 	.driver = {
 		.name = "fsl-micfil-dai",
 		.pm = pm_ptr(&fsl_micfil_pm_ops),
-- 
2.43.0

