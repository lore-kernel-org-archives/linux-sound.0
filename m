Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728539;
	b=PKkvAQksLOkwnngceYc3j1WUYHn1gvnR72lIDzAnoajSEez9SO8eLLDfdybRz+p/fXZM
	 ZZL0eEkTw9aFZzQNyKbGouTB9wv2a19dBXiRGE32CEmjQBOxLCDZOKh+vhZsoe+9rCN+l
	 OVOxNnrQqHi1HPUo4zzp1+Qp73Oy9o0z8HSfXxCa49ulBIRj8N7YVIX+YtEQxLHkddCxL
	 f1h81tdEGEisqdmVDhuqAoDDKDpgGGocb2eHKQKO0cGpZ2ZcNe4GehNsLQ8+Ec7GVe6j9
	 gPx8zhF4Kb842urDOMr8psAjpfixa5FPyV/7+17wK19/wA7h9KhygcJ8R17ZVZ4+YuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
	b=ZRgB/TdOOPXya8udbhYjWFqACJVISkbn2e7YfYhHUskB8xduEcaeZQBx4Pe3gZ5cDrl7
	 Yu2wAkaDhuo94J9JTMFRfq/qg5CijitbaMZQuaRs6eo9wKFTVxJiaUWdkcYQeZ80w8sRp
	 Z+h1dHAgsqXwVIZNu8aPth6y3vboclOQ3uHv5MFQcSqIE/lKjxijB5SE1bTUD1VdrRWdt
	 hRrMsq/ianUYd1CzYTBdv3lkdu/XtFpqkq4oxOw4L7Y4qK10lLBTLejMONHPhV23XB2Wl
	 DPDNd8F0dyRZOS+RQ9UaND4mwcdzOFEE+vQW2oI/QE4QC1s8GM2jBnLucHy0oSYAq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k00nNLvw;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD3D606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD3D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k00nNLvw
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2939188b3a.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728538; x=1797333338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
        b=k00nNLvww2M1XLAI53nZcCqqKJn6mJxWkdLMUj/YE9n70jwhsVUvD/i80/kMH75CLD
         lh2hUWMSdlaRYaTHmZmQipKX33Of6oKWh7MLL+1aiX/ggqp7ee5/qwbmrSlks0e+VlZf
         zjzjuiLsWwcHwbfF658H0s0QuHQL3Hw/I440fzoCSUFTHFVgwijp5bZzhg0FF83D0rWE
         OzZSCi+g8+Id7PZZ7HCsI341KJ+CzEg4rXnZaq9JaDmXPNc1FzzaLiIKB/ZCydABriVb
         VZk4dWutw4e/EvGWaH+hT7HR5mC2W579NA8M2AqNC/Hn7M6fvPW1uoJ1wexgaUDYCDHH
         3zTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728538; x=1797333338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
        b=zwy3q0iW9+WkLa2+rn6eRecmtmLb3c8j4MYsPZq7driz2O2wIfsN8jhGhroomYPAIP
         RRrfThdnNBe1sXNzbIEw66iXp7qhVeNXjX2qUnUJMIGBhgK7EDmslO+jomOw6YN/0Tqi
         +3oY9GdQCQCcJUJ0Fs7zi6g0zXK0boRC7mqs2dOy/BemcnApeqMFwOKeuZbCNO0DIMJx
         +BZaEwk4RnfBoHziGFWcbw8/nJA1qnLWyPFKHgtV9ZMARWFjrrEa8miEMHBNjpLHy4a4
         thNF26V7SuHwper9JJHv5HIG2/ohvK5BHp++qKko7LauOmDSgJDXjvs7Ls64D1rqhsW+
         jyrA==
X-Forwarded-Encrypted: i=1; AL+hErEsFWpZubDyzbZgxb3VWmE2OuYT7HuTMEbKh0bxMlEzSy6HVzkcyVVZajbqs4l4DE4RjaHiNNZ0Ly8fiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kCz3VOsC80lVJuYE8z5RjK2OMXF7vaUzE9wc6icgFP4xn+q7d
	NdGyjqhAYvyluOhciXNZud1J/HUAkN5Yk+Rk2lUA6MChMikwsA1q3Pi1
