Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385215;
	b=w3+N7KZmfPDX1IHit5YnvWgItgZAp6Q5psOf+E6+a7fza+D4BP9HglGPTa5dLPbl046f
	 cCmm7XL2sVHuj9HeglT+yZDF7T+i3FujaIbBe8S4VA7yj2aVhQ0UUTqSgCBcMKEWg629M
	 +2BTO6NL8+wkeXfpWVHuhVOj5UGl4+JrHN/Ik6vFFN67dFsnvdolOUiWR0wvZbhqAMnRs
	 Ok2ihNbptRbeT8gNJZ6OuNK8gkPJNqItVNCBCwFOSi8v5zgYFkngzpSKuoDBFzh9dc2Na
	 p0HK9aALoMeDdVGjdkhD3q09Atmm1jwpdemhlpbZ4ouF1KdZVPCg4hTyGBnJC4tVSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
	b=h22VFzU4OI+wL8WxqJbUGuD7/y9Cqf8Kp2l6rPl+HFSp0ed0LRbp2QmQ6LxZVzegbi6C
	 9TrhnC2ZtM4von/gL3uJb3MpILlE+73efxJPJaWWQT0obEzCY1zAoUx0s6Nft+w4/dUUn
	 C/lGOV8qfmAA0yRUIk4v5cTYiISYEH8DNAB2lPxKFzIhOzXmIWi2ilfrrI73v4o0lEOHK
	 NrATsi3hSF7ZJbI6uCljW9Xy2YzFF4HwGaQrLxR3v6cPUOdZp5cqwdbhCke72LEcwsESk
	 uWbtig9mn7bGOsehGyywDpFq95KAd1eFYELWKjLTbd2bz8pjH6ZzFHZ6JHNYiPLvCtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H4TOJjQ/";
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756CD606A326
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756CD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4TOJjQ/
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4efa420fb0fso2099039f8f.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385214; x=1798990014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
        b=H4TOJjQ/C2IRrnAJKB8SOsDN+r0LomhKp+Bk6E/KiRBLygMhZmRk42hgyVqwEIWx/d
         NNygbVEnKl7CxGpg0wABTlJjk0BDO+IypvqsIivmKfL+Z/1BW1clTIkkwBUVCuvgUu2e
         Fg6Nh8va0RLAug/ujDgbl1RmRKKU1piyYaV/danYH7PmbBGZQUa+py1sAhQ8cKw77ftu
         FHbGrI4XZ9XsuAFHO+36c+C1n0dAZys1M29KGIQMQ0n6hwjMgStdD1oYiIwFAojAeJ5N
         meyQ3MlYjI2JxMP7GSAxNDxqaCgWq6Zr4kUJwyRhFf49ypMvH2uBjzZNpgYx8m1BX3hJ
         gQQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385214; x=1798990014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
        b=HHks1/D7jlUhKryPHUFm8F2piHiNJJfScpEorGDRSnmPONSD6MgwNCdtQFwy6P1SzI
         pjGo40aE/rcrdVX0Whf0mLVzI6JUGxiWw2+C9gwz+PwUjE9GsYgJ35+gNOzy2blIMC4n
         5SvCb6v8I5Lghc41+2axLE5euQVtp679JV9i9XzcEeQQm5SU3uH5cls3VnmV2C8B+LKa
         weROL8LJAmIbdXRjCI4VwKVUjKFRxpe9udCLU6PwMKBx942fAogowJkA/C2fbeLcQe83
         AaJ4FX1Otx2iHkHPVwffeCP9w2/VMXx/UF9OYGk4nzAP4YcCwYaIcFOQG4I/1NELsC6f
         rCyw==
X-Forwarded-Encrypted: i=1; AL+hErHszeQ844vXU9V2qwjtpxCfTv6CdZfwd9RX3UEBV7AuPTH2fMqC39/epQQ7PeM0jfpJ3otwrvtl7vTSVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZfFcsIDgxF/2IgPKWli7i0nswFpsX0VS/5Bvuy55tKGYO3xAe
	iu1jdq6X5Qj7FyLgkzEdcT2EPOMJ63r7FSvwO1AJ2zDRplFh6Q1Oz1mL
