Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399618;
	b=L04NJKriwuotb7Elfpy2JUqGoVIcBEe/ETisLAtFvUTl41oRKfFiqd5+u60Abvj4JGm0
	 QMKMZtROzrpKmSAyPjheWA997DY+nyIz5sG+6AcOBNB2eWSIuvze6S/0dvW71qUwH7fDD
	 67837sJZUVSrfPUh/Ymy288TDK+MmD8ZB91y/fDN8bvoHKYRYpB5Uaqx/cxOcFWdDYr89
	 1tZg7NRdPv8e0cCPijgFNyCidsid7ey7ojss+KkGBv+nujTSYJ4IE8aK4S0b4J9ATrtab
	 umkDHrW0aI1hp/ET86/K5kPKh+8zivb+pEmqrdFO9BhHnox8q/hsbbQjBPWUBSigZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gxp8j8BFi8wBTs9Cp0GkGfGvI7IaocQ7/8GP6x5U+qk=;
	b=urUzDFHiAWB7Zdfe/CcZ9nU1JlUwhozQQ9/uq1EDokQ2XBFh+eV96wfx2+Z/9iW4+WA9
	 xFvruo3K6xyMP2gHyzd9A7PvHsqJsaHVlh5IFxpf7rba0HrwPfnlbd4Sns8lVct3aqpb+
	 nmcIbXqqIjNghv8xNunevvonayZ+1LXkRFqEcZZCTVYWdcB2FZo5K+vpw+MuU3uV4NYmc
	 ovCvGbzKUXho8XU3wHD5If+SxFk/PkKw8qennWQu7e9rt06VAFpQEdZM4PFjJCD/Zrr87
	 G3JCRENYo8nSYi6atgPDTYRKyAZq/N+PwBKh8edFn6InKbo5r6YnfT4gTwpydLBzFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gk6gKkjf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486D5606A6B0
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486D5606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gk6gKkjf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3edaso749892f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399615; x=1797004415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxp8j8BFi8wBTs9Cp0GkGfGvI7IaocQ7/8GP6x5U+qk=;
        b=gk6gKkjfEc9xkwZvCpd5XTWX31sAfsZ50GmKg8jE07w8Q+A0IdOWOCbZhwVfb4T6Lb
         d7uAU6p4S6pdVtr3RwKhHIBU/5L8nqNGuHIp40XM3H21BHNbszxFIiaNdEX74h3FkUFO
         tGT+v1AvvBRY0SBcaoRytchdN4KHLAfT1uCayV1JLmA2SuivOqjsNB/FC9UZVGvFv3Bx
         HXjfQpZl1DcsUGkCLHc8TnJ6jKhFhg1zjh9Zw4XVQqoYFB4EWfrbmOnqchzJsZk+ggeL
         aOlXi+Cj9ZUE4lpO/2Y0Hez7zJC2/dTiDR9tuOX99Eba6AwNf8xkkTZa/nA5IlxDN/3V
         FhMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399615; x=1797004415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxp8j8BFi8wBTs9Cp0GkGfGvI7IaocQ7/8GP6x5U+qk=;
        b=FlwxOvEs+THiHkomtTS5YPYztH89gk2lWvocK7iAy6g+LVO28xn+rbSVcXe4hAUwMh
         fndKwoj+79YGaC054gdD7BtbehQ9Sn9DCCGfaQhVeX1IC6C3S8tv1digW0mnyczylG3n
         3/Ro+dg9o8NwAQ4FW1UBnPzxrho/d3zs43JAuiLMwq/ahIdEzOR63liNgNfVMfYdfYEM
         nsWjfUhMunSMJORlHIq+yhKzaGof6ANH2TlBrW77ubB32F937sa2l2qUyptnyLi9tbh6
         PMZN9N7+73XI54a9aZEWL+FZSUqZzsViHyNcm//g/f6jt3AkuCLgXKuLgrrzSJCZeamT
         nzPg==
X-Gm-Message-State: AB4q+uEHweWh780ETIGelioQHR/VKh4v7TpF+ymWeliha3Dv1FcUAgSS
	ibj2Bwws9sRLaiuJ40jdG0tYZ6Lp6t3P3dGAy8olALsovxziiF+wqNR4v4aHgJOLXUI=
