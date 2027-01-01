Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810877;
	b=mu0NC9rHSPSWnxyUt2LIaTWHhXfSbQX0ZNXrI3kVabe/GH7QsJ/XbUzv30A6HUngQjvV
	 vfvCc4Z/9iWtlugaZFK0pqYy7B1b52uBsj0NKtyzCOY4FsfxazihCJGLdRfr9E5r3YeN3
	 6O8HWpAEiRBhG+jEgnWKhfJEXxygAF3JaV9ojU+qL4KST89iSEPdqUb+EMt3hoF34MM/h
	 ZNX7pzu+CCeI8ve0dXCe/taL7z9D5rO9gKWUL+3z8xoT2HMAdY/hVRXaBCfvDy5KgU7uK
	 3TFMkwHNkXf5HREHPgpmUrca49PT8Np5Th9VshHO9PG1P4Ny92wCbKG1CVOQzwU+Ynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iY1C673JT8euqa+EawrhCXm/ZKVE8FCXtOUAGTKAyHM=;
	b=5oQN+d2KW7pPfJIfQEQnUiv/iKZJMRs7/visQ7V1cYZze7XP70NO8cZ2K9z51yn1InMa
	 e/V/AxpjTtpWLg0vA6V8dyIj5su62yGq4qZTef690nke20LADEfzvDl1lwZ1xdeAM3q93
	 fGPZsq6t11an8WsnpamgHStmYSQJmzMQILUFx1Nw6tC0nLT/DEeCvADQBYKnCrrwMQ8hT
	 5IiHjKQynuBlrXFx+fJaJVusYeVUus3mSTtMwWbt4D9bNHF55Yo9D/J7DqdiPeSLE6Bdx
	 /+DZCFuq7DGNGWmoXiWkBnRV3FtGbk+UwXk7N7OVHk9z9ixxZdI51dpST0T71BMpZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDFEYKeJ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2623606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2623606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDFEYKeJ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11691471c88.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810876; x=1799415676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY1C673JT8euqa+EawrhCXm/ZKVE8FCXtOUAGTKAyHM=;
        b=XDFEYKeJp+Z3FVE5eL4awzmzyT5WUYcO6+t8GL/pOPkZ/uwjRf3hPhLRqsf1YFqASR
         Wt3hGx1xhD8jUlzB3vbNj5MXaWNH/JQVdRpa1AEc4zJ1wvR8lUKlbfI27nvnehfMB7Ol
         yj0ve2UTiDTqo2perCJpARZbnSVjEPovRnHDtgCPa45IC5OYbOf8sv8HYiHO4x4Tm1oM
         NGT3rtV9m7ExE69pdQfa+AovvbdPmdDdIV/nrR3NV84NNUoQ1QAqt4nFwEGq6iRsUDix
         7Eg5H6+Frq1C+50WwJZRV8tEYTLDp2GUfJvufG8Z8LCc5pkidXUR29XVPk+jHu1PxUBX
         +9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810876; x=1799415676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY1C673JT8euqa+EawrhCXm/ZKVE8FCXtOUAGTKAyHM=;
        b=Qgngri/s+DhfjhFZ+jXNzV2ipPpFYazFyv6JL6jBYJjXaD90+nSWHneylxbjCaZar4
         C4jbYHu0i+G0sIoMvfjazYTFn6lsVCeuo9YrLZ+rUeLvWna+zW/7jhXq0f7U2qt2AEye
         tE3Pbaat5fHrXKhdyNp/6zFVPLpyBE1s2th07D8IsaCpF7tqEjY7Uhc9+HrSjkFMyrSv
         aJ9p9V/FCdd8EyeHnM7M3DHMT7bwgIiJlNWmYKC3DBvbaEc2E8MLbgUf8h2KrI/mv40I
         r63rEA5i7oRlSpgZudw+0epd+PV7nLNHMSdFflnr46/BH4kyCUPclaTZ9tyG0KSp+Q85
         56Ng==
X-Forwarded-Encrypted: i=1; AL+hErEU64eaqlk4XteDZztTQb0gq1h833LYY5jo8FAFhf1OqslzJz8y+IAzuYZjEe+wm1bFR4PYE4JA6JmBwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFh3WWZPpFiMCkVoFJyvBB4j2wibie323uAJcAVXom4GH1BpZc9
	vFqGtcSnV6ZdprlXJFTsQldY1ZzGfSFoTpxL5B2MzUq9e6vto3gAvce9
