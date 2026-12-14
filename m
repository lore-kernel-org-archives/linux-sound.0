Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247628;
	b=e6cf3MduTBVa7S/BWVj/L+QUVFg3nRR3FArWvBeTJv5mrLG2NROoOizsLG3DhlT1sMKs
	 QCQRYJbLNuNkPKsNaug9iNQgD+IHa15Yb/Bq6xAHqOCU9s4SerPtFQGsv5Kbr/hHDakA+
	 pEedTImRQR7spT3h0zR0TBa1gTXWKc42RzXPCUAlIf5r0kykvPLnOXzyqJKK7v79NfoeX
	 /a3+qan97IV+jYLP720Jz2bXXxn8Ny2V3JQniJmCSDbISvsxxQlykMl+rmkj1dE2CrHVI
	 4osilTRZTJ/92xfjMNo+Pnhzzkoz62bJ4deSyYDKj1zhHQRxEO5CRsiZlbLykMdpDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=;
	b=yuVo8Z7CrRO/ZrX4W/cRr3qiGCZnsIlw+gvjiM/UJ3YJWu2XALVmo1gZOUXh4K5kUDdg
	 1+9yvZ0sGKqN5G2c5hjU+uTtxpb0pnOVR7f4VuFnLYnyjcJiagQJNGW/rRU6iSNpbRhL2
	 11Ph0kcm9fT+AZXzTXyyyaSzYJbMgnlG1SlHZxXZR+oyuZmoedgAL7F88Swl634fvMx6s
	 8BOw03PfAJq3scgY1Q5Or+X/2nZax96MBHrpjvObXa8oOn7hsZger/dbWhbaauRtLneA3
	 RRMo1mVhxC87CMKIu2ba0UXbbABlx9v/MNW5c4HpbhhJSqHM3WbIQzg6Yyo6KWjYdbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP0ZxjAj;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5C4606A69A
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5C4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP0ZxjAj
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2157117b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247628; x=1797852428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=;
        b=EP0ZxjAjRK1iqlZo1LhUrGKL2kD9UPEPAjqKm6WUuwsZ5/j5ZBoqROX/hxob3/Z47H
         nRa2KobMDDsdlks0HutNjAiAC2vFXIu5HLr3+k23T49I2rGDf+nbW9M+HpnCMyNQK1jZ
         TNlsn8Ci9H2Z+pZsQPlk/REP+cWmcSj8RWqVzAPz4gov6ksLE7hHsK/xIpq05XdHnxgn
         cJM2KmC8UXsakyt5uFqxEvlIbn7f/r82EVXPJm/WWPj0l4wTSNHTD+v8s5Z79DlZBhWP
         RRkdfF8s9jOmW0Bl6EbTIne8vAkKFSg+iRGXnpyFfeqzbw+X9OeHB1tgVacelwi3DpVO
         LYcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247628; x=1797852428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBYtONWE/9dHJ6O3yDOkosO8SZypTS+Zh4fT63zL7Ic=;
        b=E38c/5e9K6IKR0+RBrXEyAhbPkOyLa27OUwrZbISISfCay08CytmPy4zUILqwk4WZ9
         527MwEhF+iDjkwdNn8bxrCp+Vr56rN2fpQ1vtt/su9uj9dIUvDmK3zzYdLRZ3uuPPwu8
         EES5n7/GucRA0d+uoPX4D6I81HJx1/Clx4J4bJ2BoRvo6SXN03tGguDJQVhs4LJy2Ng7
         Vz7UIk5Sw+/YJKaUknedQShCOoKK/2Mivn9+nTyhK4rMx1av6iGqocsoxuPGR4d6fmx/
         6WP08c4GFBYH4HzooDR18ID61QD2+vu20+2Qx28KiS4cxOD+MT8wkKht1doaj2qPioUF
         sudw==
X-Forwarded-Encrypted: i=1; AL+hErHKWbmW4cQq7ScBpP+8SBq/JA/wqBctI6bBD/7HMSvvGvS93iX5xAWswZnvZui/C5ug95Jg3dveAfXhhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp9eynyJo+gHmG5aPKvuwAUt4LWaVv6UYEbx4RpdondSUvLoVG
	iSOxLt2CgpFtPdzDvRkNulfdpZQJuSbZ6i/TLD4fRR/lE2voDv4EZ7ph
