Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422422;
	b=O1d3whZj85jbyKoAmAjw45i2TAmYtcx3E4aH+7EzpsBG5Pi+THWt+jDBJehxwRONXYcY
	 6/uH/qfRDStE2cQl9JZpE5hHmqWEJC/BKTE9gB0hqRK6q5nFdn/IGUYJ0/PNY3zYp/1Dd
	 O7Z44cisTLQDcJ/xYD9WrSrJRimGa8scie45qho+teoJRI4zAxC2lgYIZVd4KWdsbMig1
	 Pw+A8DYe/9RUHVvWd/Dw/NLtIjnrS9nVMkcbtsYPcxsW5hlf/OQeqHf65bsG6LJu5Ao2w
	 1AdkKkQan76V7EB5Q34IsOzDqqIcFr3LLZdVlq60X0gPTIDBL1xkWtIUiKRxvwQt8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
	b=YXTl1MHtkAIHMsi6dtADLTCcr6am5jXztfttJDBOqipfvp0g0YoUmdo8hFxJCZJKrDa2
	 5qMncP4GI8nt4lEWoMNDe5UzZ8df/7sWDIKYqcIFWZOrMC1DsJtSpqmO+LPkfBDaiIkPH
	 xHlSFuV5rFGBz/ugLD7+5Ml5C9uG4YptIuUCO3MjWQUSNEMAMpLhx5gkz9k5y9T/hNJCr
	 u7caPPGNHu+pky20Bb4bObeL/fPVTaplLA3g/rECFG1LtFiqqnU4uGSViU+3YKpZDhvrM
	 r3t8lMJ0xW+2UHJC5CxNhQLf/Gr75Z7Pehd8j5uTkrGhJIpdtySIA8fCnkWYE4a/Qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=waReL0qo;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4699606A324
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4699606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=waReL0qo
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so906347a91.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422421; x=1798027221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=waReL0qoX1Fxd9MjIu7Xgpmf0OdrQqh7TR94RnyGZxDVFZSDXCy/Xoi8Eq0rJSmg/R
         g1xRE9AmGL9ystec98owpfkwQGlzlbP8Dr2AIDRGYLfZwbNpzi7pyAdtLNbpRehe3lzL
         vxpw3/TCRxtdew2A5LUV2i5DKiXvaBguRbIqLqnYT7aPr3GrqQ1kmNx+Hd/UT5d+cEg2
         c+tgik5Of93f1gW+iY4e/xXAHJ2Q6tEUleAO1EDSuZ0QAShHYCFOEHUXpleMzQgeljPm
         Dvl9WAuhYiyksuGR4Dtn7SMBma3gA6gjLO+dSIwdkWtNSD2a/I/IsQ7CwvRqKzymrqwv
         Z0Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422421; x=1798027221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vEr7Pc5ePZvMT4I8qTkTiysZmyJDhjB0dJFHYAsjUA=;
        b=bkOce+KY5yxJf3ujHc9QMZmwF08fMpgD8rhVG1yKvuF39C2Cqv3/za+kIjCWzT9pKH
         yAR1O9zIcernd7PCYyS6Cp7K01JYXiJTXFUfkjIiOEGHEjCAxFI1nt66jINBOwJ0hjFl
         GMuATtgOoRmUf2NriNCpkPZjdc7p0dVraGBfpEX6ChdGnT8dgs2PQE6+orZquSV94V3Z
         9mjzeTbTB+BGl9BNKNLhsiTWmo5l5PQSa0bFZw4PDAWyJdG7/eGPXgfS7f259Er8psS9
         eqM87nEkIUxGIJUqyZRzmaiI3haCU4DrSVq4z2I5MdttpjrIv0z1UhyUHi+gzyybf4Gt
         epdA==
X-Forwarded-Encrypted: i=1; AL+hErEFuGpuOiWVglcsNSeLRsR2lnP2gPz3rst0CJQeQUQ4tGXVdDZ/RwS0zG2q8WJlTvaNUQbJpDPEa7fvhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPn60NKwks7t9XwWmoieBv7WkVO56rxN0R8gdZCzlbSBMKTxpZ
	NLzppy7YpEM4e7QdGK0ZUzzD/LLE8RI8XG7e2KgYXbGcH/4ngzYDeDJd
X-Gm-Gg: AZFdTZcgQZUPFnJkQsIB0Ktj/MTlakN3ug6qbw3xhpCtLV++auJQdVLVTAb/UiWyCXU
	1uvc8dUYTnde14jxxQf6nkqqEcinBkj9ccapR0frID8cpYTs7a+PoilxSmVa0RUYYQt+HQw2wgu
	/+9d7VzXf24JzgmD3xJBU6++mCbaZJF9ne47pLywa1qNlftcC+GW6eAYtovGQ/8LPX7DehT0NA/
	DEj5d+1pQc2yOWywn0ch/Awr2U6kCmVxAo4Zkhn6Q06bhhKHdn1aBSHOu5Zk4wHNzacqgge88aJ
	al9xnzfNoPa6jSxtX+lX3vrmRkoArjwaWY8qt09Y8ScQxo2VIo/xZG/UFKPY3vTU0rijkMniYsU
	by6Bs1mjA/3UJ2VygfokPBg56Z6sUdY7QgorMoFNfrbp3nyBfXsgQUJmdm8NGN5KaN9ZwU7z/GA
	iJv5gpuJtUZOIL/GWtyzjsJZLEcFvmhxVxxs+KqxmNUu4xNXPAwrkG8uWiDF47GpOKGMpAXmQa/
	Q//d3ZlGcFvFPT5EJzG/h5BYpZ9r4t4AbXUo1BsWZRZUshVtSc2kNyBWd5CRiRIZmhe4EJyNxh5
	dRpe+jKzgzLn8Sy1POlvsya4YmYR5+dIcK9+8YIekhISMg023L8O7vlH4jJRaSV05paQR4ui9ks
	+oKW9kq1oWZbNL6qHIF67EkrnzKhnjfcRYHwmPMASYpdfsGgGT135RJag4tMd+Nj6ab1h/qwNC4
	ZD1RgPlKmCYz93v3N3Ok71J7e8yA0=
X-Received: by 2002:a17:90b:1b10:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b946066c80mr1825975a91.58.1797422421015;
        Wed, 16 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:20 -0800 (PST)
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
Subject: [PATCH v3 1/2] ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
Date: Wed, 16 Dec 2026 18:59:49 +0700
Message-Id: <20261216115950.999-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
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
 - Restore the pm_runtime_use_autosuspend() call.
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

