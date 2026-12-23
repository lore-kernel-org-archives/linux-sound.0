Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035414;
	b=QTSA+qXvXBcqfdDBjTIDTpnqz7dFz7Zd4QsugdSDYjJZsesctjeh1YXfWEd6Sqo048yW
	 EqdAmnxbTtNY+nfMJa/2AC6n8iUZ1tclRTihjt5qN20zcaJpmVtfw/qyHlBsB04QUpqjZ
	 6dMkSUUcAteeoDrw8cSeeo7tltaUrd+x9SeG1B5kewVLjVktzZZogmTvWdFcMddmBLY0U
	 K6O99i3b9XzWjpWU9CnCAeDLcQVJeHx9TFlyXonPQBadRjdlicE8Vzq9Uy+kbG1uNKceM
	 /BL9PYMFrCJO40u3UBqymoQYTlGKcWqKg6yFAYl3t318dJq9+DJxdCfSI3IFUkujwmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QagdW/aZAmyjeGFCy8SXtj1ipxztcVqeyCAIrLCpnsQ=;
	b=D7U8Jurr4LzDItkHOwh0VYd40CqFXoTbS+mnVAmkhie53HnW+YfWTqNihHogX8AmoZ5w
	 IInc48jgUXy5uGyJ+JVjJ8Za0anFdvKCJUT3/euu6ZXTkcrjOE5/iAbylhFuL5PEkkwUq
	 fFL82jJzs6yCGiuiPZOXjCu8z75hhmxYT5I94zJAswN/nC9THZ5xAI+8dNqzBA1LPuPl4
	 EmeemalcBJAC9+LB4Pvzj+wmq4qaE+jkkaJO6BfME4KJRzdHvOwa3bxFD53UbDLWxZY/l
	 QJMVUI/Dt2UVGYm+ZutEoQPJsBYP7PrSGOaFV2+m+mbxkCc7ABjAe4bHRfaAm7uG24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0jwEfzo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2442E606A31F
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 14:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2442E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0jwEfzo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11572885e9.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798035412; x=1798640212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QagdW/aZAmyjeGFCy8SXtj1ipxztcVqeyCAIrLCpnsQ=;
        b=p0jwEfzowxyBwCrBjtkR7rxoE62HnHwdNmoCW+wZCxOUbITpR6OUioCOBWOIbXAXED
         HCJXAfwGeHuLXjjkgbSNmzCVmiTULUp7SumGjLbTCyVkCQjCQsfZMohYNKtJOgqja+Pj
         bG6liury8Dd4tCef1XFDDuK6s17MiGHKPXJcnQovlCffFhz7p5L6Cp8u4DAxJ0+yDg7K
         lYlKa40XgqcAQ56EHvzpw+KUK+bsV5cbUTesmbkGVQ3z31wRCJdg4i3qEXOWOyopkzDz
         0a/e42H+hE+RxOWhzickMAiGGk+IT6hGRQMrCYXYYky1GLs27H8utIUQRFp39BGusx6p
         5Qpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035412; x=1798640212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QagdW/aZAmyjeGFCy8SXtj1ipxztcVqeyCAIrLCpnsQ=;
        b=2HG/zMB8koknRlqNChzZCp1NgHqMnJ1Yp1+dxiDJniyiQn36NITsQFXCQEEyBOftIx
         Bo9lpBSv3Le+GWk3g2+J3KfzfTimMLKew3Q6yyM6eSnQ8OSKVphilPZ/Ar32Ao5Cwk47
         O6M3GaEDHQfQgESxKl/0FKhEWNKNSM4PBczID6YD0/7VA2rQOD6yuQj7JnCHI8lrJh//
         PVHQpDRStkYN1vV4KfAJWyk8vtlbp1xBezX5cNIDsIdm+9CwhgnGG+TIB7lnKB86sys6
         92jjrMsgrUfEUhQNm1Gb1I9VIttSEGZCFItAEnuOa8PDVtqd6EIGtR4VWpbsyOXIUA7L
         iIbA==
X-Gm-Message-State: AB4q+uGg3ae6nDQEWuI8uBGZSh1y751RhndGxaZgOkSUay5Ckexw2Edx
	WMixtcorUUBmslSdQIHA0f4TuHkJ5VcK0Is7Lxze+CjkYNpf+oHVGEH2
X-Gm-Gg: AZFdTZfA5RVUfcWQbL7AuFVNXtgauU1+wr1WJ/MuyTo1+7KbZEYn7nym+OxHWROnZ6Q
	BSfloHAy8y35/LChSNGbsIicMdYb0miKS7E02vmY1FsYgl1MZWyiTwxZwtINYUotEXglifjvzOb
	qFuZuQkJ4M7Lp5NJmnZ0pey3DJ95vGGvMvr8vA24KGJI7VRXfoXOFE4xfbkrju4CzPn1GCB2VDF
	kLtsqgr/D8ec0qOnmin8ZpWkPNVrAk/F+dfw38T3vZO7dZTGp7lnyZApmx68T45xnDh+H/soUeF
	NKFCLhLtUCuHdvhKyaAwbK2/bMu7rFmivnN46XoUp+KDeQx2M4BoK6Ym/xR05XyeQ9SJzwCjdB3
	26YDd/M65dBdA2urEC6m9PRHgeN9YxxYWarJP2GGRGjta6cMcyg6c48DG2shMPFyBbxgD1ulPsB
	ymwiGu3o8eTpeNwgm79jfdzi/Fhpgdzun3tKs+OCtAFdGqJT8RPLTIedkTm7aRojL8+pB+B13M9
	lXI2rULUlW02hIb0KdJ0xUbW+LqsJ51eaOvIG2DqZIm7CnF7whV3wfxf6t+6E56RC9l16pfI1R7
	p4Tea9sM2IrxVlgtx8SEugW7SeTQF0UjwvRv7KvY46TU+KemRBk=
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr109966545e9.25.1798035412197;
        Wed, 23 Dec 2026 06:16:52 -0800 (PST)