X-Gm-Gg: AZFdTZe3mbTH6A1EQHcrSkByrIqmjH8s6/4swL53PWU2MHh6MBzYBGy6PApUn7Gl7tP
	Eo6wrnvgBrrM0MSMPSbv/KPH1e9ZoaZ1tDE+P/XzOuwfOCH7oWNAtL8y4ga02OcLSVRIWqgh2XG
	g1YEXTo1Cyy9vC0/RAmRQWTV/bFwxViNHXqwP0AVuYpWitSU5U6aSTJYuRYcO259n361V8VpSEs
	jmKJpEAnSyxKYSP8vWWXa3lR0KQR8Zd/h7mh40/ibnXcUP0TlhUGaEPurS4VFfl9T2EZtrv4puA
	BEgyfOviemJM63/cczdkKRSaiakUtHgce5ReOJ8swBihm3z40JHuoHJ2cCAuNfJmxMMvNNMkrog
	A2uHXAciJewOQRKD53hGl7TaKKe4Lq0MIdW/5mJIkAlcm0O3Rbx6zfK5YgVC67+LW4LOYkx8EoA
	ovq1dELHGqGUJcoPDYTxpfkXeIuDSA2wnfBIzTZw+9L2vwsdTIF+Wq5vYXVGD9fI1jvZUVIMhGE
	e8MeQLq+Hc3dTdjz91Y92qrV/i0MucdrH4oSAwDYgfOZ011zdYDy6ymktUMLMjl2klbzDd/d7KQ
	+fEKkEWciaxcRdgyq4Iz3Fo3rl0mf+vg/eMauRVcRDnDadLJoDcQrBhx3zXmHazaLpJSE7Qf1oC
	Wmk43x/xkZmtE2mxCNeUsBm++phowfrZ6MQ==
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr28941549f8f.49.1798385213872;
        Sun, 27 Dec 2026 07:26:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:53 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Sun, 27 Dec 2026 17:26:30 +0200
Message-ID: <20261227152631.2812750-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227152631.2812750-1-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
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

es8389_probe() enables the core supplies, but only the I2C shutdown handler
disables them, so each rebind of the sound card leaves one more enable
behind. The shutdown handler also disables them when the component was
never probed.

Use one power-off helper for both paths, and run it only when the supplies
are on.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads.

Fixes: 59e447ca608b ("ASoC: codecs: ES8389: Add members related to power supply")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 9b24c7fc609c..d5ade43bcaad 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -43,6 +43,7 @@ struct	es8389_private {
 	u8 mclk_src;
 	u8 vddd;
 	int version;
+	bool powered;
 	enum snd_soc_bias_level bias_level;
 };
 
@@ -1081,6 +1082,7 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	es8389->powered = true;
 	es8389->hpf_freq = ES8389_HPF_DEFAULT;
 	es8389_init(component);
 	es8389_standby(component);
@@ -1088,9 +1090,10 @@ static int es8389_probe(struct snd_soc_component *component)
 	return 0;
 }
 
-static void es8389_remove(struct snd_soc_component *component)
+static void es8389_power_off(struct es8389_private *es8389)
 {
-	struct es8389_private *es8389 = snd_soc_component_get_drvdata(component);
+	if (!es8389->powered)
+		return;
 
 	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
 	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
@@ -1101,6 +1104,14 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
+
+	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389->powered = false;
+}
+
+static void es8389_remove(struct snd_soc_component *component)
+{
+	es8389_power_off(snd_soc_component_get_drvdata(component));
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1132,21 +1143,7 @@ static const struct regmap_config es8389_regmap = {
 
 static void es8389_i2c_shutdown(struct i2c_client *i2c)
 {
-	struct es8389_private *es8389;
-
-	es8389 = i2c_get_clientdata(i2c);
-
-	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
-	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
-	regmap_write(es8389->regmap, ES8389_VMID, 0x00);
-	regmap_write(es8389->regmap, ES8389_RESET, 0x00);
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xCC);
-	usleep_range(500000, 550000);//500MS
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
-	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
-	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-
-	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389_power_off(i2c_get_clientdata(i2c));
 }
 
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
-- 
2.56.1

