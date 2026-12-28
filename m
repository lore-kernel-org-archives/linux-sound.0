Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456533;
	b=YKXKfXeHGrxeOCCcI+1BV9YF75y84kxNWze5skxzk3WaoC4glKVWSVf6tvARXXP2cS+r
	 XJKAQxZjimEl6T5XvMTe2IG1VzGi+Jltkpg2eyfbs//WNhQYLyAmkz9NXE4cr+LrMlWwt
	 lBNURmgUltHi6wttjlkqD//WZzL4oSw57ne7+f3NB0b+zL5DYQ0HyIVAMQTyn/gr36oYu
	 OMqDUIWs5SMT1sV2LB3wEXMY8kLqM3hQkAXpZ/Q+YkaIT+O02Ui0gm1+XWpeInscILxDT
	 0uKKck5DXlgTIQOH6Lu6Ykx2Tno/VzN1aJsTvgG0vPnitxGUmsm9pZUdydlYa3SAs8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p96ieaZ+HrGqlcfLBkRds3ZUWchOBr/SxRw69J6YtOY=;
	b=GWLRZdKJ1nMD+gAaEEHuXE/ZxuQWYO8dGU6R+mRueYtyEb9m+9qSLDlVTJz14pGvH6lu
	 lfFGJVbTR6f95ehtq1VnCbTxCbGxcK2V7cV1Y7CLlI7wBmoKGB1Gwcs+I7ilh//oCZt9H
	 Aq980MDA3uVRPMTO2glduCX6RhS2aBbtKEslp0x2SyfoaY9CWYueP+zA6PgzsrzSQI2Jd
	 aPTc2EkY/RHYyWd1Ssu7e52vsKN28oQg9VOjzJ//ojQwBdcsSlaN14/9xGYD1psb1xaz8
	 8kACjtiJTHDDDLJ4/zzo7ZAFtzzF0tQWL70xu1+fzb7GUTYHhouaZRP8UQDonk0/kFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K2S/ev7F";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7030606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7030606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2S/ev7F
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f596345d15so26321475ad.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456532; x=1799061332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p96ieaZ+HrGqlcfLBkRds3ZUWchOBr/SxRw69J6YtOY=;
        b=K2S/ev7FRGFl2FaaXZNaif448CeApcva3G9GNhnwCAzNeHdtAGoKDT1ABKFrIf72aU
         rYzhmalfp+eOoeSGtSNuFySqdyNwTU7R6AyKYoeamEk+t243uwrLA0JNL54YWS7SUmlb
         KxUVbNhTqSK07KxtZpEa1QUQ0AwEGJF3DHVLBcaWQJvZNK0lFK2pmpMcWOqmlHFAWQnC
         Fie9hBvppOIKhW7taxJyOnJ6jOXLto4h9ojpYj8vz3aC4YBmNqJ6QGb3oao3rjvizYH6
         QjsHI+f24Q3TJ2Fg20gJytlffmsZfea+MchHlNWQHyv+yhL0N7OMeuUZYfEVrowBJ3ty
         qO9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456532; x=1799061332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p96ieaZ+HrGqlcfLBkRds3ZUWchOBr/SxRw69J6YtOY=;
        b=z9lNx3GCOPY5hovD4NIJXskydUfOZQx5usXdsY2rg+fV8007GMelOYDUP5N3n3iWx0
         0kXHFCxo7Co4ZoMdAn/ENe8TaEf98bj06z1r7+lRr7UEUsKT1CnCclFRw2lZuSdmuCW8
         HOzQprdf9GVIV/V7mcNMKlNTGbJSCfztCBJdsutcNZTBsvaYjBHJ6AKlAyDKYq9wPay9
         LTw/4gT4IHMxun9qzOaszzOvQpTSfXoQUHTjEHgerqUZ/IULdQq0gHkzcVS950binNVS
         TgmFM2nLINLBkElczzJEvXCCwaBakSD5zwKTosUd3dqoMb4z+iilcXZaaoTab6giNi5S
         1caA==
