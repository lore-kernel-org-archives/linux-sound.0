Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466290;
	b=hpGy/4degZ1MkYTCSvqMMDblVoi1LIoAR/z96YRMR+u/bGEf/s6QOmC8kHBb3yyMTaPr
	 4R/M5Kzn5eJx5k8JUdM1taOsu44LjKICIua/ViqWXtVlRQsq1duGDdZn8Zh9Pq1A1WDxe
	 hfllLi7srua8s+JlN2oMmy5qfb4QMYZhK8p9OmLCwYnLYXd3TTjdouH5nEDPd53Ax0kmu
	 zaWE9IraEZmX6JBcCwsaqC2qyfvF8zQPhX2RkjkiAScNYiXp+wwSJloeKWQMUZEcnOllx
	 Xh5j9NNiQvLY2uBowWJYJGr01ACFsRnkXdHFfX8dDvdn4ApMbXOIuL1aqB5OsgeN20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
	b=PUn4WKfWsMqldXQYTg7iXpnw6vEVZDSmDRcMSO6W4dg2TFBupO4c6ExwjtRZQwiGEZBc
	 p7RswfLIOoR0lbC9+FhSl++k4DXAzLWZ8ti4kVKGSZrm6nM5An8S8VFDRkgKxoxz8BD8K
	 zh1MvJCBLLNzLnm8zj+huFvOvohJCdWZOBGWUi116JQWQGnTyInY/bZn/cq3v+ncZS9lT
	 ZfHQ6JzddYIwWSoDy0WPPq6HZxNpLSCT7yYouDXd7WoMFRXAwK9r5JufK30BdUmNrSX7q
	 35colAYtPLXIrS62y8GnG2nWj/PR0uGkqfCsESgyF2kuQYQFfBDB8ynuNyFx6oRDe9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7NsxTpy;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3854B606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3854B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7NsxTpy
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so762585ad.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466289; x=1798071089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=T7NsxTpyW82E1ZsaYDzO85d3CRqgX44MiLA6lpfdC8WqPpnXOoUz3t4VBo7Rexlohb
         7mi/5l2Q3zZihjxkjo9HfwP5nGQKtHkDU/gYmoLSNBsEiSiXqDsCHm8JLJ5KBbthyTXF
         ebjaDjiVgb3C0FGNzBhrmuXJWEjsyNENjelng7ljr+H2bIG1nQ6HX5zWH6VV8wr2MdQC
         jca0hZUZeS1ncRtnG6oxT6UClWKNwEdjUcS5HBXnM/vwTi8NzEQUCO7/kck3EZZtMXzB
         7vttD3asBezdQwHXyxd4s5VWAiCx4nFONgpi3j2Sghc6OiJSLGUpF9fQbO+MxZPsuAyS
         Aevg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466289; x=1798071089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=hj7gt8SxaPKO5Dv5rXTcTSWWJNVS1TfXvbpMJIL2k9JS99UTzKHAlPZhtYX7G5ZNEe
         XGQqBSs6EYRoKi4xzpiYjgZlaIWz0VEeuo0ewngZ9G8AnewzSrXg2Bcd+8aqT7uwbL8+
         d1zmek1OwHcYqUbXdpF8IbDhS+lNgn7RsaFGHYxw2vZjhTvZ25HdGPyUORxjJ2F7Btpm
         2ayHsowILIQfZpm9y2KbMwnjiHHyKsMXgg3fl3sWNmGzM0hBQvGz3OGiyoKnClo9V9vb
         W2BZZR7ScBiUZbosr/WhAfhSWCuh+MqyBR7KRPFknvjuZO0mafnMJMsA3JBNBb+WOp8Q
         iqwQ==
X-Forwarded-Encrypted: i=1; AL+hErHBBOBJx7f91VDGHu1zhJfU7hdotplCUVnxkL31s47CJKyrAb4u1U34YHoj0GAQWxsV4eBVLW7Wi7CqVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Dtskq2R9o7Fu7wcBhDK8zuj+k7yvQw/ugPT8P68NOBGEggC2
	8iSJ/h+UQg6uu3JRDLLI2f891tXKZ0gPIV2Esb/Fl+96xZOYZkqIL/sR
X-Gm-Gg: AZFdTZfaovq0rDwuSnA0nnVeknHC2yPbLOeiTfEf/vBxi2mrGCBHsBR4Njm/kgpcM3r
	fcbpbrK6Nu+5uh1CNZ/hL2tmQCixczh2zs4/XScMfFsDOE/H0ulS19D69kbtgLyj80gFR2+X/po
	FIpBfxU6Hz/ivoGc/jeEaDCB212gD37SnuofXpMA+Gue68ukDJH/CljlNgYrbLmiIHXau7QQX1q
	kFsARRf7VJjLamM7vyUnwRDvS9p0ucnQI3frg9rq26mX5otLNbk+xG26YcTPPrI6+hR1O4aSFQF
	vrhvOUFs/96TNlpKUCTLT7FtZURnxrfc+pjVYbR3rfoHdtKB3Vqc50nZBECQ1RYTbeEYjYsLEDy
	uT+zHYxkWrmlmM92GbMZlRFAXN+GqoDBCfjvx6+3OH+9LVDkcPUU+kN4dG08Vcs3yy/8xV82zhJ
	VHYv7/Jys1icdvfEkSSRgohUVe81FqeyaNAYvOkyq1qqCtRsadRT/TdCNl1uM5Fz1iZuNNteqPW
	yiRP5+q75fUdKkFmoHIUjq+DyxTUC5eP5nTPIvquF06YWFbwj4XJBnm8sG5G1ktPjun1zAckDLj
	/G+1Tcefib3UbahF30IB/LMzHFvRp/8o8hVw/AElwzolBEorEZt8m7FX1dTVSJXfsQUZ7JofSCn
	2XH7tVDVvw/5RmMn8roufNV6aIrIrnpmg77AHhUv+GATtDgAOKsQzqAb2NknTjgijoYei/eww51
	CzO8k5XnIsYaKi5UKtjKFjkGZo1yE=
X-Received: by 2002:a17:902:fc48:b0:2ed:1e82:ab81 with SMTP id d9443c01a7336-2f548ca1a01mr1063675ad.57.1797466289476;
        Wed, 16 Dec 2026 16:11:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:29 -0800 (PST)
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
Subject: [PATCH v5 4/4] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Thu, 17 Dec 2026 07:10:49 +0700
Message-Id: <20261217001049.1309-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

