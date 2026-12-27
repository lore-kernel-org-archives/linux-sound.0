Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410924;
	b=l4PqSUekWAOFS+l2YHV/0IMyRI6MPehzv/zNqjr4CVJi7yfY4wAUfvYYALFyK4Ikhqxd
	 MYLljseXgGNCkMxaT/wBSGpxBPjX0TVfFuYw/gVuKzpJvEHQvB3/C11U4sn/AppPA5CqA
	 6hhy3ADppGQlSZZ8+9hxDvfIg38dXHYqRGY9OuiaRvr7Fvmt4E/zGw48pHT6FMiawtEsf
	 zZQGZw5oLtSj02gGiZjhcsN7ZS94dPa4u5nNkCq6Sb7G/ckPpw+DgRbj38Sb2+9aE0xlz
	 hRk5e4TYtL2iebE+wsSezR1XZlQTVEMqZIxXYLWVsYPJMcPJL6tKivIGH9YRupjLLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
	b=xBAMAb1pE879GrGpEnLp6K42O14Oduw9vduRqPGul/MLhmD36k/u+JQ5oLfOYxtKnpQ0
	 Uib+38ZidDUzfZSxX0RToNSBeKrb6mXTN8de2FhuoZsYS/hZGh86oGCRoqhRqZ2sIBjMT
	 Wc0xJTdKxbOzhAX1G5NAXJgnB6jOSEYCKGiqAYQ//st1hsUVPYwKw/7zuU33oOwa35fwF
	 5ElKdff32XQZ7ePZU1arZzVOT3P+gZvrU0rg9HNVgscZQL5UvmAfm1y/OWCCI9yNojtRa
	 P2jVOq39IcDdHg3aJp85B55G4Rfy6DMVAyqP+jQDD6JKSScMbts8liIzdP9s8M+IjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqesJ7Nk;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28F3606A68C
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28F3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqesJ7Nk
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so7602815e9.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410922; x=1799015722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
        b=YqesJ7NkItCe9Pq5Rbm/2/YeJiMT4cAeia2NOEfm1Q5S/1K6gzthKHV9suiKuMmsLT
         gbeiG0Q7283AKRm4nVry79VylK386N2AF/Bxq4YKHT16Nf37h2olQJB7cMv8f9z4kB63
         SPchV1w43IrBnzTjsZWdxZcZURNcXrOa5MUUsoFLnrxsCas5Ps3L1ZezMP9V/Xq79u7A
         Z3yFD01ywGLmL64n/AgMi0U9Dw0OPRwFwWl0PsKTZ35JJeLaFBvyvJHL+jYv1YLOzyan
         6p3M02uV6Dxurn6d8Gb7MX1DnYdj4t0MB5hYThU9AhxRagrFyPdkGxT75kmE+bedAA8H
         tiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410922; x=1799015722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
        b=huYd5s5l9yf9eLiDFgSuvaekT4ItLq6IDIfIl0Jo/3d1HmPRbHWdu03Ss8GMYwskbl
         Gf0u9An0/OpboGAPmgtI4+LPBu9J8u50oJiwfYEm8obLBsjfW5Ca8ncHEdaUSmU2cKzA
         MZKgL0Uba8UhjLzVRukGxjtjqHkxnDR2L79AW7D/aiXs9rZK8gm+iBVuuKQEDjE/PeF9
         qQI5NJILWzxonmj5AUNpk7HYeWbplS1jvV/f/RNUdrM/kEu92CHPLLE7sPUTQRVOcyZ3
         qeZ90C1RvWPt3WZiFq7cKc55hwbL/l/ThXLizRzaKfxmSzpXcIpAANqp9n3e+Rw4ioz3
         prbw==
X-Forwarded-Encrypted: i=1; AL+hErGV+CO1A2IB+Ys1/RXoSQtNTkXfCeqSSkJkBsjQqx83mn7JXCwxMkERxHEMlWDqZWnOi3pIURGlajsjOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTgye46wQDNeo+dQQ68ZKiweBHtZnS/egMusObNxeSkMoEp5zR
	Bv7yHl8utJWVQ8MWlCHamZJHr7n8zrmPmjrgDMsb9gQuamC0GiC3/BW4