X-Gm-Gg: AZFdTZeBZzmUxAL8Abw27oFHWjxZZfNgdSVjCwBBKivSX1xAUvdEEM08kW4QPfLK9mv
	+DHdCPd8f8ka3vuz4j1WZbMyfPSULcexbChcj3ZQ1HURu6/AQExl6sIsYUZLL/ey/KU5zQ2kd3w
	a60KM4z6mazn4MS3GCbEHlc4iCZqWfH4HFBP62BgdQ6l6IM0C3S7gBmYlZmwae+gwNd+vEVHkcE
	14b4QQMpFfJpYXYn3x5+AaDOu49AanCiLGVU3kTQtf4go/zjdARkmoqTrEHVReOSTH/QFxfcH53
	32e42yvl6eSIGF/XYnwzX3ng2nAxs4E3/z4uBEEtQqBcootYlSJekFL4brkdLh4cucAsQ88kq3F
	ajRMtwbrgthZNle0OELomQ2hR3JePTGyndONWSSrLAya7+Go/fDdFd1NzaSGQtVyEewZUlEF4Z6
	j53///6JGD9LR+dCMYGN4PlOu69MO7a+/qX+IdX82CFNG9OafZVY/UbaL2MRubcN7owzFYSao9M
	4pE5arbUK211p5uQIY/gmjOMFPIPqebay25KWFfg0mZ0pfe4F298cLkwL40Cgcw578Tin4KE1Kw
	NV62dIF9Pc8MrtSR0rF/VABwLL7yv/tYgVfIMG0PfcIT0VZxPfpG6oCUUU0HZw6DYMrLen0MsoD
	QzKIjqEztVWfd620+OkHRfu7+m9cbhmBLAqL4hU8YCSNB/TmyfBzKRnsBc2z/toY4fA==
X-Received: by 2002:a05:6a00:1415:b0:8e3:8df6:2d8f with SMTP id d2e1a72fcca58-8e38df62fc0mr2395612b3a.34.1796728538382;
        Tue, 08 Dec 2026 03:15:38 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:38 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:14 +0700
Message-ID: <20261208111514.59108-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111514.59108-1-phucduc.bui@gmail.com>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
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

The clocks are only enabled once during probe and remain
enabled until the device is removed. Use devm_clk_get_enabled()
to simplify clock management and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/msm8916-wcd-digital.c | 61 ++++++--------------------
 1 file changed, 14 insertions(+), 47 deletions(-)

diff --git a/sound/soc/codecs/msm8916-wcd-digital.c b/sound/soc/codecs/msm8916-wcd-digital.c
index cffb7315ac2c..baabd6cbaa1a 100644
--- a/sound/soc/codecs/msm8916-wcd-digital.c
+++ b/sound/soc/codecs/msm8916-wcd-digital.c
@@ -819,22 +819,20 @@ static const struct snd_soc_dapm_widget msm8916_wcd_digital_dapm_widgets[] = {
 
 };
 
-static int msm8916_wcd_digital_get_clks(struct platform_device *pdev,
-					struct msm8916_wcd_digital_priv	*priv)
+static int msm8916_wcd_digital_get_enabled_clks(struct platform_device *pdev,
+						struct msm8916_wcd_digital_priv	*priv)
 {
 	struct device *dev = &pdev->dev;
 
-	priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
-	if (IS_ERR(priv->ahbclk)) {
-		dev_err(dev, "failed to get ahbix clk\n");
-		return PTR_ERR(priv->ahbclk);
-	}
+	priv->ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
+	if (IS_ERR(priv->ahbclk))
+		return dev_err_probe(dev, PTR_ERR(priv->ahbclk),
+				     "failed to get/enable ahbix clk\n");
 
-	priv->mclk = devm_clk_get(dev, "mclk");
-	if (IS_ERR(priv->mclk)) {
-		dev_err(dev, "failed to get mclk\n");
-		return PTR_ERR(priv->mclk);
-	}
+	priv->mclk = devm_clk_get_enabled(dev, "mclk");
+	if (IS_ERR(priv->mclk))
+		return dev_err_probe(dev, PTR_ERR(priv->mclk),
+				     "failed to get/enable mclk\n");
 
 	return 0;
 }
@@ -1185,45 +1183,15 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	if (IS_ERR(digital_map))
 		return PTR_ERR(digital_map);
 
-	ret = msm8916_wcd_digital_get_clks(pdev, priv);
+	ret = msm8916_wcd_digital_get_enabled_clks(pdev, priv);
 	if (ret < 0)
 		return ret;
 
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
-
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
@@ -1239,7 +1207,6 @@ static struct platform_driver msm8916_wcd_digital_driver = {
 		   .of_match_table = msm8916_wcd_digital_match_table,
 	},
 	.probe = msm8916_wcd_digital_probe,
-	.remove = msm8916_wcd_digital_remove,
 };
 
 module_platform_driver(msm8916_wcd_digital_driver);
-- 
2.43.0

