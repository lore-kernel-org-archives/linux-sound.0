Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823732;
	b=PosU/RSADFj5eankRE/h2n1cdD8anv4PEQrpZbiEvzwHxVm1JFVJllbKORJ1Ki4XNreT
	 50mAqn8p0Fw5/M5XYaRhRlBxJlMIk5FMsJY8WnmmIoVwfFnIeuCmEqjmYyRignhJOuA31
	 CHoinX8i+WW/KhU08qyWZxXvWX8GtFMCGXpZZ1FqXs3k+n95r2jSBI26iZMD/iantRlO+
	 vwcUs9yru2Lh4xzDoTLxycFlUEa+Un/HLytPZY2TucjhDrIGI2DFvBmMn1ytQDW5neS8k
	 BAvqJELFyPZHsZQpfSt6HDVrCTRoqyqDf0AVstVOTbm7yc6bv1FnW6s85Ndo6W0ZTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
	b=OOy+wDXPYAZny9sduIacOsTH3c42P5I68i7dt/nndaOTTyotntB/SE75NjRDr8Uj0z4Z
	 UOb3mlbw8NDOXCzwQNeuApTJkWPL2DP9US+e3+H3sXZv3UBQQ80+uCynzj6PTpQhktXyJ
	 0JYVXRPjqi+odyBfT8UPtOJz0c645Lkxm7+fB1uMW6LwSrrrUb8MgI1Bh1AIdUT8/9B+M
	 JZHvgxRq1ZnKc9ePASqVOvJSlaeAdACOXD+3QWMNBNp1zCXuNXESRDMcwiDAGTXMACr7c
	 4y+D6/mN1RhkllOZNC6PPlwa88JRg8i2Wbf9YYuWOyVmH0ui+nE//WLknrVFkZ3nJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWa8E56w;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C9B606A6BA
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C9B606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWa8E56w
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so807537c88.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823731; x=1797428531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
        b=KWa8E56wrttzrj7inIBvIHczXs7cNNJ+dHayYcstCxohBCbUbKgieXI9Q4Kv/ir4kP
         y4ctdXB59IrWy/2Pep/JFcXgNSHdxJfqlDHkG57+iUghH+7QwZKBBts4MzilrQ9LI8uZ
         iQaESbZmxZTFXSZHkV41tkQGA95t84LXVby/+wo2G3SpGVuUgFwHzw1oZtPM89qR7kID
         KIgd8u4EAHOeCBcpQ5MzEd9xjCfa1umEDNAc2bgXmrvgxoVdH3NGeEcs4l6GIEHB3mWW
         W7kY9Yx2+uamh+kaGGNk15jcqpkvkFsNngqTA0REDLvIKSG7ZHIU68SBAQZfvElq++J1
         nENA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823731; x=1797428531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
        b=I4zsfIdDLz39vrR6cERTcMwj9Q1y1nAQCKR+duWsQULICLKsyryB8qNy++Y83q300/
         mn5MjLoImY1ehEgYHthqkQOhr2GhmOcTDhrKkuPCiAwnVS9JZvlSSFpmw5Rl5qrH+aNF
         z6eQBwN9VhghSVAQU3UxpnAqTmwu4TZH3FC96onNYvyoaWgTG9bBkipgwFP7MmnAVR6M
         ZPWVQ1XMpdwz+A4gyNT6J4kbZ9hczeRgk+5cgs+N5a6mKk5+TbHMgR10OJXH0RHR9fyk
         05DwFlkFm/9WvhcDv4EuZzcrxjTy4DnlPlpCdvIMU+5IxBhObodWWEM/XGs5LY5umnaw
         RNGQ==
X-Forwarded-Encrypted: i=1; AL+hErHAStn2s1g6VsOBMbi0umgSuGseUSaUkstpAHPP756Gw+mS3Z/TBgPgpKl3PG/czl9VHLG1nJuUcZX2LA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4wI429cdSZ/OJ8XBiiQQ6/XU7CkpMvarJQHkCx1B+YjBNBaQG
	JCwh5eGZ/iQccm20z3ohnEj+MF+k3/cdVo6bXZHISLoxn/kRa+u/YtLZ
X-Gm-Gg: AZFdTZeqdgB7QLeMTioxNzNB7Brsrk82GqF5nBZeQVBgIYF5B2oiEE9/LrUe/Z5Zdpl
	nxbJsx/r2UtxWxfI+3ut32tiOxOiF6MMLs9n9sL/m9p+iWqRPv558MMGdyUXXsVWmOX5Vl0h720
	0Quq0kPO6ow3j7bS19Qd/VASxI8n8ndXQt4QqJtpNEXJEVo/VCWfbXxeeVVNFBgt4ZVRRa2sxgE
	FDb6QiwlPfn52qis+GNOuoH4DmhuUhLjsqKvuOBNGJ0KWJv4h/l5X5PuONMEqnBBiVqTY4QUNEG
	UYAoP8QlKjIXRCZJIJNAGx4dSFuzUlip3u5Kf0lTegM1TIDPwbgey4XvB/S2ENUl0bjUPOQsYIA
	A9AHYqIhXYwA/mlfv24ZR0tjXESaeJMxhbcnLInoY6VZIi62WYN+6dxiKz0L/IJSp/zArPahd/u
	LkmIg16O1kUz2RJrj+T9OrtO8CrU1ucklom+l/43WiTkArsnTKZvVsR6fAD3JdFKZqtg6+tgd+f
	uMLUVV2qPxJBVHScOr5ndClXViRKIEDsnPk5JounORq2YcTXRyX+0iXt2rNk3QdLSQngm0XGYW+
	4nxERiHA7gZM9KmUKktMQKg7JkYSQHDoCSyVC5oeERkbKnOCpppq9zZ1frcAG8TkrmKjaZOlr6O
	a8N4Yl7X46T5DdmBryLZ/ZVHyecMShc3iQFtY1tyP3Fp8lRDL9TINeW/ct8RJswUmZ2Nv1eqZsM
	pf