X-Forwarded-Encrypted: i=1; AL+hErHglr75ij9mZWhNEvXpVEUYam/vjDFkJSjShbr8ItlkF+w6oDk66Is+iX38pPpOfU+IQlzvspcPfa9GIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhDcP67JmkOCrJVgQZXX9l3cHLxm9bAvRqLecFnEccVttp549G
	uW6heQ6hnpnMrxD1U2dTwHzY2plTRmEJGUv6WC74Kvnnex30QKYwOnay
X-Gm-Gg: AZFdTZdyjbneVor1FRxNVO/advunG42dltV6XAz+axiW+Y5tUo3SqO2nfrDdTSc0aJa
	SY/zjm0MGkkGbPMkcoPIopzkSrGUzfurucyGt1bbZmx6Dxkuo7gJKV1OGldu0LwdRB8QZCIN144
	AFZqm1wpyHoXdPnIxgA9pz+jNFqM7h6qhzPhoJD/4fXsweBR7nSPj2Cglq2N97lgzaMBs4puzoh
	XamQ1X3VCLfY3j9mx2G9qk1eU63PByRbSLpvPWop/q8uM4OF10FlLCNCKJXa3QFNBxNKEg+y1Ms
	LhaTFR8+y2gfikBq/mG9ntWwsE6vYoIylRWHXeD1YxQ8SAB5jn5Rll6iNWSP6uCgO19thdO1WSm
	vrPjNEFM+4m13rr0XesZfVKRz8mDsHpcqWYTthm87vCgLWay8cBnceSQ8DKnWbqOuseRv4M0f8+
	oVBj4228ejvVmD/LvNSvc6ESjyT6P8w+tIA4Kk79tGbYFLmdoLCRn69zNfMyCp/QMPsS0HBO7X/
	nqIoiN+x6ObuAs2ki1tZ2uRdg+H+k8w7hG1eEiskuexAIp2SngpzbR/72GuyODq8ZjRjuuWvKA3
	TC0+zxkyP+G/TokxxNGhINK39nj4xcdGEr+gBD2s0Q08+S+6ckwJQvScBveBlCtunJeEBaO5J38
	cP07bd9CvtBAZRyOwclA8wjbcyF/ciYpjUQxIV7oRwZ9f/eV3g+vcmcWG/EcTKo5erA==
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr175701885ad.3.1798456531884;
        Mon, 28 Dec 2026 03:15:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm131037545ad.43.2026.12.28.03.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:15:31 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-sound@vger.kernel.org,
	Romain Perier <romain.perier@collabora.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: codecs: es8328: Fix output volume range and scale for ES8388
Date: Mon, 28 Dec 2026 18:15:15 +0700
Message-ID: <20261228111515.153885-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

The driver uses the ES8328 output volume scale for both codecs, but
the datasheets describe different ones for LOUT1/ROUT1/LOUT2/ROUT2:

  ES8328 (Rev 1.0): -30 dB to +6 dB, 1 dB steps, maximum 0x24
  ES8388 (Rev 5.0): -45 dB to +4.5 dB, 1.5 dB steps, maximum 0x21

As a result, the dB values reported to userspace do not match the
ES8388 datasheet, and values above the documented maximum can be
written.

Register the output volume controls per codec variant, each with its
own maximum and TLV scale.

On the ES8388 the maximum control value changes from 0x24 to 0x21.