X-Gm-Gg: AZFdTZcit0+LiSJFYBIGIUbsHO2OSF6Py8PhAtuCnJkOdeRXhS7+qNWV5cgQS8xDYGk
	/GU12VPBuwDM9Mpx24JIY8ySHLGej5TKmP3H217bayScUGyEEVyoTNSlDJRuy9izDkpnbL7rjNK
	jF4cApg+gejOtQJxVM9qA/C0dceiKVvesGl6F0VxTb3e+nOb3vtmVrYOuQtq7EDJgSIrIdAIvV0
	r1IKHYvXGlIxdxk/fpp3kZCn2ZmQRK5as290q+hWzOjihU/Gv8SQwlS4IdKTf/Gxz57REC1Hrzh
	OuFDnr+Kz6iZ9hfQN3Rd1vR7st1I84iXCnQNhjVoziWpiqFeoWXeJtQveViaH1E9GxReAFCLsZJ
	rEpCL6nB9NqhluJn2Hv5YIzftZcS/3yVw/v+SDLao2l6KpJloaAvuj+tSRZFeJ8liFthPavkhHg
	MDBh0UFTfTpK/ATQ4CtIDt0eP/glIy3jh/joT3qmMJJwS9YvVAQWVRD/vgtJAI9GlGA/9nJSoqm
	4LYRnwa3nL325RtYqzoNt3y6N/TinI+8jkAh7+tuYitAAyF4uuCjsCBpbzVBnyiq0TWACQhIv/R
	FJ6MjHhqEEM6UVIphbIyv9lkDPIP8k8wt2g7TI42+/xlB6CPShVLkMSteQCRxalN3KCDnMNG/Aa
	KjzBU9RzaYTNnocfI1Q5Hn6WW+K2MC4R2Xa+N18+v0+op
X-Received: by 2002:a05:6a00:ac05:b0:8b1:e8dc:c88e with SMTP id d2e1a72fcca58-8e9e7ca6707mr4647289b3a.4.1797247627528;
        Mon, 14 Dec 2026 03:27:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:07 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Mon, 14 Dec 2026 18:26:39 +0700
Message-ID: <20261214112640.532744-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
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

Enable runtime PM earlier in rockchip_sai_probe() and handle suspend
via a devm action to avoid manual clock and runtime PM accounting on
probe error paths and unbind.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 108 +++++++++++++-----------------
 1 file changed, 46 insertions(+), 62 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index d3f7ecb4ed92..afe779036765 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1408,6 +1408,14 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
+static void rockchip_sai_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		rockchip_sai_runtime_suspend(dev);
+}
+
 static int rockchip_sai_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1453,14 +1461,6 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 	irq = platform_get_irq_optional(pdev, 0);
 	if (irq == -EPROBE_DEFER)
 		return irq;
-	if (irq > 0) {
-		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
-				       IRQF_SHARED, node->name, sai);
-		if (ret)
-			return ret;
-	} else {
-		dev_dbg(&pdev->dev, "Asked for an IRQ but got %d\n", irq);
-	}
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
 	if (IS_ERR(sai->mclk))
@@ -1472,75 +1472,60 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sai->hclk),
 				     "Failed to get hclk\n");
 
-	/*
-	 * hclk is only needed until runtime PM takes over below, so it is
-	 * enabled by hand and not with devm_clk_get_enabled().
-	 */
-	ret = clk_prepare_enable(sai->hclk);
+	ret = devm_add_action(&pdev->dev, rockchip_sai_runtime_suspend_action,
+			      &pdev->dev);
 	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to enable hclk\n");
+		return ret;
+
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = rockchip_sai_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_sai_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_read(sai->regmap, SAI_VERSION, &sai->version);
 
 	ret = rockchip_sai_init_dai(sai, res, &dai);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
 	}
 
 	ret = rockchip_sai_parse_paths(sai, node);
-	if (ret)
-		goto err_disable_hclk;
-
-	/*
-	 * From here on, all register accesses need to be wrapped in
-	 * pm_runtime_get_sync/pm_runtime_put calls
-	 *
-	 * NB: we don't rely on _resume_and_get in case of !CONFIG_PM
-	 */
-	ret = rockchip_sai_runtime_resume(&pdev->dev);
 	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
-		goto err_disable_hclk;
+		pm_runtime_put_noidle(&pdev->dev);
+		return ret;
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_get_noresume(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	if (irq > 0) {
+		ret = devm_request_irq(&pdev->dev, irq, rockchip_sai_isr,
+				       IRQF_SHARED, node->name, sai);
+		if (ret) {
+			pm_runtime_put_noidle(&pdev->dev);
+			return ret;
+		}
+	}
+
+	pm_runtime_put_sync(&pdev->dev);
 
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_runtime_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_sai_component,
-					      dai, 1);
-	if (ret)
-		goto err_runtime_suspend;
-
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_put(&pdev->dev);
-
-	clk_disable_unprepare(sai->hclk);
-
-	return 0;
-
-err_runtime_suspend:
-	if (IS_ENABLED(CONFIG_PM))
-		pm_runtime_put_sync(&pdev->dev);
-	else
-		rockchip_sai_runtime_suspend(&pdev->dev);
-err_disable_hclk:
-	clk_disable_unprepare(sai->hclk);
-
-	return ret;
-}
-
-static void rockchip_sai_remove(struct platform_device *pdev)
-{
-#ifndef CONFIG_PM
-	rockchip_sai_runtime_suspend(&pdev->dev);
-#endif
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_sai_component,
+					       dai, 1);
 }
 
 static const struct dev_pm_ops rockchip_sai_pm_ops = {
@@ -1556,7 +1541,6 @@ MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
 static struct platform_driver rockchip_sai_driver = {
 	.probe = rockchip_sai_probe,
-	.remove = rockchip_sai_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_sai_match,
-- 
2.43.0

