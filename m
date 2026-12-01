Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152988;
	b=esSHFQ5WIkef7aUKAM4Qp+A+PFjVgXWIVXe325YKzhCD80s4jUlsa26OTIAAEVBW03Im
	 4NWBq+E34E3MZLjx32LFc1x4d36ZDij/oRdTmQ+MeHizqx5gsTvik6oUVU9BmYARPGkCp
	 IToYd99Me6B807A6Qq+w3reblTQCKAcWNkSZTLwf6QugoU8b21g8Z4I5Qiw6jO21+xodm
	 Od+D6zYiD1bCLtaowbA2W2STjjbbL2cWoltL10QYA4JMyEctF2vMPU8CslFkFJOHSYCE0
	 /Uq0BATZFfWpLHO212xdMG77Ig9A0dMWRm+UHtmE9RxdN2P2w54Q6EZVclIqjbG2www==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lsh1RDVj1dahTEQMy7P8fs4Fl+QqYcIruxVCeh3DwT8=;
	b=13PA3OtDWydc1N507SEc9tJ1nVZj+b1598XAIbCxdU1o236Qd32RzPHPj8oYgI0LHp08
	 sUEz7lyngH2O1Q+2MQHyHlSzLr3PChq3PkByAQBEo9euIdQnMliGsbRHMPy1S5VvrA+M7
	 mz/4dWjH+e5IyQr7PPbP/Dekb1D2OQ5odx8nlsrDIipwWgBZDeyroxgx6rJpPFVtvrCum
	 wXay6jKCCusF5vKp0CNAeiHjIXoTLgUXy6l0dl5ndNalM4HXlTyu8ByIbCOuhUkEAa/SA
	 pMh/eWNxLCGrOTW4gqGFCwRs8ez8Dy8YAsd089aWcqofBQpHJkuTmn84R4u4V7csQ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=our6SVEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE87606A32D
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=our6SVEz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152987;
	b=M5UnRoucIgxs1XNdEhT0+FZkx/5yssPrJy/7GyVTsKuDV0/092J0dNic5XQu3Swl8b5Q
	 fUcbrOv8BsNoxI3uDhv3CMWdFtES3cnSiPH8lhLEI1f8Ks/Cd7jUycE8ZruVv8RV0KDhG
	 L1VCaeegjAL6vXB43dspGHwTN/MSCcXHo28PfQaeK+o/o1eDZDUlkGwa2Pe0vXmC+jnTf
	 pjKks2Bltc47ktSxwubqnsul3+PKPjXXkMjePcg9HKcLvJmPXRFnmtXijb37tWzBLQthE
	 3n3ynPS+KQ+T2JavVL64j6wYwAX3nJqins9B33k61IesQ6aCmc4dg8UPH+7WQDwFCWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152987;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lsh1RDVj1dahTEQMy7P8fs4Fl+QqYcIruxVCeh3DwT8=;
	b=xKwKov0NKmWP6D+WuMvoQa/hZahwTM+oyQ1PhTiWnB9GdNtxklwSLSFUof1zy4nmYgaZ
	 w0soXENU6w6lRPQr2u5fMEPRlpfJ8AudYhCOdzqlPjJnAJkqjZ/KBnPvQjCLshFFaJWkK
	 6IXdPHhIDgejMMfoqMkd5A7J+w44sJ2KV5mrKN9bVE7fslVFEgsEMSlnRLXSGc9zOEckV
	 E/PuN5L6ENijaQ+XFjG7L089otqSfVmBF4AS2WciHAXHEMyA/5pOXVby9U8NDe8JhCfni
	 5n+Q/4iXKJDnqCeY5OmoxRfCiTJIPPsnDbC189fqYoZPpTUKn8LR/RHlWMEvk8d3dug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBFD71F00897;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152987;
	bh=lsh1RDVj1dahTEQMy7P8fs4Fl+QqYcIruxVCeh3DwT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=our6SVEz2u7iI6XdfvWaR/BJfE98VEDLBK8bEZdqISZhW6Kz9uwhMkuEkSvUiqweR
	 QEympaRkLSQV2AVnkneim/7CMAD/cdVxXsB1kSckL0tHz1o9cBKQc72gDNt8rnCVUm
	 pf+BFDUzGT8hobu6p6kBIXI2UVc4eSMSoYaCrmWc1q3k6Pjou17EsbW+ROzSl1qTqK
	 PnCzI/hcBpRGLeOgKEPYAt1cmVWnKNFO8mqoqNrXlQnRgDlzYtdYWU1ug2k1RtR3E3
	 KsCeeZCS3GoDCVRxf2F6pMytKA50MK7k/pwYbau6IBHhUbTzMoPPbQxWrVm64ySixV
	 Tgj2ghqj+DS1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 583CF4EFD5;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:22:53 +0400
