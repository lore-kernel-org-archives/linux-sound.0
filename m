Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302064;
	b=KsQtRrS0Fr4ZFLi3v0v1zMWRsGoH7n4RJYdgKEyoOlxncnt4gQYGyVbJPOjoa6AjYoDA
	 5qCY0dNlcU3+eQELJapz+vYppdgteHIPIluSpSCaja97qz4Og6hp36CXA8H6zbdV9HPKF
	 +6v+RRtYqAwJtZOQ1pNDiY9n6vSX3smOsn25nB3RSKU5k8NFcoRnatSJKRu8JKRQKLvNj
	 NUTYvJm8FVra9cG73h0g0luHcykhfIDDaBfIgIVdfracotSzJYZJqE3TgVyuH88J5aoxX
	 PPQRBDAwzuWEvO2qgHaJBf/gn+HQReNlAacm9QUBFLctLJCl4iBJXwTJqNM/E0Iew0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
	b=wPVuVgxrwkCOi2PgYqt6c1swpQpUkQHv8rRqcOpdlQVvd25X5QH6GOk9ekzXqZO4gf1X
	 zpT1WriWVMWTsd2CgDh4OLyfXbNw8lN6sY/zYqPmDtGAzWvriufcqQgP4JsrzU5F5Xjto
	 t2/0Bp4hwOQ7sYHUunk2FkUVn906ZHdx2xRVIliHoAOx9e9Z+DPeoAERhFD8jn3CY7H1f
	 7QAqtZjTsAsnxrJe36rSPY1WKmIlWCfc62ij+B1YldghJnIxpHoY8Yc/8Vk+Jh4nEoBzt
	 LBncjuB8tp/jmJrVMX+iXv+F+/eZ84k8rQYgrc/7iQZyz/7M4H0cvYbfzknKxGY3fMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/joMze";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD1606A69D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAD1606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/joMze
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so8075856f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302063; x=1796906863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=GM/joMzeMR43+PoTo4eoi1rjm+GckS0FsxcO/p+n5ceLFeJfh4neArCW3F62vBa6kA
         xEEXzwAG6xkcrzi+cPs1XS0L77JYCjsoOE48w21+qrzl5wWa5xxa/zK56S3pF7oXQhaj
         4+9cgXwJzod0YolI6iVojEf9tJaz0KkTtK/XPhDMSFmlrJgQLX9yWwavf6LYP/SNV4z3
         37rL+CVwwRC5ncZA9GHAWOVafmuOpJvTuJL5Bv96o/WoFWbnRrsXFtXqJsduY6ARSUrK
         HsxS5ryoVvOulN6crU+4KFdU2JltapBK1Ksn3611EWBlyM+JgtdyZQqsnjwcIjt4cUR6
         flCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302063; x=1796906863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=HGlIKSIfIOblTNSjMubuC4gb4j6shGZCGoVMX6DqIJ7jGAdrYvweTAHo8Legx3+uve
         pmHZ2tWisZ7yJTVAaBgwZ5nM13Vp6E+dQjDdWOkX2+/TziRtd9Qbf6i06RXI+8KkkBkA
         mSlAi091j/lyDQsWCHVs2HQLnnznsQaBkGtHRucVLv7UXga1y/9KNoC/1KRS5o0VHGjY
         Aj00iEcf3TRDp2nH3eXysH7x9ZgvT3BctcmFPT2XI27whG0IHojXmIXfoT7VpTjk9LTw
         ahgfxiYV3dz5Qi0MzvnDBkX17zGhOYelWvvZdvwBCZXdidHxfRfpNmtxeSw4dc1Ele2J
         GV+w==
X-Forwarded-Encrypted: i=1; AL+hErFoLBJYLvF9T9ePTHlPyu19+ljMt6mbQd3DpTz12MOwEVY3hoYV7SHh9+MOMQXLTJCVvwJMxuk5CqYM7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IfX8+N2yhI+QYd+m7Wu/6370XfWKzkfc0ewhPwkuDCqZfqbH/
	3maprOQ9j6P/oejXaHC9cGCfotubiCrSRvpBmqhCpxinyLt+meT/ry4L
