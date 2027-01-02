Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889716;
	b=D77NVO305slyrHXV3C50JgNkbXZ8FRfyz1xEgKbfm0f4tN7g5JfCdOrhVvQtmXjWzc3g
	 dg9Roh39+sRGtCgAlGsTHrftfQysh4Cunt5S2DPEnlKq4YHl7tfCL/rQUNmdDw43hpcNj
	 ThtmzzaMwcA7Dtw7g1P4Zz1WacgDYGtq0itpd3Sn4C/k8L3c2UheEKgz1pdPyHB6Zv+uP
	 j/gG7Lw9itjKaT6+YXiK8K0rxRVOaze6K0M+xQq15h4rCgx1ypqTto/TvyAni8KU/Fggg
	 9lRXtvFMwjV/PkMMtW07b6f5sDpLcCGGII6mxvO1EaaHt8XRUwp33YlQ3S0fz1hyagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
	b=0zNmO5qDSEkXcJdstBQbxfYuZhAFZorgGj43kEppFQ1FGJPIjfhRIdFcpKGK5a232xrU
	 bM5Hk3XfIvddg8ih1mJbMD5C3t3+d1rTgu3zuGSDbcpIYaEzk9OI3AJ4sj2cNUGaSq2Bw
	 IbvlOm310/yO55b4WSEKXzm8IlINaG6jVoLxs5bHb37RUO2VulpudNZDhvuCygK40zwUp
	 6qy/5QjUsmVQZUszYABXg1OSlMZq1yxw6JFF4mO5mJ3dFhLHGxKycy3XHRJ9OLRJNfMUO
	 XqDmmr5R+VAO0OaLQ7y4xLoMQzc0s54u8CC/pkbc4WO4TXqdW3nVjYIcrk2rr/41IOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl8U3TKR;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9EE606A684
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 11:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9EE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl8U3TKR
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so700642eec.1
        for <linux-sound@vger.kernel.org>; Sat, 02 Jan 2027 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798889715; x=1799494515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
        b=yl8U3TKRtWESMYSRa+783o/z+O00GDi3OHdYB230WAIDuEfXT+rdVsU1RsP+0aHxrm
         4q8wIS861nztCqMp03l10jEQ4bgTKj4Xo7tv2xQ6lGm2L+fS3uy4PQ7YGMpTDei40v88
         uzP697ulTH+CKJg27b8nFveK2Rh4HlI/EF28h2B3vD+JO+3W8oHeg6o+UyjtFyZ5TP5d
         FreM0GyxtEWkVI4zPRH1k0DpjyOGyXW/84wAB01m3lhUhJqyruAYoCwZyYzKRtgPHzW4
         EbLRBnHQrmpVYlqBBg07u5uipMIBIqXZEYUKnP0h3pwwwA7omFAtej4etJ5dZ6Zkfbs0
         keEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889715; x=1799494515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bv8PlTy70IQCbxhJOQ4WY053P8o0oRVroKtZ4aNhnqs=;
        b=rW9nWBwS+42lFA/2Jum6xIIBfoxm61u0BSGYYA5w+LYVWv5Ov/oitrTh/Lp3WeGcYH
         sq0ldhlymdGHkl0FArGfEWrRjjhHWISfGDhb/iUWkSKTvpRHzi8peLHWMSGVcqlXQG2b
         P3rS0H2WizgcXqN3eEqGPPxyqYmSkwh1YKWccafDy6Cmqq3JVKFgSnCAAzSFUILmpRd1
         xSbmEa534Hv9u5smM2JPF16pe+peii49NeEol/5IHDAKUrNGjmmNiTcRMl6aPkJhL4DD
         EJWFO5ZBV5woc1bBvMHpMnQmAfSWrk/XsshICxNvxNKhrBHEe0c+3GVjR/GkZg7uJ5fb
         Emxg==
X-Forwarded-Encrypted: i=1; AL+hErFs8fd/Rb1RdiVvgmYQZ6JII8IVKhEXqOGnG0WBRHvXHF4zQZGYEvVAeXYTCUHCcybnwCOVSgtu6+sDhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRrBbzbZJmYsluPuIUcqcs+2rDDxrOsOs7qdbxCw5tOAZZSTcx
	+67zbJO6LZ9qujFd60MR1VNfetnpSQwzEBPMZL/IQ5raSjqNRG5SvKh7