Fixes: 5f166156dbd4 ("ASoC: es8328-i2c: Add compatible for ES8388")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: 
Tested on ArmSOM Sige5 (RK3576) with ES8388 codec.
Playback and Output 1 Playback Volume control tested.
Output 2 Playback Volume control not verified.


 sound/soc/codecs/es8328.c | 40 +++++++++++++++++++++++++++++++--------
 sound/soc/codecs/es8328.h |  4 ++++
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 554e0bd94d91..5a0fd72bd00a 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -97,6 +97,7 @@ static const char * const adcpol_txt[] = {"Normal", "L Invert", "R Invert",
 static SOC_ENUM_SINGLE_DECL(adcpol,
 			    ES8328_ADCCONTROL6, 6, adcpol_txt);
 
+static const DECLARE_TLV_DB_SCALE(es8388_play_tlv, -4500, 150, 0);
 static const DECLARE_TLV_DB_SCALE(play_tlv, -3000, 100, 0);
 static const DECLARE_TLV_DB_SCALE(dac_adc_tlv, -9600, 50, 0);
 static const DECLARE_TLV_DB_SCALE(bypass_tlv, -1500, 300, 0);
@@ -198,18 +199,30 @@ static const struct snd_kcontrol_new es8328_snd_controls[] = {
 			ES8328_LDACVOL, ES8328_RDACVOL,
 			0, ES8328_DACVOL_MAX, 1, dac_adc_tlv),
 
-	SOC_DOUBLE_R_TLV("Output 1 Playback Volume",
-			ES8328_LOUT1VOL, ES8328_ROUT1VOL,
-			0, ES8328_OUT1VOL_MAX, 0, play_tlv),
-
-	SOC_DOUBLE_R_TLV("Output 2 Playback Volume",
-			ES8328_LOUT2VOL, ES8328_ROUT2VOL,
-			0, ES8328_OUT2VOL_MAX, 0, play_tlv),
-
 	SOC_DOUBLE_TLV("Mic PGA Volume", ES8328_ADCCONTROL1,
 			4, 0, 8, 0, mic_tlv),
 };
 
+static const struct snd_kcontrol_new es8328_only_controls[] = {
+	SOC_DOUBLE_R_TLV("Output 1 Playback Volume",
+			 ES8328_LOUT1VOL, ES8328_ROUT1VOL,
+			 0, ES8328_OUT1VOL_MAX, 0, play_tlv),
+
+	SOC_DOUBLE_R_TLV("Output 2 Playback Volume",
+			 ES8328_LOUT2VOL, ES8328_ROUT2VOL,
+			 0, ES8328_OUT2VOL_MAX, 0, play_tlv),
+};
+
+static const struct snd_kcontrol_new es8388_only_controls[] = {
+	SOC_DOUBLE_R_TLV("Output 1 Playback Volume",
+			 ES8328_LOUT1VOL, ES8328_ROUT1VOL,
+			 0, ES8388_OUT1VOL_MAX, 0, es8388_play_tlv),
+
+	SOC_DOUBLE_R_TLV("Output 2 Playback Volume",
+			 ES8328_LOUT2VOL, ES8328_ROUT2VOL,
+			 0, ES8388_OUT2VOL_MAX, 0, es8388_play_tlv),
+};
+
 /*
  * DAPM Controls
  */
@@ -824,6 +837,17 @@ static int es8328_component_probe(struct snd_soc_component *component)
 
 	es8328 = snd_soc_component_get_drvdata(component);
 
+	if (es8328->type == ES8328_TYPE_ES8388)
+		ret = snd_soc_add_component_controls(component,
+						     es8388_only_controls,
+						     ARRAY_SIZE(es8388_only_controls));
+	else
+		ret = snd_soc_add_component_controls(component,
+						     es8328_only_controls,
+						     ARRAY_SIZE(es8328_only_controls));
+	if (ret)
+		return ret;
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(es8328->supplies),
 					es8328->supplies);
 	if (ret) {
diff --git a/sound/soc/codecs/es8328.h b/sound/soc/codecs/es8328.h
index 6c175b3ee23e..f967637bfb09 100644
--- a/sound/soc/codecs/es8328.h
+++ b/sound/soc/codecs/es8328.h
@@ -264,6 +264,8 @@ int es8328_probe(struct device *dev, struct regmap *regmap,
 
 #define ES8328_OUT1VOL_MAX (0x24)
 
+#define ES8388_OUT1VOL_MAX (0x21)
+
 /* LOUT2 Amplifier */
 #define ES8328_LOUT2VOL 0x30
 #define ES8328_LOUT2VOL_MASK (0 << 5)
@@ -276,6 +278,8 @@ int es8328_probe(struct device *dev, struct regmap *regmap,
 
 #define ES8328_OUT2VOL_MAX (0x24)
 
+#define ES8388_OUT2VOL_MAX (0x21)
+
 /* Mono Out Amplifier */
 #define ES8328_MONOOUTVOL 0x32
 #define ES8328_MONOOUTVOL_MASK (0 << 5)
-- 
2.43.0