X-Gm-Gg: AZFdTZcExjUDEKupZQr7I0IufmjlQPGP82/04eaqTgpvH9hHB2ozJFDtzJhLlZWg40Z
	vg0QVm2qO0utrLGMxayHqLQ+N93yRfDPpjp7ws3CoqR/52UNaMtL21G9Y+1dfhc9XedOyMaBiOw
	Tz6wu22BbdmSELg4emgY2O/CzKrYzgg7RTCox4JqL51EP7pNTZLW9Jlyw5w0Nm2vDXz63ogZt/F
	iR5aVJCaPSlvmOsEWu1oIZ7bPvNU7k4/Z3iBak0RtI4IdiVig9rRKXIOrHZIqQu76wPTb+aw8H/
	q47Gt4BNbP7oW8Db4qnexgkxXPtK+s4uZtjoanCCbqhILlgY6PM7S2To4WoBjJeD1JSk2DHfIWj
	ZUQuKWY8MgW5g7zT4ZbDxtuTwFT1ZJJb5/7SeszjFya4iPhBzRJKN5XtYs18gURXXfXHNfEaGzH
	PGN5nhVNU+ew0zA7juN+7rSBVsNd5X/nFAaDZpCvv7BUSd3U0W+lFmJzm7C0MhFmNm7ymH+fuOV
	2nQdp31XH9d025Ect49JCKTQ8WjyTLK28ZhzTIE+KrSKUhxv9dD2Bi21DIZ9YsEafl8nsxoVIjA
	+QK7LvcsRjW7H2JfAskZVLV4e4fvKR2aJqdwKmVBhDHwsYyJdA==
X-Received: by 2002:a05:6000:25c6:b0:4ce:4963:cbdd with SMTP id ffacd0b85a97d-4d1e8dbcf6amr5248635f8f.5.1796399614524;
        Fri, 04 Dec 2026 07:53:34 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:33 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:21 +0100
Subject: [PATCH v3 13/19] ASoC: qcom: lpass: support mapping I2S ports to
 multiple LPAIFs
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-topic-sm8650-el2-v3-13-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8506;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=BVFB0U6dE5G1R3DGiClPoquB331jDHek/jnh2hdgbGQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHvrjr99DF4V7Iw7UYqag1o7NCw8OiHXG2CNWFW
 69NbrluJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7wAKCRB33NvayMhJ0d1YD/
 4+lYjKpUyrR/NvVXubqMEPPnPM5C4/tY/aXSykgpfAdCbpttgdC06fXyiTcK0JhLyE5Ea4mpR8dvkz
 0+JRsow1Yc9lFJnX7dIDthCvR56dL2BQoUW1m2JwRrsjFB+05CsSnC6feaN0R/k5QXeMTRmVQskU2z
 VpaWRnb3N6ZESwfFVlHaPFS/r//gpz1JC6pC82uTWMM8c8MJlkhPMGO02m4SkGWLvKP55wXAyI9Zxa
 jfP5/rKoz/Y/3sw6t7cTNic/ZI9e+YVqNmul2zXpXnjfwKVXTy/ZDZyCptlkYLJ2pBHW+RmYb0eH0l
 O8lqrBCKynzZKzvrpXw1DlLe1Hjql2df8ZMupFF8ZLRvOzkU/zCKNmzk+Czvuq8cbeRnckBWjbTJZY
 mHwFwNBcIUWXcFzIXMOye/z427lKeijzQCQlqoYRwpJNPMhYTtrmuwhyUF2FIzDPq97+yvQb3m9SDm
 5PKnzbJ44j5Iy1YVpxRKVSTifyOA6G7dlOQ/2dD+z2j+IEFzxQ3rz16O0NJ/W2H6EcA/4DLF1JSUbe
 V4rN9vf7DIY2kkTyb/3df5PW4gWk5vJDwSNnUgxeCKu/LFOnLghfTKCHSOYrSU/sHO8PME8S9sRuTN
 ySSnlf8Wir+nbYiiWxZNfbsOVy028GJyNixnjpV+h2m5fwQVMubqNbjE0RRg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Now we have all the plumbing to support multiple MI2S ports
on multiple LPAIFs, add the optional descriptor and parse it
to probe the associated LPAIF when defined in the DT node.

When the descriptor is not provided, the behaviour is kept
as before and the 8 MI2S ports are mapped to the core
LPAIF.

Since an LPAIF address space can only be mapped by the MI2S
handling or the VA/RXTX/WSA handlers, if somehow the DT
declared some invalid setup (I2S port on WSA and WSA codec),
the probe would fail.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      | 79 +++++++++++++++++++++++++++++++++++++----
 sound/soc/qcom/lpass-platform.c | 27 +++++++++++---
 sound/soc/qcom/lpass.h          | 23 +++++++++++-
 3 files changed, 116 insertions(+), 13 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index b4620fc99e26..902ad6554510 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -436,6 +436,12 @@ static int lpass_cpu_daiops_probe(struct snd_soc_dai *dai)
 	struct lpass_lpaif *lpaif = drvdata->mi2s_lpaif[port_id];
 	int ret;
 
