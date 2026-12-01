Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113477;
	b=WXcm8Q83lDzSEoGBwIQYF0BptwopARIDiD5G9NLInF2BfVn1Jm1w1ElM2BSO+/bLznT2
	 tSsFsJ1VP8c74Rml1WZwXGM3fUEXYJmC++lzsbSLbbk2uW0ADFK6lOl1Optcx39tGWEuH
	 bb6ZMwu+IcCSC8AGDKUmlk8qWsXyqxdb/vvOBcba8aFrgkeEviYU2oqjmQnP58b6/bUr8
	 qkXOGkHKA7OXg2rqFujdIc9he/ClQc8ZT4uoQFrPg2CRBv5Ai0YipMmsCeCw+X6E5sTFt
	 Wis/ULvMwuHben+JWFMgauFUUS700qy3wTA4kG9K8N2c/wnNNOk2V9HMcOx9NEZ/ghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=526ghQUAJBzOvG7QtpFk3nIfwOvjGCEKjnsBi9DDNuM=;
	b=e4E0INok17+v2YNg1cDkFjgkIooqmO39mAP523cCclXXnGu8MrmMhZDUgQ6vXTwRYuiZ
	 /BtWWOAQwuuzX0JLJQDH/PqaGo+I86ATz+DMHXmqlNq6HwV47Uc+LZkzMxp2OLk3NIi68
	 qKtyelvlF19gIFlbO1nAZn4bVp6X2JbqdX4eMDqZCtCEhC3xup21Dyh2VONX7IFjd2aPO
	 BDzlNHnHk4Ygu96hmEOU8ZdrIFH+3ArqyHTxZsfXNWORa8caA2JwIT0KrhIEZU+FgzKuH
	 q/6GoBd4R0UnOGWFzW5onPiZ4OV2hTRAlmsQ1vPM+y+FO/Y4dtkTkHqU6kOjrG6DHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FbK7kzQv;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E5A606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 08:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FbK7kzQv
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5870249f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 00:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796113476; x=1796718276; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=526ghQUAJBzOvG7QtpFk3nIfwOvjGCEKjnsBi9DDNuM=;
        b=FbK7kzQvEi95iAZD00nPtmuFLVlcZi056JU6DkhGHzFpZYjJX2VhYB/i9R5XG1iEJi
         XyoT6WXllItxVfJ2D/9Ey8sA+bTF5YT4TrHdW8leRanmWR5I40uhoGfHz4gW8VMxRvAn
         WMLh/aiwboQW8dzOjZK+UKWoRqu8Zf8b0zT68IlIisIAy/rVDprS/BzuVCW5mOzcAsjE
         7GurWm4OibpctlOjvw4bPY618fgPYNauYD4diXGIwzdzyrGyjiqwnDOSrKTKBibK3kIB
         Yg7cH0RqlJUmzYC4hACQFlS5Fe5yzHTxgkGdiaW3h543PqNPh7PJtEKPMryQMFQLhPn6
         feqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113476; x=1796718276;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=526ghQUAJBzOvG7QtpFk3nIfwOvjGCEKjnsBi9DDNuM=;
        b=2HLoaQHgmfS/4USigpjYvUFUT64kzFVYzoXWldHOOOTuFd8zDFkO4cpgjNLjshTcTB
         DQjmzxqsfNTjnvtTgGM218UnhIQKXOQrwUb3rJ/RnPyiSnF9DPwSk+32mbJob3hJTaUO
         WvegAG6YvrUc1O+r7Fxd1e+c84XioW1laUFRPpG4mfVEzt3NnZz5UwOPLMhasDSIoz+H
         9jQL0p+5D1SJQlfXOjVAlEm2WPh8nSSp7tUCchmG7p8k5tG/QAu27n7g3XSKWtO2xtI9
         wJ/NKMAMz9ivatOngfDVgAVYJ87NB1RuKm4t8IxjMHg7t9nHHKBuh+kxQ5RhK98z7xrF
         AOHg==
X-Gm-Message-State: APuU4Z8zwln3TRs/fhHIu5KAk+LAqb3yLxpUlX//i+TqGgQyQMoO+XWu
	2scsuuJt7zBNICY8Cm4P5cEMcdHal1WZzBhCl5LZumLFpWRYxEtVMTPDp7XQyzbV9gQNo2Iutce
	WpLLBxrU=
X-Gm-Gg: AZFdTZf+Xqeff0+1+NHxVXyr7FAoKkD5zR/lNbM2z5gorcYIZA+aUhBSAxCCEeN8KVy
	Kt/DXxfNEj8Xo1TuR8Un3akIKTc2BMpa/Q9ty3uU87T9nXzfo34yKulSUBzlmI77r7Gls+CWiCn
	1W9IDU1lj8qOWUpV/86Bm9xJdRYflvgnM0o0JS4yobMVKLtoabhyJpKIedY8QlHccU95BU6lSBk
	EunJECyOcE+JFvhQv0sb4gQXQI8qFA6qpZ0e1m9wfVxS0fACpKZxTGI7iIBM9zJ0oNa4HC0CRpn
	dy6FgwYDriBH/y+CPgSqXF+A/tDnOZ/kvRRye3Nz784jaCg0gVsH0MM2YimxdbxrIi3prG/mzji
	t20Iuh7TDGQob4wNKCSoSdcvQnxRSzz7F4MAYfwZjP+gNtT7R2zzb5kHdBMbE5xIPK5gKhWJlNU
	Nmk7Ezi+ZozeG3DhhbNRpX/+7T8pST1js3tyHDIVk1EE55SbHxXLsBygy5yKMlo/demVbBojHlz
	/LehDCmfcI5GoJ6/MDsm7aBoPL7X2GehgXabmnUiwiPsrg8oBvcC/aVZ2Da08S7hEv0PU0uyMh2
	bUAGsUpwRp4h3MLzAvIA04MtBIkDSnJTseLwt9/DM2dNSw3+i2TdXm80AL/gsDTO0bN+uDbyaYq
	Vhk1uvAqd6g==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr67196514f8f.45.1796113475774;
        Tue, 01 Dec 2026 00:24:35 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2006098f8f.32.2026.12.01.00.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:24:35 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 01 Dec 2026 12:24:31 +0400
