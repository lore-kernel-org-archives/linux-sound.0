Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889712;
	b=d5fmP3cbLdH9fq/aCsTWL/DaR9+XuW3qFKJCvQOQ5Ftl/2uYrvjSZOydayUbKMXcfIyX
	 n3MBFJq1izqgzv0gZ4BponxS/Gpu9YOkZgZidvh5lQEFC9+oeVKRFpwseg5R6EocW4vfV
	 GPAvzr2faat1/3Gs57WKf8i/TqKQ0KOj9s3Yg1NNN3ZLEHItLawIcHXjaYGQz0dQ/wQlC
	 DwcJRjewzNxgj9et+j31bjaI6Bj2zfZ/ZEdizex0GwnALsa2V2nXUiyKe2/ta9tQ/IcWF
	 AcgguNLwLVvdkSvEHdQJ/4hfHO68aILzsHxW5fWHlMHRyx2PdDNuJ0S8rRHrTlN1D1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
	b=ztGiN41QElTPIBkgEGZiOXjrN2+ZukLiDxOu514IZCE4nbYn9b8FbzKG12vKoysCvlxW
	 hDGks9N7yteittx/XYLqBwcmsTTA/ZYCrQl1rBPLoWG+HJWrb67YTZMYLgBf0wp3niygV
	 Q9TR8cmpL4gnDA97QqEVkVcd3kaMtJ6TJx7eRMQV1u2D9bBqI822AJQCG65iUbs0TlxYR
	 pc3MvEosCiIUETts1jRBUARjEiqU4/FZ3KgM6vaoJtrp0TMwRGU6QV8VXwrMlnHEIQYmk
	 aZdc0C/YjBC218Q9O0zjGp1R70WGNubv6sROSqaLIL9WW0oFiHRhueA1b7ADJepcsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekIMWzm6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F73E606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F73E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekIMWzm6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21827235eec.0
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889711; x=1799494511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
        b=ekIMWzm6gkWmrVzL3S3ya0O8QqBLxqxdSdCJz5Z3hLO8VBo9WXn1YHz5bBecY2Khsw
         5KZZ2SjbTVzfN1oIdf0/UGQBp5mDHUNOo7Pv6l5+1IQ84j339WLhbnW4upKDqRg/BadZ
         pVI2D3wKgGpY83sCa9EcIJpze8Kk3G5CEzr06yIrBrlTlr8uI7r3Hcw9xLqZdCd6LAYQ
         Csxg5j8pTrtkFNLUQ1X+GuvzF3lGggbYr19adivHYbyfInEC1YC8Hg9P6s5AGJ5X9J7R
         VaKm3xn6Ef5Sly5vgDX0n/ZkFPsLcm1VW1YjHSkYyS7XibBa0V+pCS54oUc//axAj478
         TOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889711; x=1799494511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4moRpiMvZt+zHy5958LaEUJD+egMTKB8cOSPqNPIbX0=;
        b=nXd6gfA20AMFivYNUu8cM0WmJd5ehHPWlu+4FrSOj4rULyju6uwLSl0QrAPmaq7au2
         ZaU2yAO75buvh2XyAA+d/yiIXZrivxiovNuozK+TM9MRexN/bSqX9jFJcpkDxXpwT97c
         C4+QG/Y5fFYhejhp8yj6ucXHTUpa76v54qbc01ZiPh02ZAEAGKAWKDx0fs2RZO962Xrj
         jGlY2yTNHw0ezPJSbSu2W+wD1GltwJX2Fd7ZO2yIqTGvWZsjbdl+eSWpHTDutlZEKsAn
         AGwS3iKUqzFzeSwn1fL0Xl4xD968B8lCLXwO6Dev3zpiqiH37MTv1dvUB4rPOY0+M6p/
         Aj3g==
X-Forwarded-Encrypted: i=1; AL+hErGZOdYJHy416Nj3S8npJOXhfu4I7bIHMJr8OnM8VrfZkDbsixCiDaGN5aMZ/tHdcgKHB8piLKCsN591sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHunKtDp7jQiukJUgbh4B4ieDD1Kco4Y9+JOfHTteBrgQCXTgYR
	bYggPNTCcAEzRH5ePBg6wDzm8OMvqZXV8Fecc7awj88qUU75ieuSx/FX