X-Gm-Gg: AZFdTZfNxidt2iXHnhUmwJJ7LhpLGL2vTr3mg8ZE9+LRtaVGn6836mLT7OxxgiTnWmQ
	CcUdasWDqPGvDg0FR/ll3QH2B+9cwHyVdRmDf7NyOJLwi4/bjY/rrzG2E+8ViVBlIvFQU3CGL4e
	UaQlo//Ypnx/j3Iq/Xe7taPnMTmmXUDS/IVLkItlsRpQu+CnZ6YKgod8gOof565E2ei11PMMoCk
	dKndASr34NO/WAqxyDO1Vf9ki9BPwg8Cmzxwdey7tqsgoduyUD0Tnftq1jXTy04UFfx+zKdsRZc
	qe6+DGOqrZrqL7nxz4GePoPV7KJb9A4IqjqR0p97tl6mOeAqvT2Z7lNlxQRBSaw830NfgUFx3WG
	tZvqZ5W8o3cYEqi1R/MVdnA33X8aFk3jVj1oLxoYKc+Fm+Pn8tqDumkXIRj8MtsdE+E5xML91Zq
	h1InlcHLYSAk+6xPHPGj9LrPzJNzlWGvIrnTdr2B8H2SQg5ahbS+XYaocKyytwQX1iVKDRdyiAu
	8nnu7Cf+VhkWw77jbg5InpDoc3M5jt2/Q8VyiMHbVlO/vXxLe3I4RzsXMVcvVAsEx0d4u6jELW9
	TmoV/b0nkjfWSJkYDHLKWf/qpeYuC8vQ6HClUNres9gsYwjMJufWhzr3PzeQcj5Ng7bd2qI+FQe
	MvzAl7VIiSWrjRVL5yu+Qhzndtioz8XZD0UjbEYaWAmlU1Ca2jZQ6l9qSF4+TJP4=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr51414679eec.23.1798889715050;
        Sat, 02 Jan 2027 03:35:15 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm87926368eec.20.2027.01.02.03.35.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 03:35:14 -0800 (PST)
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
Subject: [PATCH v2 4/5] ASoC: max98927: add the DRE switch on the MAX98927 only
Date: Sat,  2 Jan 2027 08:34:53 -0300
Message-ID: <20270102113454.56170-5-mest2011mest@gmail.com>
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

The MAX98937 has no DRE control register. Its translated regmap reads
0 from MAX98927_R0039_DRE_CTRL and drops writes to it, so on a MAX98937
the "DRE Switch" control was listed but did nothing.

Move the switch out of the common controls and add it from the
component probe only on a MAX98927, as max98090 does for the controls
that only the MAX98091 has.

On a MAX98927 the switch is now added before the other controls. ALSA
restores saved controls by name, so the new order does not affect
saved mixer state.

Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 sound/soc/codecs/max98927.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index 52241161a..cc9e87f03 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -613,14 +613,18 @@ static const struct snd_kcontrol_new max98927_snd_controls[] = {
 		   MAX98927_BROWNOUT_DSP_SHIFT, 1, 0),
 	SOC_SINGLE("Ramp Switch", MAX98927_R0037_AMP_DSP_CFG,
 		   MAX98927_AMP_DSP_CFG_RMP_SHIFT, 1, 0),
-	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
-		   1, 0),
 	SOC_SINGLE("Volume Location Switch", MAX98927_R0036_AMP_VOL_CTRL,
 		   MAX98927_AMP_VOL_SEL_SHIFT, 1, 0),
 	SOC_ENUM("Boost Output Voltage", max98927_boost_voltage),
 	SOC_ENUM("Current Limit", max98927_current_limit),
 };
 
+/* The MAX98937 has no DRE control register */
+static const struct snd_kcontrol_new max98927_dre_controls[] = {
+	SOC_SINGLE("DRE Switch", MAX98927_R0039_DRE_CTRL, MAX98927_DRE_EN_SHIFT,
+		   1, 0),
+};
+
 static const struct snd_soc_dapm_route max98927_audio_map[] = {
 	/* Plabyack */
 	{"DAI Sel Mux", "Left", "Amp Enable"},
@@ -658,9 +662,18 @@ static struct snd_soc_dai_driver max98927_dai[] = {
 static int max98927_probe(struct snd_soc_component *component)
 {
 	struct max98927_priv *max98927 = snd_soc_component_get_drvdata(component);
+	int ret;
 
 	max98927->component = component;
 
+	if (max98927->type == MAX98927) {
+		ret = snd_soc_add_component_controls(component,
+						     max98927_dre_controls,
+						     ARRAY_SIZE(max98927_dre_controls));
+		if (ret)
+			return ret;
+	}
+
 	/* Software Reset */
 	regmap_write(max98927->regmap, MAX98927_R0100_SOFT_RESET,
 		     MAX98927_SOFT_RESET);
-- 
2.43.0