X-Gm-Gg: AZFdTZfEjttok2OFBMl+fq/03rnAOoNJTLmuWoqW1b/Y+hdP4Ui/3U4LXpgnPMBnsKp
	EcXBGTOexDQWEgPPxSHx5z5ViOEGADEgofTVRefVXDRqfcCI+8IXBD4N1Xn/qhpuXGAXYpYgOaI
	M82+AgzHjoeYom/vfUzQwb7agm6vg/WijIBxQipHoC2ngJBPjSEPv/P/cFwNNvSEyl8aG5HqIYQ
	4gH0U2agW7ZAiAKvn0nx4LiIWVIGrJBScjOuKZmbdI0uwTUpjeTC8UfFb+p5uTLIdv8bSutFnJ7
	owiKCNZwSQ65IC1feHZCtaW5cq3yft9bUr4b4TSW0AnTl+iR8wCX68SJsWhZLlKd+80RaOeVOI5
	4/VR7ZIMr8jpRgPZupkRDCDBchk70dC3ca9uqY6LAT4hJSZ61rXHtCqamhoRkS/i0BevUz2Ahvd
	VeAHIlk+QJd2cxp3FpgZd9RIms6bDf5KTr5QgJqk3dSUEdbuIP4gD9KUTDqe6CaxyQx8PNlti+J
	vNTYQVcxs3yUnuK8dceWU6pb56zwhIIQIYAV5iS5g0MOyiLj/2UoJtlzDE16EoPp9/BWQ/w6gZr
	LGDQoEneHXZXSrPTRx2h8PMAOcX6wIemUu1sKUqv+rfuF47Wh7H05ItlliLXBqwqaxB/ab9RUiJ
	JyCF5bT+8RG2fAK4h/sFfd5jFgiP7mUFrF9iGYX64BrRGBH3nqnOmnQFrUX3VpO0=
X-Received: by 2002:a05:701a:6956:10b0:1c2:ea20:e51 with SMTP id a92af1059eb24-1c9b8376324mr31150835c88.8.1798810875969;
        Fri, 01 Jan 2027 05:41:15 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:15 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 3/5] ASoC: max98927: add the MAX98937 register layout
Date: Fri,  1 Jan 2027 10:40:46 -0300
Message-ID: <20270101134048.59477-4-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

From: Franco Ortiz <franqitto@gmail.com>

The Redmi Note 7 unit this was written on carries a MAX98937
(revision 0x43) at 0x3a on blsp_i2c6 as its speaker amplifier. It has
the MAX98927's register contents at different addresses: three status
word registers are inserted at 0x20, the DRE control register is
gone, and global enable, soft reset and revision moved to 0x0500,
0x0501 and 0x0600.

Add a "maxim,max98937" compatible whose regmap translates the
MAX98927 addresses the driver uses. The address map comes from the
GPL-2.0 max98937 driver in Xiaomi's kernel source for this phone.

Tested on a Redmi Note 7: playback through Primary MI2S. Current and
voltage feedback (speaker protection) is not wired up yet.

Signed-off-by: Franco Ortiz <franqitto@gmail.com>
[Miguel: dropped the Assisted-by tag and the note about the binding,
 which an earlier patch adds; use the chip type from the previous
 patch instead of a bool, and add an I2C ID]
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 105 ++++++++++++++++++++++++++++++++++--
 sound/soc/codecs/max98927.h |   2 +
 2 files changed, 104 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index e3a841a43..03a7c5003 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -811,6 +811,91 @@ static void max98927_slot_config(struct i2c_client *i2c,
 		max98927->i_l_slot = 1;
 }
 
