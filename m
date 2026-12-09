Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823719;
	b=bCs0K2GK12j73utU0PHQ0HXNlgpYc9IWShTNe2gWiFODojXP+8+WGV3Md39cF74ZNLYp
	 n5C0f1vg7bpOdZgQDdXz1UJITfuPNmObonZ7UBNFH/wlGa46bQrwkoBieLtYhHty3itSL
	 bSGizBN6ZHhwOS0W+vP3pheQZQVsxH35lpcSMZsXbNBxb+4N7rw3WEzAqCtMnvNmVIKxg
	 /fiG3UkoMc62ucPV221ry80GUmcjSFKHklLmJWj0pPnbtklIV8GRDlY4G6N0Y7B4wC26M
	 kEX6YddqbaB844SIsJohSorglHkcyhTvY2AVcj7tTZO6Emv8WMVYVbY5DD0+6KozcjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
	b=CU1viW/yCMcPeqmhKRMRUux9X/peCLGZOh1kWybD20ocvxONyHCOz6naMOnV+VhIg4w0
	 Yq7bsKEEMY/OXslqjr/mLRFCb3jl76vEz4RhAnhV+0DDy88tyiBZrtGLWyf0dzlFRmnns
	 OrV9J3yIzazF+FqvrgVyYBjJS6dbGu49oGB+GuzUDkfCw7hekGDCs6HzUglzvwgoS3BDr
	 hIU4kXP/gOPoZkxhG6MGQncPlNRU5Ok7K2+iwIqE5Ir7zKxCw1XR6wpw7f9kpdQpg3dxu
	 b2ECi2i0O0zDt1PKvsk2AVCp6NoNSJxGu2UB6LA2eM2KG+FFVxWjArKaWjVqVyf5mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbxIo8yN;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEF3606A33E
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEF3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbxIo8yN
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so1696075c88.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823719; x=1797428519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
        b=GbxIo8yN1aQsJEIyFuDA1eyef2cqEtHJWbhSI6Z8CmrQiMu3L9lN9Gem0qRl3sGZUy
         6ai+2Ut8BDcOJ2kObG2pp/IpslBt3pKbN2q89W3Eu9dBMQU9wR6kY8UBi3TODFINvZQj
         Il+Zhn6anAms+GTH0kwJJz/+1xQKTsiNISA5GBzRGA3X2IuVWR5+qT5KR9WC2EwTV7VS
         g4Bf6GDK93bZGRToLvDSb6fBuiz+hE6gP4JRsQDxBH0V2FBn0sxQVUvoTOUZqaBCf3d2
         Rqr+EuTARbigQfd0jRTcH6uZDlLaZ4i+pupZe5PlzojfbID2KJaFFtZgvEjC55LndNii
         JM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823719; x=1797428519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
        b=V+goktcMfhn57npK4YtJ9amRXs3DWNE3NEfUoiPgyE/TG0Uz+yjRUwluf3KkJKrNlR
         7zMS7bQSnR0+r7rhHziV4vjKgECQNDKZbf0EmqUlqZdDf8Eao9A1WRzC/bQHxU/tfeUp
         wj9VN8KmJCtwYAJaxfLiM1Qs518bRycwl9IX9lPCrN8ltQ/Pb8z2I0soCazKOohh5oAz
         BWpOtRa0LHhYwaWaMJsuPfQ3LorPUBx9VUriQZYXGKcZmQ3f8UaFVIYEv+9GZsKbUcM5
         ul59nrI/KVGXY9tiF3HyjjH+2xCLMPy17Ry3seEeATn/z0DVjpkiuUvXItOalOlkXU7+
         1Rdw==
X-Forwarded-Encrypted: i=1; AL+hErFDyqZEi1CkJlBuxZ6wIPPrM65N+TLXGh2PbkZQ4PcpHdaMCc0H/FSxheJCFXShb+8xNMOM9S8Ir9NM+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2Dew3depw3iIx5hA6W7gRs3Ubn6ylwljBAZPVzfZWi5QVx1LU
	2n6YXM6Zzg4+9kgDMaaIoP2+dJ7NxVgRd0qTLui7q272CswT0frCSDMn
