Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336010;
	b=3DrbiC0EA7JOxQbYHU+K0TfNOO8agPh7LL7q5sp2NQ1Y8eLdFANttvAOq4lUrSqDM6cW
	 Qah5d0Xjwfv66IcpNYnN4Zy1nxHyeJSTWmkd9SBlDse8OALg2vmRM9qJht4/qkpIVRtKE
	 XcRMk2JgxbuUX6YBkzhCuWPBnXVx4KtEGJwYCgbEUslqPWNRz5+tKH+rETNDbKE0Ic/S9
	 5FKrAc+IswWZfOGyHxxTUvfflT+cqec4qHB3facHTEz0M6GdDp1/oBkYDBGzg2xMVQ4VW
	 gevcFx5gpxL2FVrY2blLY6KOE++wgitKySV4qlzpeed5oMo48GuppJxnKjYUBtJMu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=;
	b=HPJmupix2fDwHMZQPR0q1s99toVFptKivTKZxr9E1+vRM0GsfRM2wv967j6T9AXvHzfU
	 /bN659IfWz3OpH5Ws4ic2BdhgLuSTqfj4ecHyfFjbqewEOYWimbZB+2T7JJdvo6het+rA
	 LpdOBMuPgSkW0FwUa0529VQwesd0QIr6YSjm7znaTewz74HepPKX+pb9wUeHfhAGx0EMM
	 0Okasyn+LkeotRheX7IhDiU++3z55MyXcyzPCMmVP4WHFK3xUXVI3omIKViGAOndR3Uy9
	 zCscDLsmRMBw5/i7gUi/NeAU7RcI35AHXbZpzxUjBjSspiRzUbC48xF4n2G16R3tMbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQsXfIn9;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38352606A322
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38352606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQsXfIn9
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso321294a12.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336009; x=1797940809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=;
        b=MQsXfIn97JdC1aKUILx5LRGxf9dwGG+AZL1qotQugpZlSazYyqA9BSYdJhID5tk38F
         LzX1FKy0rTyBX1cTUwSkVwl1G+4y8HD2OPho/SrHhrlVgLTl+lou6r+ahx3rLUARr9fZ
         XQO2ZechMORUiitCrqYBzBY5VVgl7aj9h0q5fL02DqxyniIhkc1sLMf6Ez5Lt7H5yg3C
         IcxemDezDs3zD6/ztgnIltSE2Cwi7wNC7rLjhRQRzZVaWZygMGplwAEzjloD8l6n9IO7
         NMrhtfeP3Arfq4tHLPLpC0MPRcOcNj8fDTyiwJLJgPxI2QkHjWZAx7TniMx9AnDv1eSo
         XLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336009; x=1797940809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdGThTpbtSpQ5wWrHAQ4kXkSRkO3YtLkeEuZNkv6hAw=;
        b=XPdytaie5tgA3bFD5to17DnsHhpEfwdmYegwYmUc0hp2KchjYJm8mvTbmMvXahB3Cd
         vNnJs/0KUg56jDln+DdjxyFpWljKBdw6N3itivMad6vioZe0cvV6V6v1Ru+1AobYCuSj
         RreoILwrxSnBeBjxafuJ3mjtuvVn9VqqjzpZgndYeJgphYF5zKcgNPQg3xZtDMM5YxY1
         vtp/edRBSfW6vMXGxqITG/xLRfbfgDzydTnJptxIOdw3UJYfkxNc6lSLpyYHoRU+JRVI
         t7Zk75RI/wrM/xOBuL9IEyGeKJYnqPDCqqkY9agvltQ4rDt9lsNzxqRyyIocSBVvs2qO
         wp0g==
X-Forwarded-Encrypted: i=1; AL+hErG+a9EHfsLNETcmL3J0QtC/Var5ieQq2fqcSad12maNqGs9jRUxjZ0ft/cXFsL2+qIlN13zIajO0Ro5TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmI1io1sXtXmwXPo/fnZArMIAfl/J9ZJEfn1TNkC5NkMn7wxD8
	qsEveDPnV6zRNH36Bv0fqfxBqtGDgq3EMd40oheoM6lRm2qqimJxgK8L
X-Gm-Gg: AZFdTZeMwtCW01KPsU065igALD+r1JFOtgnTHywqpJLL1WqrxIBHDtSH5vA38ki6A43
	grqLUN5RU9aYpiFrazVRclngoSA1VpSSvm6TbsXosYNOBH3DCOWa17mfuVxY+/3bfUH00YLOqZs
	SuZ87mTQpuJi70xWMR7tpMwcUxocdEEFkdypgbwhr4UYnuPJJpmmWPlFL8V4+bdDFWYiDZLQ0gD
	uMA713+t0Gy1EBGdH7DJz6rw+aAdqh3wCMPDbwAtOweOKtJn1ab8Jaxj3/uwY3MaHFrNE44cMXA
	cZxjwCmIhOoAUMndm1iCkXnfXTgQpWkVbrtbjw6SHxUSxwMSRviRiJU/OYAUQcMjtbNXck23kzU
	Zjfj50x8MliAZQmDcUXrRujEEdncl/EF89vyRQ7pdEbUVOsEH+df6s2bKnQnkckH4gYEyQm9iLR
	b8+tC8QDr9cNBJyvCOoJKY5JugJWEOehRzZIxjWmaqSasb9AGbFsjJJ5D2e71LKfbcjKoUR1zsr
	gjncJW9rIEZg2KwAfMgAtTQWwAYJtjNaK18VT7M9aVPSJ3jub8cfKiZo7NLOc2RF0nS0NyurOzy
	8imXZO0wQiPfQVLwdnIFXrQvUK4IipJ6y4tDpiqsbzzGDEILC/jCT54WuprFjaAsWO0CkJvjsMB
	/Hp25nR1zWDxypykmpSPMfFj81oMEbMn0g+MeRHjvlFUCjSBAqT6BZg9ayGojQ+7BJg==
X-Received: by 2002:a17:902:d48f:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f50414ba78mr14992615ad.24.1797336009391;
        Tue, 15 Dec 2026 04:00:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:09 -0800 (PST)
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
Subject: [PATCH v2 2/3] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Tue, 15 Dec 2026 18:59:44 +0700
Message-ID: <20261215115945.207942-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 109 +++++++++++++-----------------
 1 file changed, 47 insertions(+), 62 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 5ed6eabdb070..3fcb8cfa51e8 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1416,6 +1416,14 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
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
@@ -1461,14 +1469,6 @@ static int rockchip_sai_probe(struct platform_device *pdev)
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
@@ -1480,75 +1480,61 @@ static int rockchip_sai_probe(struct platform_device *pdev)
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
+	pm_runtime_use_autosuspend(&pdev->dev);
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
@@ -1564,7 +1550,6 @@ MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
 static struct platform_driver rockchip_sai_driver = {
 	.probe = rockchip_sai_probe,
-	.remove = rockchip_sai_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_sai_match,
-- 
2.43.0