X-Received: by 2002:a05:701b:2052:10b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b5fe88d25dmr2350100c88.15.1796823730754;
        Wed, 09 Dec 2026 05:42:10 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.42.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:42:10 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:43 +0700
Message-Id: <20261209134143.1296-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134143.1296-1-phucduc.bui@gmail.com>
References: <20261209134143.1296-1-phucduc.bui@gmail.com>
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

Use devm_clk_get_enabled() to enable the clocks during probe
and automatically disable them when the device is removed.

Since ahbclk is only used during probe, keep it as a local
variable instead of storing it in the private data. This also
allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1: 
 - Remove unused fields from the private data structure and 
   use local variables where appropriate.

 sound/soc/codecs/msm8916-wcd-digital.c | 76 +++++---------------------
 1 file changed, 15 insertions(+), 61 deletions(-)

diff --git a/sound/soc/codecs/msm8916-wcd-digital.c b/sound/soc/codecs/msm8916-wcd-digital.c
index cffb7315ac2c..eba5b672770d 100644
--- a/sound/soc/codecs/msm8916-wcd-digital.c
+++ b/sound/soc/codecs/msm8916-wcd-digital.c
@@ -225,7 +225,7 @@ struct wcd_iir_filter_ctl {
 };
 
 struct msm8916_wcd_digital_priv {
-	struct clk *ahbclk, *mclk;
+	struct clk *mclk;
 };
 
 static const unsigned long rx_gain_reg[] = {
@@ -819,26 +819,6 @@ static const struct snd_soc_dapm_widget msm8916_wcd_digital_dapm_widgets[] = {
 
 };
 
-static int msm8916_wcd_digital_get_clks(struct platform_device *pdev,
-					struct msm8916_wcd_digital_priv	*priv)
-{
-	struct device *dev = &pdev->dev;
-
-	priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
-	if (IS_ERR(priv->ahbclk)) {
-		dev_err(dev, "failed to get ahbix clk\n");
-		return PTR_ERR(priv->ahbclk);
-	}
-
-	priv->mclk = devm_clk_get(dev, "mclk");
-	if (IS_ERR(priv->mclk)) {
-		dev_err(dev, "failed to get mclk\n");
-		return PTR_ERR(priv->mclk);
-	}
-
-	return 0;
-}
-
 static int msm8916_wcd_digital_component_probe(struct snd_soc_component *component)
 {
 	struct msm8916_wcd_digital_priv *priv = dev_get_drvdata(component->dev);
@@ -1169,7 +1149,7 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	void __iomem *base;
 	struct regmap *digital_map;
-	int ret;
+	struct clk *ahbclk;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -1179,51 +1159,26 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	digital_map =
-	    devm_regmap_init_mmio(&pdev->dev, base,
-				  &msm8916_codec_regmap_config);
+	digital_map = devm_regmap_init_mmio(&pdev->dev, base,
+					    &msm8916_codec_regmap_config);
 	if (IS_ERR(digital_map))
 		return PTR_ERR(digital_map);
 
-	ret = msm8916_wcd_digital_get_clks(pdev, priv);
-	if (ret < 0)
-		return ret;
+	ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
+	if (IS_ERR(ahbclk))
+		return dev_err_probe(dev, PTR_ERR(ahbclk),
+				     "failed to get/enable ahbix clk\n");
 
-	ret = clk_prepare_enable(priv->ahbclk);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable ahbclk %d\n", ret);
-		return ret;
-	}
-
-	ret = clk_prepare_enable(priv->mclk);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable mclk %d\n", ret);
-		goto err_clk;
-	}
+	priv->mclk = devm_clk_get_enabled(dev, "mclk");
+	if (IS_ERR(priv->mclk))
+		return dev_err_probe(dev, PTR_ERR(priv->mclk),
+				     "failed to get/enable mclk\n");
 
 	dev_set_drvdata(dev, priv);
 
-	ret = devm_snd_soc_register_component(dev, &msm8916_wcd_digital,
-				      msm8916_wcd_digital_dai,
-				      ARRAY_SIZE(msm8916_wcd_digital_dai));
-	if (ret)
-		goto err_mclk;
-
-	return 0;
-
-err_mclk:
-	clk_disable_unprepare(priv->mclk);
-err_clk:
-	clk_disable_unprepare(priv->ahbclk);
-	return ret;
-}
-
-static void msm8916_wcd_digital_remove(struct platform_device *pdev)
-{
-	struct msm8916_wcd_digital_priv *priv = dev_get_drvdata(&pdev->dev);
-
-	clk_disable_unprepare(priv->mclk);
-	clk_disable_unprepare(priv->ahbclk);
+	return devm_snd_soc_register_component(dev, &msm8916_wcd_digital,
+					       msm8916_wcd_digital_dai,
+					       ARRAY_SIZE(msm8916_wcd_digital_dai));
 }
 
 static const struct of_device_id msm8916_wcd_digital_match_table[] = {
@@ -1239,7 +1194,6 @@ static struct platform_driver msm8916_wcd_digital_driver = {
 		   .of_match_table = msm8916_wcd_digital_match_table,
 	},
 	.probe = msm8916_wcd_digital_probe,
-	.remove = msm8916_wcd_digital_remove,
 };
 
 module_platform_driver(msm8916_wcd_digital_driver);
-- 
2.43.0