Subject: [PATCH 3/3] ASoC: codecs: ES8326: Keep mclk enabled while the
 device is bound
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
Message-Id: <20261201-s2p-asoc-es-v1-3-a628a12e89ad@mbzuai.ac.ae>
References: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, Zhang Yi <zhangyi@everest-semi.com>, 
 David Yang <yangxiaohua@everest-semi.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152973; l=3262;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=u0+KQDwXxlRo88AKUhHkhkcHZOJHWWaoA9IsTdGgzXw=;
 b=dTytFJGO8rjMd6Ve0LcspIr5BntjIFAllOliIg8sfSdWVEySdWRkC7Ebj6lVvKVRoKBzlmjVC
 59pwmsUssgiCv03q4mGcJ5Y0TDHa7jQejGRgp2jdAIY61Yhs5ygpvEv
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

es8326_i2c_probe() enables mclk, es8326_set_bias_level() enables it
again for SND_SOC_BIAS_ON and disables it for SND_SOC_BIAS_OFF, and
es8326_remove() forces SND_SOC_BIAS_OFF.

The bias level can go from OFF to STANDBY and back without reaching
ON: es8326_enable_micbias() forces the MICBIAS supplies for headset
button detection and from es8326_init() on resume. Each such cycle
disables the clock without a matching enable. The first one drops the
reference taken in probe, the next one makes the clk core warn
"already disabled" and "already unprepared". A second card bind and
unbind does the same.

Get the clock with devm_clk_get_optional_enabled() and remove the clock
calls from es8326_set_bias_level(), along with the SND_SOC_BIAS_OFF
call in es8326_remove() that only disabled the clock. In the common
case the clock already stayed on from probe; it is now held for as
long as the device is bound.

Fixes: 5c439937775d ("ASoC: codecs: add support for ES8326")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/es8326.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
index 23e6f2c888ff..bf821835a446 100644
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -795,14 +795,9 @@ static int es8326_set_bias_level(struct snd_soc_component *codec,
 				 enum snd_soc_bias_level level)
 {
 	struct es8326_priv *es8326 = snd_soc_component_get_drvdata(codec);
-	int ret;
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
-		ret = clk_prepare_enable(es8326->mclk);
-		if (ret)
-			return ret;
-
 		regmap_update_bits(es8326->regmap, ES8326_RESET, 0x02, 0x02);
 		usleep_range(5000, 10000);
 		regmap_write(es8326->regmap, ES8326_INTOUT_IO, es8326->interrupt_clk);
@@ -832,7 +827,6 @@ static int es8326_set_bias_level(struct snd_soc_component *codec,
 		regmap_update_bits(es8326->regmap, ES8326_CLK_MUX, 0x80, 0x80);
 		break;
 	case SND_SOC_BIAS_OFF:
-		clk_disable_unprepare(es8326->mclk);
 		break;
 	}
 
@@ -1401,7 +1395,6 @@ static void es8326_remove(struct snd_soc_component *component)
 	struct es8326_priv *es8326 = snd_soc_component_get_drvdata(component);
 
 	es8326_disable_jack_detect(component);
-	es8326_set_bias_level(component, SND_SOC_BIAS_OFF);
 	regmap_write(es8326->regmap, ES8326_CSM_I2C_STA, 0x01);
 	usleep_range(1000, 3000);
 	regmap_write(es8326->regmap, ES8326_CSM_I2C_STA, 0x00);
@@ -1465,7 +1458,7 @@ static int es8326_i2c_probe(struct i2c_client *i2c)
 		es8326->irq = -ENXIO;
 	}
 
-	es8326->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	es8326->mclk = devm_clk_get_optional_enabled(&i2c->dev, "mclk");
 	if (IS_ERR(es8326->mclk)) {
 		dev_err(&i2c->dev, "unable to get mclk\n");
 		return PTR_ERR(es8326->mclk);
@@ -1473,11 +1466,6 @@ static int es8326_i2c_probe(struct i2c_client *i2c)
 	if (!es8326->mclk)
 		dev_warn(&i2c->dev, "assuming static mclk\n");
 
-	ret = clk_prepare_enable(es8326->mclk);
-	if (ret) {
-		dev_err(&i2c->dev, "unable to enable mclk\n");
-		return ret;
-	}
 	return devm_snd_soc_register_component(&i2c->dev,
 					&soc_component_dev_es8326,
 					&es8326_dai, 1);

-- 
Git-157)


