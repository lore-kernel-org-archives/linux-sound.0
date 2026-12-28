Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453512;
	b=TwtmgUKywDNmEqH9ryeOYrdurDMQ9Dz3QIqnZtPvyBslXM3hLOrM1DOz4kvii537qKxT
	 y1Hc+z4mKhhd6ItkyzZ8PEzPPpyKtctuTj2gQgPgdJ+2X7q7QUF2UuuxHjiz3b9Quc9qO
	 8olJFZf5JONlHLF+FZN7V78PaPCG4MC/jGfozr1nlOh2rdohQ18Pi0f/YRiNquHfF9UhE
	 6C2fIfPPQIzjJlVj8yO+0blspXM4CIEtrWhVCp4wi6+9Q26/LJ2uUF97FzNQzw2dLcHJW
	 nWaereqBYWpsEbqEwjWIJvCWGPWCQ6eGr9NjXP6e9PpGiFzvcfJxhRHFpuBUFgJSdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
	b=NQ5RN46Nvg1DtMSafq+Jq4nIpcB0i+ZxjqrzEPjvB3QaqKPEG+CeNL/nxZ6mG4J3c2IN
	 vfJvd/Acz5cI+e3Wp3bOUXaKOmxuw75gz1yN1AFo+DYlWGKQ2nCuV2RUDjx4E/ECEXFad
	 0fmO+iH6YylTxKstTVNZg+9wgU0AuWJF7I/Adz4bmNC2+rgeuF4dl+EhS4ov3QEEEN4d4
	 ULkcp6c45IylWP48ZfHX3BJlMduH7Ob2bAb2ClKU1uclXWholVODg/BZrUFpxcJQ0SXSu
	 VATKAzBZuvG/14hFaV7tF1kPkl7bFFWwlZA1L3mlKRDC+aSsjPCTHI7RPxPmlpSjhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/j6/ven";
	arc=none smtp.remote-ip=74.125.225.130
Received: from mail-wm2-f2.google.com (mail-wm2-f2.google.com [74.125.225.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B401606A69C
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B401606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/j6/ven
Received: by mail-wm2-f2.google.com with SMTP id 5b1f17b1804b1-4bd7e8d86d4so6544935e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453510; x=1799058310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
        b=E/j6/venygzJ30Xa975gIu5PoKvI+770eVS9MZtuFgnTAgZd7cU/2wymYNl70yz06N
         wcPq+zHdkSeKY+MMylWGpLThMTFkMjbCHKPEKlhQrKxSTp8eb5cIbdf6ros9rq5r+mKL
         pP55J2qJUM+494eU1DtBvztgc/HDviDVu1QDoBJbZdwFKJiYoT4cOJAmUhZwfMEELH0i
         a0Qb4gFp3h56O+z0E/qOTyHJvGo7nSqcEBE0+ttvD/Gfi7mMqz+CSQzKr+d/4XW6d8Lj
         AU8nINsMFkH/oi6G5HSAvZ3cMIqyz6547AvqNwuSabhico3cNXbUmEQ1X7gl6+OVzM01
         Fbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453510; x=1799058310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
        b=mrteaArTnjwS5BocU11aBhFk11VqQXL6U+j5xN0naZFbI4hG2GR8rd19rJhiwfoqTb
         rTdorfGLcnMBQ3cmH5e/F6HFfFNvbyCgkaVahb5xE6l04RxEKI7vUQgHE2BZTNUs6Lj5
         +zvutuJY0VdDL59hVi1L2oT00pBzVBzhv8tePtw4yvZcbztQx9Ug3iPyDC99RLClxCHK
         nKY49DoIQmJBPjy1zrGvWpkd2KOxwwGANYjG4IOkt9gWV7KzoQjKPkh/8QE1M50jlrtq
         uedO0cSkJ7D4AisUv8LWFD6mQ1PuCIipsfRWhRfB6URhDgDpPWg7nnd36N6jUdbr0xmv
         mnoA==
X-Forwarded-Encrypted: i=1; AL+hErHGzy83kLGgQJF1rkFUXDO2diIRxQyLxNTrql8aT5KsqtOuqkX+LSnekFfIuc+mp0KXLuQkRGmYrhiTZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHc1xg9JlnmCouJWDlMkHc+HjDUIFRfN0uwhWRpBHTQ3BYEwLjB
	qBbpNU3zQfn4fx5EiMzj/iZPeid67jE3/s+JsMFS50yzipDK4ZPKauJuuSJWkgg5NcFKyw==
X-Gm-Gg: AZFdTZfIOXoGrp4TElvI1HYQhamXg9w0BTHnH7BpXqheI2ndq6w4/kMaKOoA+L4qK/f
	WBnN+RkiUf18tM3Q2d9ppUgpnc82kr6gAyPGBf/e+aJDZ/GI4Jjc3N8gY18hjrzOfLdV6d9iufk
	VitwFqShdr+Aj070Kf+65UInvXRuf/Thxr0a055E4WD78BWVhyDIp0ahEy5pxcgF2Qwc/2EJd89
	NBIryWz+WKTM1/PgIAAeSmUZ9qxK5AwSPKy1mmQd9I3jRtltX+embUS0aVk2TTpp7OOaIcg9ml6
	3m/aH6/vriQRyH/iyNLKFx8eeTcP7zHzvYoDw7XbgvKQTMDnc1jD2ZCnUZ0HURTnO9LLwkRN46C
	LK4gxAeHVKleZT3kooNcj88T6M2rGP+egMvfMiuy05J7/Q1XfB9wJTS+l3l1iQicp+acXuCY/ZS
	h35PEm6h1cP1PSQmvzHoP9IQ3AeTd5RBij4T+sLUTYxC+k4sK/cALNNpU4pNHaMaaHPPigwn20n
	GqW+D0ywb/J8Uia1gmbzgBpLLxXpOvjoFmIE4v0Uxbbj9UhZjPNWuW681N8ZjKcSkdWZetCk3B8
	MzKig97gdFNUkEQOsL2EGKC66fWCNSBCmyqb1WKvYrZu/cTkf3MN+8uw4PM9HWXsBvsoDpzIp0e
	56P5w2Dr5JpVegVQMQ4jkACtCB8AN7hIL0A==
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr289710835e9.17.1798453509796;
        Mon, 28 Dec 2026 02:25:09 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:09 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Mon, 28 Dec 2026 12:25:02 +0200
Message-ID: <20261228102503.3804047-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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
 sound/soc/codecs/es8389.c | 44 +++++++++++++++++++++++----------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index c52aa111bfb4..13c749c6ab10 100644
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
@@ -1103,6 +1112,16 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
 	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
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
@@ -1134,22 +1153,7 @@ static const struct regmap_config es8389_regmap = {
 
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
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
-
-	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389_power_off(i2c_get_clientdata(i2c));
 }
 
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
@@ -1167,6 +1171,10 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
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

