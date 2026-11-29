Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969289;
	b=t+TmLF9NaDDBKLqext00H6mJlpxqk9yqHuQf0+KJYgZyFNHq4er/1kASuZP2yt6WaJkF
	 wuVweaO8q4CiXaVycQGBVxyupH3o1IDQcCKs2/ZIRj1CVQ/p1T53TE7YQ21g79mmHEWee
	 nMqU5zkPjfM3+DM36atcHipKuT3LWAGzIZKT5h/YqkR3VVibVZc6r8w19bSJIIBjejVoN
	 /Slhrdhk8HeWuhHIuHGIMBy49WpOQN2/SAp7V4nh4Y/+ThPncARdd53Uf70QRBK7d6krB
	 GcdR4T5kG0Tj/O6lXHWXLYuFTbVGDDY7yvhtIhndCYOpEIK2ui3xuOBP4fzTZ6tHCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qBTNaT2T5qPvynSVbanbomP0sqBc10RGLaSL9RStzMg=;
	b=PE38gfUEZu6mVPwdFsoo4fosJXVtn9NA09Jy6gAz67zjr72Ra9IJZlrVOWtgOAYO5lc2
	 eg3bGpO+yt2twtKOgWIZaCZpX2rSkseg+Xd5qsmVrT97hAf+ze/MfXmRppsRgXpwsHS/w
	 aG1cPhHp9MWiaCVtOd1RnEC6cAXRSsRsOIBdO3GnED+iwUdbv2dvBUKNsgBCARGX3DgkQ
	 vcx38JEUqqIrPCvSGEueMVEpIyE7MWDW0IopE/7HmZNxng7LDYOHzEw8HL871H5AfGo+w
	 mJfG51DHTinXr9pmZu9YErfGfHqX5FMLGABEEDmdkZsdSzyyIBNxhtYcHu1cW1gqAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXNloyvl;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED64606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 16:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED64606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXNloyvl
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1835232eec.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 08:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969288; x=1796574088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBTNaT2T5qPvynSVbanbomP0sqBc10RGLaSL9RStzMg=;
        b=NXNloyvlSCH6lW80L/jVDh7rOXZLGV6kX3IfFzuSxc+/1yRhgZlh4AG1G81h8P3jL1
         SENWhfsu2bhfk08kOrn/fnLylt/ryx7lhaXgyVVp4XAjvyvSpRxJ9Nm2H4ebBKPYKRGd
         6m6dMrXHDuHfpf2qXXCCi4riOLlYI708oxU949p+6pR4BUkDYVo3ZqhwFqI9XBsOkuV9
         Vezeg3XOa6Y6pJhtbQA5vFoUzM1BFStdA6WA8EmLH99mtg2i+CzW6nYunijFF6J28nEK
         0oaIwbfCX3syJEwJ53E4KTjDV0MqFiU82DoJmXNegeK1b9sZbiau8ZFkZlmoBREuTFSP
         kw8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969288; x=1796574088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBTNaT2T5qPvynSVbanbomP0sqBc10RGLaSL9RStzMg=;
        b=dhWq5KYvAULZbG7NmvqJ0+WEHjgAmo8bKNliF+x+0xWdP2nEGLhP+qKvKqGoKn7ICQ
         vZ9VhARhhtKQiM0gJVyYP/ToS7L/1JYBBE0bdeVHNRiW1vl41OVNpYp05LHvWOFzGsfY
         5DdRjytaHAJGVYV78tQ0JyV5Qw6iu2AbdFOEI8DgO0TQ6oVzfQS03HmmigOxOwKVo0DC
         QckyuUenRJYthsAGXBI9un4Yhz2ZzzPqMbs7aWU3BawCoaqHcWHyQ9swuPCNP/5bfDng
         0O7RyW9FsuvwkJ/YjxRQv6jlkhTCyL/GZPkz7EHIS/+/Ssx/oMya6gHtmzf+rvQhW3o6
         dZGQ==
X-Gm-Message-State: APuU4Z/u8gET5W4z9HIKpSw4bunfppd9yDOB1w0NLH+cnWujEhsS7seg
	k2GoMWNw23G7haMyy5rUMRSn+xllvtGjqh2KLFpZUhRmJNQo2HAdEWB/BkxDKrFb
X-Gm-Gg: AZFdTZdOGl4PkkkQ0x9v8hWsMA951SSf0qhbBznfCEEz2qifqT0y2g5zBhXhfDsK0eZ
	JOizUKGKBMkqhoyrAP3XiFaYh6c2T64p1k1TAlEyXvFp+GASoih90fM1/amdB1IGEWWriWTQVH5
	h8Ea+5hc3nOEQuJPUcrYFUaYQB4KTaw15OdQFv2Fg4jnLeh5O/ltdQOAGl32aBSFHgfmA3aVh1I
	+67eX1Hkj/hkQw5tHggnX0xODtecbapIpygE/tC2YYYpflYTzAqlYhw0V8PBW1xoPjGqHShpiZU
	iqhOciIe9TEQO48u26r5/fSxzFUjW3TV7H0TqygKavpxo0yIo1uIbksmQbnOGFG0av7L9Lcry4q
	gCiD7/h5xh/7XORE9U33s52uo8DjTPkDt2b0V56vB8rRMTEDz989ugMB10ndkOwsXVFpLxRv/bK
	bRInEAahEm9b7xPnFYLGmoR5C+NjX9ViJFxMWVbfUK9hNPDz33aigsOZWXZ3IZTMZY4QR94z5iV
	CdAGKX1wNQvhwPFwW8xFgIASgFqlZ7gVPWSD2lI1b3c0owmN9sq5SzOzFFSQ1dCQwDda2Qre4/9
	YxoRqqrClHEb4Zf41NbvYd+3CSI=