X-Gm-Gg: AZFdTZctXQQDGgc+thxab4UaRkytturvZrDvf8M8XQJIrvxnVJfll1e9R62sWnvGCuM
	6AH/6oyH2COZ5RU7+qqG4woeJO1W3RCtzPukQ7XVoCElJMH0Ow+WconZQzzgppn0TEGtMdTucQc
	88IfdnUwMByntco+V8ecHcdri8+MDRECMRZc0qXGFfDNdquojYqkU3na9hUEH9P4QKO5eW2FInY
	6LIS02mbFAhL8vB7EBKcXqJDeyzVuAy806o5g1VL6gRKbua4w9Flcp+0mgnAcXxg0ywzjJfmvB2
	JI3t0O4VNaiIN1f8bhL4S8f6MN2ZyW3Q1cm2LEYdcGbkYwEJbkv5VOHecv0ReXhWgXRUAj+56ja
	Pn7T2N0nP5K3pHdtmEGGbpxQ8suJ+5zMjCzLWoaNxp+q3OooGpjwXEWSAsR1/5Qbt/2nQpN5XCw
	62AOgqAV3qGrQ67lhIOtv1OOanQlzhMO03kfPBEgU7uTfHlQJ31egE3vz5nzuYJMnlJDwK8rhif
	B4TOOLPdhwAb4PJwz3ri1izkqeqrGwraYRRQ7bFLj4lYWFGOlsDb0rnP6cktlndUnylR8v3RekW
	wkzn4oUI0iN0ttWxzgA94VFgFKnRk3RlH899tvBAkIUkiERD16s3oNOmKk4z7ftmJdi46pBZdem
	4bOiyu3UC4MsY/9W9Q15ir98voUS4KbgFIWB/Wr7Jlx3biyg27MA+Lp+Yfh65ohg=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr52113509eec.27.1798889711514;
        Sat, 02 Jan 2027 03:35:11 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:11 -0800 (PST)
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
Subject: [PATCH v2 3/5] ASoC: max98927: add the MAX98937 register layout
Date: Sat,  2 Jan 2027 08:34:52 -0300
Message-ID: <20270102113454.56170-4-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102113454.56170-1-mest2011mest@gmail.com>
References: <20270102113454.56170-1-mest2011mest@gmail.com>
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
 patch instead of a bool, add an I2C ID, and give the raw regmap a name
 and a list of readable registers]
Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 123 +++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/max98927.h |   2 +
 2 files changed, 122 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index e3a841a43..52241161a 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -811,6 +811,109 @@ static void max98927_slot_config(struct i2c_client *i2c,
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
+/* The MAX98937 addresses that max98937_xlate() returns */
+static bool max98937_raw_readable_register(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case 0x0001 ... 0x001f:
+	case 0x0023 ... 0x004d:
+	case 0x0051 ... 0x006d:
+	case 0x0073 ... 0x0078:
+	case 0x0500 ... 0x0501:
+	case MAX98937_REV_ID_REG:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static const struct regmap_config max98937_raw_regmap = {
+	.name             = "raw",
+	.reg_bits         = 16,
+	.val_bits         = 8,
+	.max_register     = MAX98937_REV_ID_REG,
+	.readable_reg     = max98937_raw_readable_register,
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
 
@@ -841,8 +944,19 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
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
@@ -870,7 +984,8 @@ static int max98927_i2c_probe(struct i2c_client *i2c)
 			"Failed to read: 0x%02X\n", MAX98927_R01FF_REV_ID);
 		return ret;
 	}
-	dev_info(&i2c->dev, "MAX98927 revisionID: 0x%02X\n", reg);
+	dev_info(&i2c->dev, "%s revisionID: 0x%02X\n",
+		 max98927->type == MAX98937 ? "MAX98937" : "MAX98927", reg);
 
 	/* voltage/current slot configuration */
 	max98927_slot_config(i2c, max98927);
@@ -895,6 +1010,7 @@ static void max98927_i2c_remove(struct i2c_client *i2c)
 
 static const struct i2c_device_id max98927_i2c_id[] = {
 	{ .name = "max98927", .driver_data = MAX98927 },
+	{ .name = "max98937", .driver_data = MAX98937 },
 	{ }
 };
 
@@ -903,6 +1019,7 @@ MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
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