X-Gm-Gg: AZFdTZdKTRgGRlcwBdTj0WC8yZemmjwORVvC6RulWiH/9a4LN9pektRBmNQJ6EiQLSf
	00Sni4mHZrQDlayo2jd3ZJri7YrvzyK7k+DQ8HsZ0vGe4y5V7GT31b3okegJGhH6ytDaf65jeEi
	ysaCkklQArQ0li1Gus9k2Fd8N9hhvEz272I6NE2RxRxu4CgfPrK2k07G9L+y+9aZVMAofAdfHhu
	4Kt/H9063ErPOWUSwUFpurBsWOU0xA04n5u0U/8j+WZO7ELsotw+qm7NpkYfxr7SoCdrv/G+Dkq
	fsbyqOe1DtQNKyAs3t51afuhYfiAGSkeyV54eS0BWwlUJWqiw2lU/pOp7KU2YOwlRgN+y9q3KYb
	LVlJ+/EaaRrr3Q169CWE1Zf8QhgsQq5AUPNzJw2qBHLudRYoqDGS5YXCSjqNpc+/d2yiTLTPfCM
	jDhSclEZyqZwpZUjRsOZklTW3W8qsvjg629bdBA8YPiqfsrc25E7bAt3kouN2mape1BXEtXfTmE
	hRzl5CAlxHxxqLRuKXTa3R99Pg6XUMlVehsng5OMqwTuHAwDmFBw2ElKM1FC7595RMKI+4olqrT
	r0WKlwLpk8JodJHxOdRv4myNwNlpV4p9CZqdZcQdFFT9aR5JRR552JZVzMvWCvMy8ayDCGzoAjv
	RCGtpWBkvNJtkn4XTecqDHrcvt2gKS6tZR6bZ1isAvFcui9TBOvguNuCr3n44k6GUK8iTdnG5pZ
	Rb
X-Received: by 2002:a05:7022:3f07:b0:19b:39f4:88c9 with SMTP id a92af1059eb24-1b5fe8209a5mr2239980c88.10.1796823718496;
        Wed, 09 Dec 2026 05:41:58 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.41.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:58 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:42 +0700
Message-Id: <20261209134143.1296-2-phucduc.bui@gmail.com>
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

Use devm_clk_get_enabled() to enable the clock during probe
and automatically disable it when the device is removed.

Since the private data structure is no longer needed, use
local variables instead and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Remove the private data structure, as it is no longer needed,
   and use local variables instead.

 sound/soc/codecs/inno_rk3036.c | 61 ++++++++--------------------------
 1 file changed, 14 insertions(+), 47 deletions(-)

diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index 3e5383862ed1..f5dcc6804db8 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -24,13 +24,6 @@
 
 #include "inno_rk3036.h"
 
-struct rk3036_codec_priv {
-	void __iomem *base;
-	struct clk *pclk;
-	struct regmap *regmap;
-	struct device *dev;
-};
-
 static const DECLARE_TLV_DB_MINMAX(rk3036_codec_hp_tlv, -39, 0);
 
 static int rk3036_codec_antipop_info(struct snd_kcontrol *kcontrol,
@@ -412,26 +405,22 @@ static const struct regmap_config rk3036_codec_regmap_config = {
 
 static int rk3036_codec_platform_probe(struct platform_device *pdev)
 {
-	struct rk3036_codec_priv *priv;
 	struct device_node *of_node = pdev->dev.of_node;
 	void __iomem *base;
+	struct clk *pclk;
 	struct regmap *grf;
+	struct regmap *regmap;
 	int ret;
 
-	priv = devm_kzalloc_obj(&pdev->dev, *priv);
-	if (!priv)
-		return -ENOMEM;
-
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	priv->base = base;
-	priv->regmap = devm_regmap_init_mmio(&pdev->dev, priv->base,
-					     &rk3036_codec_regmap_config);
-	if (IS_ERR(priv->regmap)) {
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &rk3036_codec_regmap_config);
+	if (IS_ERR(regmap)) {
 		dev_err(&pdev->dev, "init regmap failed\n");
-		return PTR_ERR(priv->regmap);
+		return PTR_ERR(regmap);
 	}
 
 	grf = syscon_regmap_lookup_by_phandle(of_node, "rockchip,grf");
@@ -445,35 +434,14 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	priv->pclk = devm_clk_get(&pdev->dev, "acodec_pclk");
-	if (IS_ERR(priv->pclk))
-		return PTR_ERR(priv->pclk);
-
-	ret = clk_prepare_enable(priv->pclk);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "failed to enable clk\n");
-		return ret;
-	}
-
-	priv->dev = &pdev->dev;
-	dev_set_drvdata(&pdev->dev, priv);
-
-	ret = devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
-				     rk3036_codec_dai_driver,
-				     ARRAY_SIZE(rk3036_codec_dai_driver));
-	if (ret) {
-		clk_disable_unprepare(priv->pclk);
-		dev_set_drvdata(&pdev->dev, NULL);
-	}
-
-	return ret;
-}
-
-static void rk3036_codec_platform_remove(struct platform_device *pdev)
-{
-	struct rk3036_codec_priv *priv = dev_get_drvdata(&pdev->dev);
-
-	clk_disable_unprepare(priv->pclk);
+	pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
+	if (IS_ERR(pclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pclk),
+				     "failed to get/enable clk\n");
+
+	return devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
+					       rk3036_codec_dai_driver,
+					       ARRAY_SIZE(rk3036_codec_dai_driver));
 }
 
 static const struct of_device_id rk3036_codec_of_match[] __maybe_unused = {
@@ -488,7 +456,6 @@ static struct platform_driver rk3036_codec_platform_driver = {
 		.of_match_table = of_match_ptr(rk3036_codec_of_match),
 	},
 	.probe = rk3036_codec_platform_probe,
-	.remove = rk3036_codec_platform_remove,
 };
 
 module_platform_driver(rk3036_codec_platform_driver);
-- 
2.43.0