Subject: [PATCH] ASoC: codecs: nau8822: add support for speaker gain boost
 setting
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
Message-Id: <20261201-nau8822-gain-boost-v1-1-963846584511@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7WETYtQr4I6JMGl7pBUMSAkx
 N0JdHzD/xuYZBWDZ7VBlkVNUyygWwXh4+IoqEMxcM0tcU0Y3dx1zDg6jehTsgnbxos8KAx3R1D
 CX5a3rte0f/1ts/9KmM4T7PsBv9S73HYAAAA=
X-Change-ID: 20261201-nau8822-gain-boost-63bee51cd4a1
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3265; i=alchark@flipper.net;
 h=from:subject:message-id; bh=hs51xJmI5W9jL0SKJKUjGxeKGSAlLWSJOgXbjjkrVhs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTztbhYlh6TqXJN8/vz2ebFl/OL3jO/XsyV3K1VtMx1u
 8mDjtvNHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1PzZGhuXuP594Ln9eH+VRuP71tdSjR0NLhBjak98WPz8uLcNxej8jw8mNDyJ
 UKjezpJzaE+EUPtu1a+pxhvUCm7tzmKwYLyhMYwQA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The speaker amplifier can be supplied by a higher voltage than the rest of
the codec, namely up to 5V.

When the speaker supply voltage is above 3.6V, the speaker gain boost
setting should be enabled to prevent distortion on speaker and AUX pins.

Enable gain boost setting based on the reading of the VDDSPK supply
regulator's voltage.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 sound/soc/codecs/nau8822.c | 19 ++++++++++++++++++-
 sound/soc/codecs/nau8822.h | 17 ++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
index 17b8ee0ab22c..1e90e00c99f2 100644
--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -10,6 +10,7 @@
 //
 // Based on WM8974.c
 
+#include "linux/regulator/consumer.h"
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
@@ -1189,7 +1190,7 @@ static int nau8822_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
 	struct nau8822 *nau8822 = dev_get_platdata(dev);
-	int ret, i;
+	int ret, i, vddspk;
 
 	if (!nau8822) {
 		nau8822 = devm_kzalloc_obj(dev, *nau8822);
@@ -1210,6 +1211,11 @@ static int nau8822_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get regulators\n");
 
+	vddspk = regulator_get_voltage(nau8822->supplies[SUPPLY_VDDSPK].consumer);
+	if (vddspk < 0 && vddspk != -ENODEV)
+		return dev_err_probe(dev, vddspk,
+				     "Failed to get VDDSPK voltage\n");
+
 	nau8822->regmap = devm_regmap_init_i2c(i2c, &nau8822_regmap_config);
 	if (IS_ERR(nau8822->regmap)) {
 		ret = PTR_ERR(nau8822->regmap);
@@ -1231,6 +1237,17 @@ static int nau8822_i2c_probe(struct i2c_client *i2c)
 		goto err_reg;
 	}
 
+	if (vddspk > 3600000) {
+		ret = regmap_update_bits(nau8822->regmap,
+					 NAU8822_REG_OUTPUT_CONTROL,
+					 NAU8822_SPKBST |
+					 NAU8822_AUX2BST |
+					 NAU8822_AUX1BST, 0x7);
+		if (ret != 0)
+			return dev_err_probe(dev, ret,
+				"Failed to update gain boost control\n");
+	}
+
 	ret = devm_snd_soc_register_component(dev, &soc_component_dev_nau8822,
 						&nau8822_dai, 1);
 	if (ret != 0) {
diff --git a/sound/soc/codecs/nau8822.h b/sound/soc/codecs/nau8822.h
index 24799c7b5931..cefc2c3feca2 100644
--- a/sound/soc/codecs/nau8822.h
+++ b/sound/soc/codecs/nau8822.h
@@ -196,6 +196,15 @@
 
 #define NAU8822_RAUXSMUT			0x01
 
+/* NAU8822_REG_OUTPUT_CONTROL (0x31) */
+#define NAU8822_AOUTIMP				(1 << 0)
+#define NAU8822_TSEN				(1 << 1)
+#define NAU8822_SPKBST				(1 << 2)
+#define NAU8822_AUX2BST				(1 << 3)
+#define NAU8822_AUX1BST				(1 << 4)
+#define NAU8822_RDACLMX				(1 << 5)
+#define NAU8822_LDACLMX				(1 << 6)
+
 /* System Clock Source */
 enum {
 	NAU8822_CLK_MCLK,
@@ -211,7 +220,13 @@ struct nau8822_pll {
 	int freq_out;
 };
 
-#define NAU8822_NUM_SUPPLIES	4
+enum {
+	SUPPLY_VDDA = 0,
+	SUPPLY_VDDB,
+	SUPPLY_VDDC,
+	SUPPLY_VDDSPK,
+	NAU8822_NUM_SUPPLIES
+};
 
 /* Codec Private Data */
 struct nau8822 {

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-nau8822-gain-boost-63bee51cd4a1

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