Received: from alex-laptop ([2a00:6020:4693:df00:94f:9cbe:dd9f:65b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm379407735e9.0.2026.12.23.06.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:16:51 -0800 (PST)
From: Alexander Mergel <alexion4@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	Andrei Rusu de Castro <arc@empyreal.works>
Subject: [PATCH] ALSA: hda/realtek: Fix headphone detection on HP Laptop 15s-eq3xxx
Date: Wed, 23 Dec 2026 15:16:45 +0100
Message-ID: <20261223141645.22619-1-alexion4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On the HP Laptop 15s-eq3xxx (board 89FC, ALC236, PCI SSID 103c:89fc),
writing 0x5757 to COEF 0x36 in alc256_init() makes later parameter,
amp and pin sense reads return 0xfe05. As a result, plugging in
headphones is not detected during playback.

Any write to this COEF reproduces the problem after an AFG function
reset, independent of the value. This was checked with 0x7151 (the
value found after boot), 0x5757, 0x3717 and every single-bit flip of
0x7151. Another function reset recovers the codec. The root cause is
unknown.

With the write skipped, COEF 0x36 reads 0x7151, both before and after
suspend. This keeps the 1Ah loopback to the speaker enabled, unlike
0x5757. I noticed no audible side effects.

The machine already has a quirk using
ALC236_FIXUP_HP_MUTE_LED_COEFBIT2, which does not avoid the problem.
Add a fixup that skips the write and chain it to the existing one.

Tested on BIOS F.24 with the same change in a patched 7.0.0-48 Ubuntu
kernel module. On for-next it has only been compile tested.

An AI assistant (Claude) was used to analyse an HDA verb trace and to
suggest the bisection steps that identified the COEF write. It also
wrote the code of this patch and drafted this changelog. I ran all
tests on the affected machine.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Alexander Mergel <alexion4@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c  | 21 +++++++++++++++++++--
 sound/hda/codecs/realtek/realtek.h |  1 +
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..25a225c99 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -499,7 +499,17 @@ static void alc256_init(struct hda_codec *codec)
 	 * Documentation/sound/hd-audio/realtek-pc-beep.rst for details of
 	 * this register.
 	 */
-	alc_write_coef_idx(codec, 0x36, 0x5757);
+	if (!spec->skip_coef36)
+		alc_write_coef_idx(codec, 0x36, 0x5757);
+}
+
+static void alc236_fixup_hp_skip_coef36(struct hda_codec *codec,
+					const struct hda_fixup *fix, int action)
+{
+	struct alc_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		spec->skip_coef36 = true;
 }
 
 static void alc256_shutup(struct hda_codec *codec)
@@ -4791,6 +4801,7 @@ enum {
 	ALC287_FIXUP_TAS2781_I2C_DAC,
 	ALC245_FIXUP_ONEXPLAYER_AMP,
 	ALC294_FIXUP_ASUS_GZ302_MIC,
+	ALC236_FIXUP_HP_SKIP_COEF36,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -4888,6 +4899,12 @@ static void alc287_fixup_legion_s7_amp(struct hda_codec *codec,
 }
 
 static const struct hda_fixup alc269_fixups[] = {
+	[ALC236_FIXUP_HP_SKIP_COEF36] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc236_fixup_hp_skip_coef36,
+		.chained = true,
+		.chain_id = ALC236_FIXUP_HP_MUTE_LED_COEFBIT2,
+	},
 	[ALC298_FIXUP_RAZER_BLADE16_2025_PINS] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -8116,7 +8133,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8870, "HP ZBook Fury 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x8873, "HP ZBook Studio 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x887a, "HP Laptop 15s-eq2xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x887c, "HP Laptop 14s-fq1xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x888a, "HP ENVY x360 Convertible 15-eu0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x888d, "HP ZBook Power 15.6 inch G8 Mobile Workstation PC", ALC236_FIXUP_HP_GPIO_LED),
@@ -8170,6 +8186,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_SKIP_COEF36),
 	SND_PCI_QUIRK(0x103c, 0x8a05, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a06, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a0e, "HP Pavilion Laptop 15-eh2xxx", ALC287_FIXUP_HP_GPIO_LED),
diff --git a/sound/hda/codecs/realtek/realtek.h b/sound/hda/codecs/realtek/realtek.h
index de95642bb..37edb1cfd 100644
--- a/sound/hda/codecs/realtek/realtek.h
+++ b/sound/hda/codecs/realtek/realtek.h
@@ -86,6 +86,7 @@ struct alc_spec {
 	unsigned int gpio_dir;
 	unsigned int gpio_data;
 	bool gpio_write_delay;	/* add a delay before writing gpio_data */
+	bool skip_coef36;	/* writing COEF 0x36 breaks verb reads */
 
 	/* mute LED for HP laptops, see vref_mute_led_set() */
 	int mute_led_polarity;
-- 
2.53.0