X-Gm-Gg: AZFdTZfeUP9wm2lOZFGefHghY2ybCHKhsd6amaDTTPbus1i9sZCzeEJX4sqIMygstkU
	LG+6jsTfW+9qFrcm0F9837tx+cQJ3pMRwi3eVW9EWB7RKTfMMsws0sTG1g+Pycnpgb0LSB7vOc3
	eXpzxrOIZi0y591fFnU+mil4VI9plWGfanu37fIr/v/EBJMONcPwUT8ChZUFB7y+a4NkfjdBxXW
	8/yaHbWZzOLkpVyD1nk8dG9rJThnTsbX+hI99p4o3hdQLCOpKs+3iSo4zLDJ1UBgw1G1lmWVBjh
	fIfYBAIRS0LOQYhCFoDMgQk9TABaCyqHCTNobu6AJzTZ9Lh4ct/hr8Z2OtlL7l6PhwqItziCLez
	+ZF/UErmALbKkNgavLvbjG2rbYItJIxzqXibjRiCe6MAsj6voJV/9TyRUdmOrIUNBbSGyHWjiE3
	W9HE4GreobW80ZkAqhOHsfdSdV2yVqID62oLXe9GeZ5AaxvDaKb5aQAQMPvKPVA7t9FWCUBcW7o
	zlagtp+90iliEhAj1SYWaTlgDvq0l6XtVnL6nJ/YCigfjpcKlKea8uUT2Q9Yhm1EVvCM6ZPD3s7
	gzYR2EKFRtrCN0+2EkGzMF9n9z7jMtV8KBU=
X-Received: by 2002:a05:6000:2512:b0:4b7:75cf:37fc with SMTP id ffacd0b85a97d-4b775cf386amr57090774f8f.52.1796302062920;
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:33 +0100
Message-ID: <20261203124733.2101884-8-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The codec needs an internal clock of 256 * fs, which the prescalers can
only divide from MCLK. From 25 MHz, 48 kHz and 44.1 kHz both play at
48.8 kHz.

Handle MCLK in the driver as nau8822 does: when the system clock asked
for with mclk-fs differs from MCLK, make it with the PLL. MCLK is
enabled while the codec is out of standby.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 38 +++++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/nau8810.h |  1 +
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index a27fa63a2887..311dfa8eea74 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -13,6 +13,7 @@
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/pm.h>
 #include <linux/i2c.h>
@@ -608,11 +609,26 @@ static int nau8810_set_sysclk(struct snd_soc_dai *dai,
 {
 	struct snd_soc_component *component = dai->component;
 	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+	unsigned long mclk_freq;
 
 	nau8810->clk_id = clk_id;
 	nau8810->sysclk = freq;
+
+	if (nau8810->mclk) {
+		mclk_freq = clk_get_rate(nau8810->mclk);
+		if (mclk_freq != freq) {
+			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
+				NAU8810_SCLK_MCLK, mclk_freq, freq);
+			if (ret) {
+				dev_err(component->dev, "Failed to set PLL\n");
+				return ret;
+			}
+			nau8810->clk_id = NAU8810_SCLK_PLL;
+		}
+	}
+
 	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
 
 	return 0;
 }
@@ -803,11 +819,26 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 		break;
 
 	case SND_SOC_BIAS_PREPARE:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON) {
+			int ret = clk_prepare_enable(nau8810->mclk);
+
+			if (ret) {
+				dev_err(nau8810->dev,
+					"Failed to enable MCLK: %d\n", ret);
+				return ret;
+			}
+		}
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
 		break;
 
 	case SND_SOC_BIAS_STANDBY:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_OFF)
+			clk_disable_unprepare(nau8810->mclk);
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN);
@@ -922,6 +953,11 @@ static int nau8810_i2c_probe(struct i2c_client *i2c)
 		return PTR_ERR(nau8810->regmap);
 	nau8810->dev = dev;
 
+	nau8810->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(nau8810->mclk))
+		return dev_err_probe(dev, PTR_ERR(nau8810->mclk),
+				     "Error getting MCLK\n");
+
 	regmap_write(nau8810->regmap, NAU8810_REG_RESET, 0x00);
 
 	return devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 33cf0d599c17..c0f81402f293 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -280,6 +280,7 @@ struct nau8810_pll {
 struct nau8810 {
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *mclk;
 	struct nau8810_pll pll;
 	int sysclk;
 	int clk_id;
-- 
2.56.0