+	/* The LPAIF is only initialized if one of its ports is described in DT */
+	if (!lpaif || !lpaif->drvdata) {
+		dev_err(dai->dev, "LPAIF of this port is not enabled\n");
+		return -ENODEV;
+	}
+
 	/* ensure audio hardware is disabled */
 	ret = regmap_write(lpaif->map,
 			LPAIF_I2SCTL_REG(drvdata->variant, drvdata->mi2s_intf[port_id]), 0);
@@ -1172,6 +1178,8 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
 			data->mi2s_capture_sd_mode[port_id] =
 				of_lpass_cpu_parse_sd_lines(dev, node,
 						    "qcom,capture-sd-lines");
+
+			set_bit(port_id, &data->lpaif_port_enable);
 		} else {
 			dev_err(dev, "invalid dai id: %d\n", id);
 			continue;
@@ -1214,12 +1222,33 @@ static int lpass_cpu_init_lpaif(struct platform_device *pdev, int idx,
 	struct regmap_config cfg = lpass_cpu_regmap_config;
 	struct device *dev = &pdev->dev;
 	void __iomem *base;
-	int ret;
+	int ret, i;
+
+	/* Only probe an LPAIF if one of the port is described in DT */
+	if (v->mi2s_desc) {
+		const struct lpaif_mi2s_desc *desc = &v->mi2s_desc[idx];
+		bool enabled = false;
+
+		for (i = 0; i < desc->port_desc_count; ++i) {
+			unsigned int port_id = mi2s_port_id(desc->port_desc[i].id);
+
+			if (test_bit(port_id, &drvdata->lpaif_port_enable)) {
+				enabled = true;
+				break;
+			}
+		}
+
+		if (!enabled)
+			return 0;
+	}
 
 	base = devm_platform_ioremap_resource_byname(pdev, reg_name);
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
+	/* Keep the legacy regmap name for the core LPAIF */
+	if (idx)
+		cfg.name = reg_name;
 	cfg.max_register = LPAIF_WRDMAPER_REG(v, v->wrdma_channels +
 					      v->wrdma_channel_start);
 
@@ -1340,11 +1369,25 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 		drvdata->va_cdc_dma_lpm_buf = res->start;
 	}
 
-	drvdata->num_lpaif = 1;
+	if (variant->mi2s_desc) {
+		if (variant->num_mi2s_desc > LPASS_MAX_LPAIF)
+			return -EINVAL;
+
+		drvdata->num_lpaif = variant->num_mi2s_desc;
 
-	ret = lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
-	if (ret)
-		return ret;
+		for (i = 0; i < variant->num_mi2s_desc; i++) {
+			ret = lpass_cpu_init_lpaif(pdev, i,
+						   variant->mi2s_desc[i].reg_name);
+			if (ret)
+				return ret;
+		}
+	} else {
+		drvdata->num_lpaif = 1;
+
+		ret = lpass_cpu_init_lpaif(pdev, 0, "lpass-lpaif");
+		if (ret)
+			return ret;
+	}
 
 	if (drvdata->hdmi_port_enable) {
 		drvdata->hdmiif = devm_platform_ioremap_resource_byname(pdev, "lpass-hdmiif");
@@ -1376,8 +1419,30 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 
 		port_id = mi2s_port_id(variant->dai_driver[i].id);
 
-		drvdata->mi2s_lpaif[port_id] = &drvdata->lpaif[0];
-		drvdata->mi2s_intf[port_id] = port_id;
+		if (variant->mi2s_desc) {
+			unsigned int lpaif_idx, lpaif_port;
+			const struct lpaif_mi2s_desc *desc;
+
+			for (lpaif_idx = 0; lpaif_idx < variant->num_mi2s_desc; ++lpaif_idx) {
+				desc = &variant->mi2s_desc[lpaif_idx];
+
+				for (lpaif_port = 0;
+				     lpaif_port < desc->port_desc_count;
+				     ++lpaif_port) {
+					if (desc->port_desc[lpaif_port].id !=
+							variant->dai_driver[i].id)
+						continue;
+
+					drvdata->mi2s_lpaif[port_id] =
+						&drvdata->lpaif[lpaif_idx];
+					drvdata->mi2s_intf[port_id] =
+						desc->port_desc[lpaif_port].intf;
+				}
+			}
+		} else {
+			drvdata->mi2s_lpaif[port_id] = &drvdata->lpaif[0];
+			drvdata->mi2s_intf[port_id] = port_id;
+		}
 
 		drvdata->mi2s_osr_clk[port_id] = devm_clk_get_optional(dev,
 					     variant->dai_osr_clk_names[i]);
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index e2e1a6992871..5f6fc6063f3a 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1371,6 +1371,8 @@ static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 	}
 
 	for (i = 0; i < drvdata->num_lpaif; i++) {
+		if (!drvdata->lpaif[i].drvdata)
+			continue;
 		map = drvdata->lpaif[i].map;
 		regcache_cache_only(map, true);
 		regcache_mark_dirty(map);
@@ -1394,6 +1396,8 @@ static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 	}
 
 	for (i = 0; i < drvdata->num_lpaif; i++) {
+		if (!drvdata->lpaif[i].drvdata)
+			continue;
 		map = drvdata->lpaif[i].map;
 		regcache_cache_only(map, false);
 		ret = regcache_sync(map);
@@ -1464,6 +1468,10 @@ static int lpass_platform_init_lpaif(struct platform_device *pdev, int idx,
 	const struct lpass_variant *v = drvdata->variant;
 	int ret;
 
+	/* Only continue if already initialized by lpass-cpu */
+	if (!lpaif->drvdata)
+		return 0;
+
 	lpaif->irq = platform_get_irq_byname(pdev, irq_name);
 	if (lpaif->irq < 0)
 		return lpaif->irq;
@@ -1495,12 +1503,21 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 {
 	struct lpass_data *drvdata = platform_get_drvdata(pdev);
 	const struct lpass_variant *v = drvdata->variant;
-	int ret;
+	int i, ret;
 
-	ret = lpass_platform_init_lpaif(pdev, 0, "lpass-irq-lpaif",
-			IRQF_TRIGGER_RISING);
-	if (ret)
-		return ret;
+	if (v->mi2s_desc) {
+		for (i = 0; i < v->num_mi2s_desc; i++) {
+			ret = lpass_platform_init_lpaif(pdev, i,
+							v->mi2s_desc[i].irq_name, 0);
+			if (ret)
+				return ret;
+		}
+	} else {
+		ret = lpass_platform_init_lpaif(pdev, 0, "lpass-irq-lpaif",
+						IRQF_TRIGGER_RISING);
+		if (ret)
+			return ret;
+	}
 
 	if (drvdata->codec_dma_enable) {
 		ret = regmap_write(drvdata->rxtx_lpaif_map,
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 4407996fb145..70d64bf3f073 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -20,7 +20,7 @@
 #define LPASS_AHBIX_CLOCK_FREQUENCY		131072000
 #define LPASS_MAX_PORTS			(LPASS_MAX_PORT)
 #define LPASS_MAX_MI2S_PORTS			(8)
-#define LPASS_MAX_LPAIF				(1)
+#define LPASS_MAX_LPAIF				(7)
 #define LPASS_MAX_DMA_CHANNELS			(8)
 #define LPASS_MAX_HDMI_DMA_CHANNELS		(4)
 #define LPASS_MAX_CDC_DMA_CHANNELS		(8)
@@ -148,6 +148,19 @@ struct lpass_lpaif {
 	struct snd_pcm_substream *substream[LPASS_MAX_DMA_CHANNELS];
 };
 
+struct mi2s_port_desc {
+	unsigned int intf;	/* LPAIF Interface */
+	unsigned int id;	/* DAI ID */
+};
+
+/* Extended LPAIF MI2S layout */
+struct lpaif_mi2s_desc {
+	const char *reg_name;
+	const char *irq_name;
+	struct mi2s_port_desc *port_desc;
+	unsigned int port_desc_count;
+};
+
 /* Both the CPU DAI and platform drivers will access this data */
 struct lpass_data {
 
@@ -184,6 +197,7 @@ struct lpass_data {
 	/* LPAIF instance and interface index of each MI2S port */
 	struct lpass_lpaif *mi2s_lpaif[LPASS_MAX_MI2S_PORTS];
 	unsigned int mi2s_intf[LPASS_MAX_MI2S_PORTS];
+	unsigned long lpaif_port_enable;
 
 	/* low-power audio interface (LPAIF) registers */
 	void __iomem *hdmiif;
@@ -498,6 +512,13 @@ struct lpass_variant {
 	const char * const *dai_osr_clk_names;
 	const char * const *dai_bit_clk_names;
 
+	/*
+	 * Optional LPAIF MI2S instances layout when all the MI2S
+	 * ports are not available on the core LPAIF.
+	 */
+	const struct lpaif_mi2s_desc *mi2s_desc;
+	int num_mi2s_desc;
+
 	/* SOC specific clocks configuration */
 	const char **clk_name;
 	int num_clks;

-- 
2.34.1

