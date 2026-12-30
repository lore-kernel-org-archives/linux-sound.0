Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.6.210.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615121;
	b=LvFrbpvkRqMyLrO7ZEyA+ugIgj91pJ6kunU7fdKKgdcZPk2IPt7re3Pa4Mi2MNvIWIXF
	 Cp7D9ytHcnDIGNm+vxB8U4/NUoizzEkzcO6LOlrXVksBHqS/sSb2eTfeJdL89o8TO0Kf6
	 Cpue7bAyURZYaKWsGmpKZN3iyQCduNIFvfiO5TUA3SkfK9zi/E+JCC+Ril/yA5erB9HIc
	 wViB0PbT/Fk51UAuEaPmL+SX5OhbBFiQyeLC+FIgmwiI6QJXWaRO+BcU0Xn2dOTmMav+c
	 6MeyYP6OGfG6e1siFNYYSVpm6QEadyl0UsQ7gecIDijU30pXqZ5B0BeJU4/Po7i4U6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615121;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=P0ALQnRqauHkCZZ3gr4jXRKWEpOQeuqPfgor1PVjsxQ=;
	b=dmhzjQ40hOg+U7Pdr5Nb2ld9HyKsLuj4DJEoAlSDSKY4TdfqsW3N1L6e+nuB+t2GexWb
	 VSeEKUcsaJYTSGt+obwlNm6/Tz3NPNoaB8LwveejaXyLMMWnIBz9rrrDGT8QBPOvuPkJm
	 eMA+QIDK7+Qe9rIaVJKXfGfkiJ1zNkfRR08HNBYLFMt+F6KsO/K18cteK0CZbMVa/XyT/
	 zz+Bde+xpc9X6fyRoTvhxHPFfDOOPBxd6BB76dUrnOQPoqzYOci43W5lB4hWvkGV82EC+
	 STqJ6iAagZ87q9EdOIHncwwkJt/nlw6of0hEb75Sq5PIQ1U9vlWVSoAhtBaA1MGvq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=183.6.210.28
Received: from smtp-hn-210.28.sina.net (smtp-hn-210.28.sina.net [183.6.210.28])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1EC606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 07:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO zy-virtual-machine.localdomain)([58.38.107.94])
	by sina.net (10.34.252.24) with ESMTP
	id 6B34B03C000033EE; Wed, 30 Dec 2026 15:18:23 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: D6D9CC7440A74D6DB90AC806FEE73CEA
X-SMAIL-UIID: D6D9CC7440A74D6DB90AC806FEE73CEA-20261230-151824
From: Zhang Yi <zhangyi@everest-semi.com>
To: linux-sound@vger.kernel.org,
	broonie@kernel.org
Cc: tiwai@suse.com,
	Zhang Yi <zhangyi@everest-semi.com>
Subject: [PATCH] ASoC: es9356: Add support for inverted jack-detect polarity
Date: Wed, 30 Dec 2026 15:18:17 +0800
Message-Id: <20261230071817.4069-1-zhangyi@everest-semi.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Some platforms wire the ES9356 jack-detect pin with inverted polarity,
i.e. a headset is detected when JD is low. Add support for describing
this with the optional "everest,jack-detect-inverted" device property.

When the property is present, set ES9356_HP_TYPE_JD_INV while
programming ES9356_HP_TYPE so that jack detection reports the correct
state.

Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
---
 sound/soc/codecs/es9356.c | 8 +++++++-
 sound/soc/codecs/es9356.h | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es9356.c b/sound/soc/codecs/es9356.c
index b2d54ffd5e73..f93717a36d81 100644
--- a/sound/soc/codecs/es9356.c
+++ b/sound/soc/codecs/es9356.c
@@ -8,6 +8,7 @@
 
 #include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/property.h>
 #include <linux/dmi.h>
 #include <linux/module.h>
 #include <linux/soundwire/sdw.h>
@@ -57,6 +58,7 @@ struct  es9356_sdw_priv {
 	bool hw_init;
 	bool first_hw_init;
 	int jack_type;
+	bool jd_inverted;
 	bool disable_irq;
 
 	struct delayed_work interrupt_handle_work;
@@ -847,7 +849,8 @@ static int es9356_register_init(struct es9356_sdw_priv *es9356)
 	    dmi_match(DMI_BOARD_NAME, "WUJIE Series-U4GPLNAV"))
 		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08 | BIT(4));
 	else
-		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08);
+		regmap_write(es9356->regmap, ES9356_HP_TYPE, 0x08 |
+		     (es9356->jd_inverted ? ES9356_HP_TYPE_JD_INV : 0));
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE, 0x31);
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE_WINSIZE, 0x3D);
 	regmap_write(es9356->regmap, ES9356_DAC_AUTOMUTE_RESULT1, 0x80);
@@ -880,6 +883,9 @@ static int es9356_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	struct es9356_sdw_priv *es9356 = dev_get_drvdata(&slave->dev);
 	int ret = 0;
 
+	es9356->jd_inverted = device_property_read_bool(&slave->dev,
+							"everest,jack-detect-inverted");
+
 	if (es9356->hw_init)
 		return 0;
 
diff --git a/sound/soc/codecs/es9356.h b/sound/soc/codecs/es9356.h
index c147ecdd893f..12dd2d553f7b 100644
--- a/sound/soc/codecs/es9356.h
+++ b/sound/soc/codecs/es9356.h
@@ -173,6 +173,9 @@
 #define CH_R	0x02
 #define MBQ	0x2000
 
+/*ES9356 HP TYPE*/
+#define ES9356_HP_TYPE_JD_INV                   0x10
+
 /* ES9356 HID*/
 #define ES9356_BUF_ADDR_HID     0x44000000
 #define ES9356_HID_BYTE2        0x44000001
-- 
2.17.1

