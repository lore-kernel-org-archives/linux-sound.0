Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030343;
	b=kdKdnl0AgxrGt9oQ6jPbzBA6nDhg/h6l0LpAq+L//KFMybrRMnJLFHxWtsEsNzia8AHB
	 3Vdv1Py9BklocdC3kUq8lwC4AxqwBE1PhaOM+4ALdw/bci9auWq+WKD52VnXQi6aVNzpV
	 ZqRcyX98o2++EeuyMuorLFmvEA0IMpCGK77D9Y8Z9oUnMxvFu0okmL20uMqNgEJToXf6q
	 rbGMcuaqK+d3d9BgDQQXsyweu2U3aNwbonQkK7AmvZrU1ilP6i3Dnva4tPTjw539CHizw
	 Gdw2sb1/T9pzNc53TlYkHQcvwyA+iYd7Ygn/gu2SbVZsjXzzXcCBlYOVkvWr4L/QdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
	b=oHoDnFjk+yoO11YEKzNLRdwYuZF+tzVJSbqf9Ak1/wRWjmJIbddI5AkNQTzFKp72mSkn
	 Np1GTPIxeLT2AIlwv9tdmGQYVqQW5KSN0kTHt3uU5pV6o5Qh0YS37z4omic6z88znOESR
	 MuW3SjVMx8C6uNTs0Ya/M8KbmJlODFP0Hif29yjIIRhHkfmSp0Exhp17P3IfvX8XJ8Yk0
	 62O2/BvvA8hvUsF7kzeNj9/u5P3YBOkp94Oyr1WIG+uGqykAFW5eCXm7Ncx+xYpESwGWU
	 TdiVdNRrY0U5evTmz6p6oqNIfVudhgcUuBHGH4zglUM07Uz9L/mKxz4j51KUTbVwfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPz3ZyTx;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91739606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91739606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPz3ZyTx
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so1226360a91.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030342; x=1798635142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=BPz3ZyTx2wRtJ7U4cPd3ha53XK1Q33lCIwacIrViZuvWhdb4y9lqj2Q+aFTfZXBKXL
         XN+Hs37lN58+wkBqz06Gb32crxqQUURyieNgla0AsrSWUA6fmHDTeQ2dOPsvc7GBmtDg
         RHaosZYn/FjoNvWZnyAv/RUZ392LwbgmZ0GgDLhUfTLv8IKx0DcuDEZOoB14Nex1X+e2
         CPhLN36KVH3lx+9abA82VtPAPyH+wj7rVqjkCZ6RuGjylZS5TVE/61LARhA7iSbN+8y3
         5HGQXtMCE5g2u+0QFg62BUaqVL/dIg3DX11pXPYuf5kCfh3ppUl4ANPoEk4YpunCCuas
         rGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030342; x=1798635142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOg9rP6t1smsONLdO/NqLHgvUc+aUid7u4+lSLibJBw=;
        b=rizA+1p4gQUbHVWXJD/rMTJNl7zGit9a5dZzFHU3uIFqCyyue0t93U6OJ50IQsyiwH
         fFxGG7p6Q0YzqhSh41CnoaFu7JpiAoyr1e/AEWcM3urWEzyO95vh14jhhUzc9hsfnsWw
         UW11BIjencsyBX2s2u/4CczkOr87zSMs0Fq4BDOSmNNT6zwObd+R+uYGrGtUG4vn/bR4
         LJ58aSDS+dPW3eDy0j7P4B+vifbXiRSzRMmNzOD256dy++gImbMWWFjhKbroG+qB0QiC
         aUxTk0F4+IMl/mCS0FL572TlYL3I6IpE8vYXEy7Py3LHXJhiunhm8nkx0mwX/nmaK6gz
         ujgg==
X-Forwarded-Encrypted: i=1; AL+hErFdDj/jPJcKMVEQPL0idt964CeFmz+b1LBZp89G5y15Y1o80DS22IdlZS4JDrFjcRs+OJWFMy0QH0EhNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQTXaS/AveYxk9NB6OMUEvmcISBtEAKPXJ1uPKs4GWTW/WteEH
	4Tfz2Z3wSFg7reCdkEN6p1GSW/PvEYGVKYM3IvhuL3pONLf8uo6e/x/l
