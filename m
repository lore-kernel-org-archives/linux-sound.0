Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993551;
	b=dRKzRfJS8fMLKU0A+zFQNYZNvwg4/WR3ipspqbcIRhYa97MWsoXj5MJ2TlJKhC1/Wj9T
	 uHbYnXL6Vm3zv+ZppFp43INBZwF6eFaOHg8s6lpZ4WdSki/ihvmSzMF1XQ2TRBxiy7Xnn
	 sn+EjLo6cEDhrpQz8tyGQDTeAWRpYCYIoqkCC5LPD+3qIgp4trycwxHOoPeqN3Ny6x5Ew
	 jwMRkqoEzqF4XTnqOl8g22UMN4GIDJh/mxcVedUEUCpUXn9B3FuTx4ShCz14tnSeDjLra
	 hV87aDWjyodwvKCQT/99pdKShO7fhGAPcNw0fWhtOPES4/PgpPgsWq9AAfw8tCUS4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AaHjwpqzD4GNHT5FK9tM4Z5/TWdQttVPKkFiLUgSyx0=;
	b=lL8qgLVcDC/enBr+YOWTAsp59JrDWiuSLDUJYq51Q3WXmSbHwsKG0PC3YVRkpG15EVTR
	 7q4NDfryJT9kEhE9ZIwf/C9Ok+C1zyYXNh/1dJ0McziXVttTWv8r4TiQZSGdE5EdJROpj
	 4kiYYtQ8EkiigjwfH7MNuq8L8qCwap03zZfCAFpoO8zXxbJj5V58yD1bd4Zt7jmwafpch
	 2bUC9ORGRCpOeSQ+WMqugfswWjEOyNHISvbxzmoMYkdDp2QwT7ImtYh2KAHOsrgY/OlB4
	 IWJDTL3pbSE1MVEnz7+xEdjJO4Sna1pZU1EhsKWd2/MUQa6qEf/F4lAqESt1emSGZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdOD1MCP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBA9606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdOD1MCP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso835963f8f.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 18:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993549; x=1798598349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaHjwpqzD4GNHT5FK9tM4Z5/TWdQttVPKkFiLUgSyx0=;
        b=YdOD1MCP0fUeH02a/51JhkdEvUu4VpcvRumR5BosyHJZadhx+3q9ESKyZ2ITPx2rWE
         SufXT90iviii4XZXwhcvBmwbBwT6tVwpdvEhHEzCjwxoEF6sRa+scKawP2XNstOR2PG0
         k5CVM1VE6ovbeoOnTj9Iw/R9+oeOseHVDMY1vJHsUX/5m+OQt1ayZRHfK4dOKrzTm4vV
         CMuzxbyDse/92hZCePhn3CgxEHL2tD5cNUEoBG4hFYcMmmI/V48MRLamEm+uZOnJOzUD
         Ir3N05jGMLNA3eCqop+XZmaO3dEsg+O5L94rGsOAybzfmyqdYBjP/f2yM9WP1JLlQnjo
         DjoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993549; x=1798598349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaHjwpqzD4GNHT5FK9tM4Z5/TWdQttVPKkFiLUgSyx0=;
        b=L4Fk9cAeEczKXNq+UVRhpaQUQboFMJ0XCW9SAvvTZwhSN8GR1MzWMlprBUdHd+CYBJ
         f+IKP1RvqYMfIfIBKUvWSn4Syex8LJEUel2dFipmqOvQ96lH80o6muI+TeS9VYJikuRs
         cEaBxLenbrKMc2SVzT/t8DB6njqCTtORFTdo6CvlnW+7EJQwIUSMe+Vdg1Y2hOw+4WgX
         noLZXwFbDtJkwdERcc/T8bUgeMfxl4VQ4seHQHtptn9UxZXLADV0vU6sB2YFEJAVYdzL
         +2RBeUSqXn/q3a/61brmy52bPxcVmUQ9C2v5CH3n3sNqH3smFogRGUNLJa68WLhCfHET
         On8A==
X-Forwarded-Encrypted: i=1; AL+hErFx5ooeTI9kzUXlhuzf2575L+2VdIzVxsNgxrDsQsk6cf8QnyityGEfKf1Vkacp2SwBit/FTOn94t4Ilw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQDLjEdOjtUE4FSUiCN2R9ohS7nt3AN/X4OdKFREHpVNwieYPw
	L5n6ra2SOlx1jCvA/JdlcRg7lExyqEnlpW1/STAgGCOrF8zIqbzJIq70