X-Received: by 2002:a05:7300:bf27:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-3856c9a7dd1mr33951920eec.3.1795969288457;
        Sun, 29 Nov 2026 08:21:28 -0800 (PST)
Received: from isthelight ([2a09:bac5:d469:137d::1f1:19d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm58972711eec.9.2026.11.29.08.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:27 -0800 (PST)
From: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kailang Yang <kailang@realtek.com>,
	SungHwan Jung <onenowy@gmail.com>,
	Breno Baptista <brenomb07@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Sun, 29 Nov 2026 23:21:19 +0700
Message-ID: <20261129162120.38166-1-nguyenthanhnhat397@gmail.com>
X-Mailer: git-send-email 2.56.1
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

alc2xx_fixup_headset_mic() configures vendor COEF 0x45 for CTIA
combo-jack headset mic routing only during HDA_FIXUP_ACT_PRE_PROBE.
Because COEF 0x45 is not preserved across S3 suspend/resume, the
headset microphone stops working after waking from sleep.

Commit 655a830a248d ("ALSA: hda/realtek: Fix distorted headphone audio
on Acer Predator PHN16-71") pulses Reset HP JD (COEF 0x4a BIT(15)) on
HDA_FIXUP_ACT_INIT for Acer Predator PHN16-71 (Realtek ALC245,
1025:170f). However, restoring COEF 0x45 alone (0xc689 -> 0x5289) or
pulsing COEF 0x4a BIT(15) before restoring COEF 0x45 still leaves
headphone audio distorted and the headset mic non-working until the
headset is unplugged and replugged. Restoring COEF 0x45 first and then
pulsing COEF 0x4a BIT(15) restores both cleanly.

Add 0x10ec0245 to alc_combo_jack_hp_jd_restart() and invoke both the
COEF 0x45 update and alc_combo_jack_hp_jd_restart() during
HDA_FIXUP_ACT_INIT in alc2xx_fixup_headset_mic(). This makes the
PHN16-71-specific ALC245_FIXUP_ACER_HP_JD_RESET wrapper redundant, so
remove it and point 1025:170f back to ALC245_FIXUP_ACER_MICMUTE_LED
(which chains to ALC2XX_FIXUP_HEADSET_MIC).

Verified on Acer Predator PHN16-71 with a custom build of this tree
across cold boot, S3 suspend/resume, and unplug/replug.

An AI coding assistant was used to analyze the codec driver behavior
and interpret COEF register values.

Fixes: c8c0a03ec1be ("ALSA: hda/realtek - Fixed ASUS platform headset Mic issue")
Signed-off-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4ccbb10ee7e0..bb88ab43bce6 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1477,17 +1477,6 @@ static void alc245_fixup_minisforum_jack_detect(struct hda_codec *codec,
 		alc_update_coef_idx(codec, 0x4a, BIT(15), 0);
 }
 
-static void alc245_fixup_acer_hp_jd_reset(struct hda_codec *codec,
-					  const struct hda_fixup *fix,
-					  int action)
-{
-	if (action == HDA_FIXUP_ACT_INIT) {
-		/* Pulse Reset HP JD */
-		alc_update_coef_idx(codec, 0x4a, BIT(15), BIT(15));
-		alc_update_coef_idx(codec, 0x4a, BIT(15), 0);
-	}
-}
-
 /* turn on/off mic-mute LED per capture hook via VREF change */
 static int vref_micmute_led_set(struct led_classdev *led_cdev,
 				enum led_brightness brightness)
@@ -3060,6 +3049,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -3990,6 +3980,10 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
 		spec->parse_flags |= HDA_PINCFG_HEADSET_MIC;
 		break;
+	case HDA_FIXUP_ACT_INIT:
+		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
+		alc_combo_jack_hp_jd_restart(codec);
+		break;
 	}
 }
 
@@ -4644,7 +4638,6 @@ enum {
 	ALC233_FIXUP_LENOVO_GPIO2_MIC_HOTKEY,
 	ALC245_FIXUP_BASS_HP_DAC,
 	ALC245_FIXUP_ACER_MICMUTE_LED,
-	ALC245_FIXUP_ACER_HP_JD_RESET,
 	ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED,
 	ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED,
 	ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO,
@@ -7483,12 +7476,6 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC2XX_FIXUP_HEADSET_MIC,
 	},
-	[ALC245_FIXUP_ACER_HP_JD_RESET] = {
-		.type = HDA_FIXUP_FUNC,
-		.v.func = alc245_fixup_acer_hp_jd_reset,
-		.chained = true,
-		.chain_id = ALC245_FIXUP_ACER_MICMUTE_LED,
-	},
 	[ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_mute_led_coefbit,
@@ -7679,7 +7666,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x166c, "Acer Predator PH16-71", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1679, "Acer Nitro 16 AN16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x169a, "Acer Swift SFG16", ALC256_FIXUP_ACER_SFG16_MICMUTE_LED),
-	SND_PCI_QUIRK(0x1025, 0x170f, "Acer Predator PHN16-71", ALC245_FIXUP_ACER_HP_JD_RESET),
+	SND_PCI_QUIRK(0x1025, 0x170f, "Acer Predator PHN16-71", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x171e, "Acer Nitro ANV15-51", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x172c, "Acer Nitro ANV16-41", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1731, "Acer Predator PHN16-72", ALC245_FIXUP_ACER_MICMUTE_LED),

base-commit: 0910688e9191b9cd32cd49bb459a9d2d797c8f77
-- 
2.56.1