X-Gm-Gg: AZFdTZczKgSBpuEC6/uUPdJLHvZvOqsklOClkbfSuq/4tFwVq6P3Fai6NwtKzS6S4kr
	7v+RLfqf4y1nrQayC6Dz1ddpy52V4IeUQTSkYvQQPT5mEaIIMMSljvJPFK5B/jfwX6D3nZDqLhA
	R2A/LvvqpFrrnl4SVRN44fsJhqTNKiztQgTsA+UE/ciDalrXsJEw5WvVr8NWfRasNBAvDkWCQKY
	crUB+myuz3y2qRYBwyZb56Km7FUl8Ft8M4INMaXY6Zd6H3Mpngo+Oaxl2F7hiA5HDQ6pq6ojXLv
	Sm4jGFPUja0auj6GwH5oQzU+xbEOPiWARqtwApCPJ57y/dNE2Ok3djsQwEqKwS4LZUeM6fHL5CY
	JgiaUo2d3iS6OPVhoqfOqsOgG+VNF+dXiMd9g1Bruf0qUeSxach/FHuWDgHKaNfCMK5exL5TaSu
	YluV2Q8c4iuoo9v5Zb+IEG6uOWbhleBI33Y8Q9gf0pNzUBFKZo4rlvFRfXw4e+dIsgo5W2RfaMa
	LJKnAqdxSUh5U3XoeG53laVUA91b9awRYAy829SXjrFNdVrXmJG5Gvf+Dgp/5K9iut82I5wx/m3
	uh7MB1MIXutip47XBa+6Ym0O6ThvtNtJuJ1tyVRqUksuYEBy+gWaFzelEQLhIW/48FzVRxbHFLy
	iCZsEx1gAUVkS73iT92P4HpK0DtZmPEek
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr299455685e9.35.1798410921980;
        Sun, 27 Dec 2026 14:35:21 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:21 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Mon, 28 Dec 2026 00:34:49 +0200
Message-ID: <20261227223450.3282818-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

The register cache belongs to the I2C device and outlives the sound card,
so drop it with the supplies, or the next probe can skip writes that the
chip no longer holds. A mutex keeps shutdown and removal from powering
down at the same time.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads.

Fixes: 59e447ca608b ("ASoC: codecs: ES8389: Add members related to power supply")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 44 ++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 9b24c7fc609c..8e1b5f4cfb1b 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -13,6 +13,7 @@
 
 #include <linux/clk.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/kernel.h>
 #include <linux/delay.h>
 #include <linux/i2c.h>
@@ -43,6 +44,8 @@ struct	es8389_private {
 	u8 mclk_src;
 	u8 vddd;
 	int version;
+	bool powered;
+	struct mutex power_lock;	/* shutdown can race with removal */
 	enum snd_soc_bias_level bias_level;
 };
 
@@ -1074,6 +1077,8 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	guard(mutex)(&es8389->power_lock);
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 	if (ret) {
 		dev_err(component->dev, "Failed to enable core supplies: %d\n", ret);
@@ -1081,6 +1086,7 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	es8389->powered = true;
 	es8389->hpf_freq = ES8389_HPF_DEFAULT;
 	es8389_init(component);
 	es8389_standby(component);
@@ -1088,9 +1094,12 @@ static int es8389_probe(struct snd_soc_component *component)
 	return 0;
 }
 
-static void es8389_remove(struct snd_soc_component *component)
+static void es8389_power_off(struct es8389_private *es8389)
 {
-	struct es8389_private *es8389 = snd_soc_component_get_drvdata(component);
+	guard(mutex)(&es8389->power_lock);
+
+	if (!es8389->powered)
+		return;
 
 	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
 	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
@@ -1101,6 +1110,17 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
+
+	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389->powered = false;
+
+	/* The chip forgets its registers, so the cache must too */
+	regcache_drop_region(es8389->regmap, 0, ES8389_MAX_REGISTER);
+}
+
+static void es8389_remove(struct snd_soc_component *component)
+{
+	es8389_power_off(snd_soc_component_get_drvdata(component));
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1132,21 +1152,7 @@ static const struct regmap_config es8389_regmap = {
 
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
@@ -1164,6 +1170,10 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
 		return dev_err_probe(&i2c_client->dev, PTR_ERR(es8389->regmap),
 			"regmap_init() failed\n");
 
+	ret = devm_mutex_init(&i2c_client->dev, &es8389->power_lock);
+	if (ret)
+		return ret;
+
 	for (i = 0; i < ARRAY_SIZE(es8389_core_supplies); i++)
 		es8389->core_supply[i].supply = es8389_core_supplies[i];
 	ret = devm_regulator_bulk_get(&i2c_client->dev, ARRAY_SIZE(es8389_core_supplies),
-- 
2.56.1