X-Gm-Gg: AZFdTZf9hRVTE7iBq0MBwR76mFeOhYbYkGpE2NIKU1w7urpbbCdXT6VZIXhH6704L01
	n4zVlMzcJT39irseK8Or8KF/ebCK2wWkYH5LG3XVMHl2dFJW7sXuiyD6dlmTYk0kZWPLS2cYOmf
	lDsKPLZeOSWF4bcE8hHloSqjWOgigFH6dqhenAvSyc7+jjpLf1+ym8b7tHUBCxpxg9cUm6cmEWf
	u8WasqAmtMsVKynwqOvEsx593aX4jRiYkprzZWwkXW5ZSYAFtx7Lq4syRjyV5cd46OU3YyQffBo
	OABoxensk+uis+yP1TqX+hsC2uJbCLUJgZ/pHHEtcmeVZWH3x978OmBJbODcbD3JfHuDdPUSViy
	Nm1W35738UDv+4XdEyG1oWslKleZNJY+MndHIuqYYayfpJOPfpEyVGfjZb8mo+IUXIS+h/f7VkG
	EdacD3XpxyI84wIICVU6q6mP5HPBaebqd/LGmcRpbEngwQKG6YudaaDNy+aEPe5MgXMCuOMH//W
	gYAp6slJNoOWRnaXmkppNYamXAq3hyV/9bPLN44CgA+Vw4ncbAIlCalevrOyNSxE5F7K8rhJ0ph
	oBb+tXiXN5kia/uk8zzjidaDgo0RqjyYkoDqjzaGiymQB4eqTRcNu4xvlZ/s2zvohCjl77lph0s
	j/iSnx4Ls71nkk33YBdhigXtmLDJ3U9Dt5IA=
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr72741945e9.26.1797993549135;
        Tue, 22 Dec 2026 18:39:09 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:6d02:8ddc:e96a:9155:e51d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm107182315e9.0.2026.12.22.18.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:39:08 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com
Subject: [PATCH 1/4] ASoC: ts3a227e: Check accessory reads before reporting jack state
Date: Wed, 23 Dec 2026 03:38:38 +0100
Message-ID: <20261223023842.1652671-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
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

Both probe and the interrupt handler pass an uninitialized value
to the jack state helper if reading the accessory register fails.
An interrupt read already acknowledged the accessory change, so
a second interrupt for that change is not guaranteed.

Fail probe if the initial read fails. In the interrupt handler,
retry the non-destructive status read once. If it still fails,
keep the previous accessory type, release held keys and discard
key bits from the uncertain transition. Ignore button events
without a microphone. Report a known accessory change even when
the separate key interrupt read fails.

The read failures were injected in a register model.

OpenAI Codex helped inspect the driver, implement the change,
write the changelog and run the tests.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Fixes: 8e3e36e87c9e ("ASoC: ts3a227e: Check and report jack status at probe")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 38 +++++++++++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index dfd16ac..509fe43 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -169,6 +169,19 @@ static void ts3a227e_jack_report(struct ts3a227e *ts3a227e)
 	snd_soc_jack_report(ts3a227e->jack, report, TS3A227E_JACK_MASK);
 }
 
+/* Only retry non-destructive reads after acknowledging a jack interrupt. */
+static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
+			       unsigned int *val)
+{
+	int ret;
+
+	ret = regmap_read(ts->regmap, reg, val);
+	if (ret)
+		ret = regmap_read(ts->regmap, reg, val);
+
+	return ret;
+}
+
 static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
 {
 	bool plugged, mic_present;
@@ -195,6 +208,7 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	struct ts3a227e *ts3a227e = (struct ts3a227e *)data;
 	struct regmap *regmap = ts3a227e->regmap;
 	unsigned int int_reg, kp_int_reg, acc_reg, i;
+	bool status_valid = true;
 	struct device *dev = ts3a227e->dev;
 	int ret;
 
@@ -206,17 +220,31 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	}
 
 	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
-		regmap_read(regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
-		ts3a227e_new_jack_state(ts3a227e, acc_reg);
+		ret = ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
+					  &acc_reg);
+		if (ret) {
+			dev_err(dev, "failed to read accessory status: %d\n", ret);
+			/* Release stale buttons without guessing the jack type. */
+			ts3a227e->buttons_held = 0;
+			status_valid = false;
+		} else {
+			ts3a227e_new_jack_state(ts3a227e, acc_reg);
+		}
 	}
 
 	/* Report any key events. */
 	ret = regmap_read(regmap, TS3A227E_REG_KP_INTERRUPT, &kp_int_reg);
 	if (ret) {
 		dev_err(dev, "failed to clear key interrupt ret=%d\n", ret);
-		return IRQ_NONE;
+		if (!(int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)))
+			return IRQ_NONE;
+		/* Still report the accessory change. */
+		kp_int_reg = 0;
 	}
 
+	if (!status_valid || !ts3a227e->mic_present)
+		kp_int_reg = 0;
+
 	for (i = 0; i < TS3A227E_NUM_BUTTONS; i++) {
 		if (kp_int_reg & PRESS_MASK(i))
 			ts3a227e->buttons_held |= (1 << i);
@@ -391,7 +419,9 @@ static int ts3a227e_i2c_probe(struct i2c_client *i2c)
 			   ADC_COMPLETE_INT_DISABLE);
 
 	/* Read jack status because chip might not trigger interrupt at boot. */
-	regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	ret = regmap_read(ts3a227e->regmap, TS3A227E_REG_ACCESSORY_STATUS, &acc_reg);
+	if (ret)
+		return ret;
 	ts3a227e_new_jack_state(ts3a227e, acc_reg);
 	ts3a227e_jack_report(ts3a227e);
 