+/*
+ * MAX98937 is a close relative with the same register contents at different
+ * addresses: three status word registers are inserted at 0x20, the DRE
+ * control register is gone and the global enable, soft reset and revision
+ * registers moved to 0x0500, 0x0501 and 0x0600. The driver keeps using
+ * MAX98927 addresses and they are translated here.
+ */
+#define MAX98937_NO_REG		0xffff
+#define MAX98937_REV_ID_REG	0x0600
+
+static unsigned int max98937_xlate(unsigned int reg)
+{
+	switch (reg) {
+	case 0x0001 ... 0x001f:
+		return reg;
+	case 0x0020 ... 0x0028:
+		return reg + 3;
+	case 0x002b ... 0x002c:
+		return reg + 1;
+	case 0x002e ... 0x0038:
+		return reg;
+	case 0x003a ... 0x004e:
+		return reg - 1;
+	case 0x0051 ... 0x0055:
+		return reg;
+	case 0x005a ... 0x0061:
+		return reg - 4;
+	case 0x0072 ... 0x0081:
+		return reg - 0x14;
+	case 0x0082 ... 0x0087:
+		return reg - 0xf;
+	case MAX98927_R00FF_GLOBAL_SHDN:
+		return 0x0500;
+	case MAX98927_R0100_SOFT_RESET:
+		return 0x0501;
+	case MAX98927_R01FF_REV_ID:
+		return MAX98937_REV_ID_REG;
+	default:
+		return MAX98937_NO_REG;
+	}
+}
+
+static int max98937_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct max98927_priv *max98927 = context;
+	unsigned int xreg = max98937_xlate(reg);
+
+	if (xreg == MAX98937_NO_REG) {
+		*val = 0;
+		return 0;
+	}
+
+	return regmap_read(max98927->raw_regmap, xreg, val);
+}
+
+static int max98937_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct max98927_priv *max98927 = context;
+	unsigned int xreg = max98937_xlate(reg);
+
+	if (xreg == MAX98937_NO_REG)
+		return 0;
+
+	return regmap_write(max98927->raw_regmap, xreg, val);
+}
+
+static const struct regmap_config max98937_raw_regmap = {
+	.reg_bits         = 16,
+	.val_bits         = 8,
+	.max_register     = MAX98937_REV_ID_REG,
+	.cache_type       = REGCACHE_NONE,
+};
+
+/* No register defaults: the reset values are read from the chip. */
+static const struct regmap_config max98937_regmap = {
+	.reg_bits         = 16,
+	.val_bits         = 8,
+	.max_register     = MAX98927_R01FF_REV_ID,
+	.readable_reg	  = max98927_readable_register,
+	.volatile_reg	  = max98927_volatile_reg,
+	.reg_read	  = max98937_reg_read,
+	.reg_write	  = max98937_reg_write,
+	.cache_type       = REGCACHE_RBTREE,
+};
+
 static int max98927_i2c_probe(struct i2c_client *i2c)
 {
 
@@ -841,8 +926,19 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 	}
 
 	/* regmap initialization */
-	max98927->regmap
-		= devm_regmap_init_i2c(i2c, &max98927_regmap);
+	if (max98927->type == MAX98937) {
+		max98927->raw_regmap =
+			devm_regmap_init_i2c(i2c, &max98937_raw_regmap);
+		if (IS_ERR(max98927->raw_regmap))
+			return dev_err_probe(&i2c->dev,
+					     PTR_ERR(max98927->raw_regmap),
+					     "Failed to allocate raw regmap\n");
+		max98927->regmap = devm_regmap_init(&i2c->dev, NULL, max98927,
+						    &max98937_regmap);
+	} else {
+		max98927->regmap
+			= devm_regmap_init_i2c(i2c, &max98927_regmap);
+	}
 	if (IS_ERR(max98927->regmap)) {
 		ret = PTR_ERR(max98927->regmap);
 		dev_err(&i2c->dev,
@@ -870,7 +966,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 			"Failed to read: 0x%02X\n", MAX98927_R01FF_REV_ID);
 		return ret;
 	}
-	dev_info(&i2c->dev, "MAX98927 revisionID: 0x%02X\n", reg);
+	dev_info(&i2c->dev, "%s revisionID: 0x%02X\n",
+		 max98927->type == MAX98937 ? "MAX98937" : "MAX98927", reg);
 
 	/* voltage/current slot configuration */
 	max98927_slot_config(i2c, max98927);
@@ -895,6 +992,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 
 static const struct i2c_device_id max98927_i2c_id[] = {
 	{ .name = "max98927", .driver_data = MAX98927 },
+	{ .name = "max98937", .driver_data = MAX98937 },
 	{ }
 };
 
@@ -903,6 +1001,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
 	{ .compatible = "maxim,max98927", .data = (void *)MAX98927 },
+	{ .compatible = "maxim,max98937", .data = (void *)MAX98937 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
diff --git a/sound/soc/codecs/max98927.h b/sound/soc/codecs/max98927.h
index ca0f9d9f0..aaf1413df 100644
--- a/sound/soc/codecs/max98927.h
+++ b/sound/soc/codecs/max98927.h
@@ -253,10 +253,12 @@
 
 enum max98927_type {
 	MAX98927 = 1,
+	MAX98937,
 };
 
 struct max98927_priv {
 	struct regmap *regmap;
+	struct regmap *raw_regmap;
 	enum max98927_type type;
 	struct snd_soc_component *component;
 	struct max98927_pdata *pdata;
-- 
2.43.0