X-Gm-Gg: AZFdTZeuPqj5LVw4xfZCbKEBXkM40vc1codXnbJNYhL/BmsbugRL9lyJ8soJfitGQ0N
	bzQJs80cR1Ouj4Jk4/QO6PtgZazLgQ4p2x1jaI+ctZ8Ebu2br1ccyymg2ukvtNn3RkbYPNYCA+5
	26FAN5vviSmn6INIPOJJkCvrrn0O5srH3ZQnctrCiFqU1M2HS4/QOjn+nzgU84+TS6zEpZjVceB
	5Mj7fErEV741WkU/TXd9CevJobxFhgxl1NvLkcQFzeJvOe2dEcN3+lYIzT/sM3RC0bQ3fScX3Wp
	7XgpgauEn+H8PWYx2kSeMIKypDL4oXDWdOpH5+40bmAOKfPmr4vJzYchzwiFfs79JPZffmwCwcz
	jGTnleybrBUGePIusTl+I9DiVFpaVKhCdc7PaxP/Gf2hufDbzsGiRyRexYWg+A7uIWUBX+4GpiN
	Kw4QRHZjcfTuO9IYYfpMRSCEmsCDK3xScNEeR4zo7IihaLQlMiUNxEFyGTLWpmShU4A6s2q5SCq
	0fT7DU2Pf8aXIQosavoN828H8GxrVkA3R2ieGk8lkK4JCO0lr1sf94tpgLZ8xVFwonn6ehI3OSI
	Ntp4FMXXXCNyixnV2xq4CfUFdiKFlJd5eleen/xX8xTWVi63T0MY3CBsIq6mqqaXIKtY60TXqUI
	fbDePbjlmosTSKmceatwGfNBSCo8aKbRRPmmbmWua880TzvQWhyXWMKQVh5h1OGVr3wH/D+VDP+
	IhhzqyvmojaUf2LvQJ0eudnHi9kA==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr4780581a91.67.1798030341869;
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:21 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks
Date: Wed, 23 Dec 2026 19:52:01 +0700
Message-Id: <20261223125201.4888-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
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

The driver currently enables the clocks manually during probe and
then marks the device active before enabling runtime PM.

Use devm_pm_runtime_enable() and a devm action to manage runtime PM
and clock cleanup. Keep the device active while initializing the
hardware registers, then suspend it before registering the PCM and
DAI component. This also eliminates the driver's remove() callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 71 ++++++++++++---------------
 1 file changed, 32 insertions(+), 39 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 270a72da804d..201db44defe4 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -1288,6 +1288,14 @@ static int rockchip_i2s_tdm_rx_path_prepare(struct rk_i2s_tdm_dev *i2s_tdm,
 	return rockchip_i2s_tdm_path_prepare(i2s_tdm, np, 1);
 }
 
+static void i2s_tdm_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		i2s_tdm_runtime_suspend(dev);
+}
+
 static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -1396,20 +1404,27 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(&pdev->dev, i2s_tdm);
 
-	ret = clk_prepare_enable(i2s_tdm->hclk);
-	if (ret) {
-		return dev_err_probe(i2s_tdm->dev, ret,
-				     "Failed to enable clock hclk\n");
-	}
+	ret = devm_add_action(&pdev->dev, i2s_tdm_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
 
-	ret = i2s_tdm_prepare_enable_mclk(i2s_tdm);
-	if (ret) {
-		dev_err_probe(i2s_tdm->dev, ret, "Failed to enable one or more mclks\n");
-		goto err_disable_hclk;
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = i2s_tdm_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   i2s_tdm_runtime_suspend_action,
+					   &pdev->dev);
+			return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		}
 	}
 
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regmap_update_bits(i2s_tdm->regmap, I2S_DMACR, I2S_DMACR_TDL_MASK,
 			   I2S_DMACR_TDL(16));
@@ -1421,6 +1436,8 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	if (i2s_tdm->soc_data && i2s_tdm->soc_data->init)
 		i2s_tdm->soc_data->init(&pdev->dev, res->start);
 
+	pm_runtime_put_sync(&pdev->dev);
+
 	/*
 	 * Register the PCM before the DAI: adding the DAI component can bind a
 	 * waiting card right away, and the card must find the PCM component
@@ -1428,34 +1445,11 @@ static int rockchip_i2s_tdm_probe(struct platform_device *pdev)
 	 */
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
-		goto err_suspend;
+		return ret;
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &rockchip_i2s_tdm_component,
-					      i2s_tdm->dai, 1);
-	if (ret)
-		goto err_suspend;
-
-	return 0;
-
-err_suspend:
-	pm_runtime_disable(&pdev->dev);
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-	return ret;
-
-err_disable_hclk:
-	clk_disable_unprepare(i2s_tdm->hclk);
-
-	return ret;
-}
-
-static void rockchip_i2s_tdm_remove(struct platform_device *pdev)
-{
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		i2s_tdm_runtime_suspend(&pdev->dev);
-
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &rockchip_i2s_tdm_component,
+					       i2s_tdm->dai, 1);
 }
 
 static int rockchip_i2s_tdm_suspend(struct device *dev)
@@ -1488,7 +1482,6 @@ static const struct dev_pm_ops rockchip_i2s_tdm_pm_ops = {
 
 static struct platform_driver rockchip_i2s_tdm_driver = {
 	.probe = rockchip_i2s_tdm_probe,
-	.remove = rockchip_i2s_tdm_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.of_match_table = rockchip_i2s_tdm_match,
-- 
2.43.0

