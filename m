Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117398;
	b=4q2oaAo9GVH1GEHvY7uE0IlqReA+xkf1jyCPcnl6RfbCAW4lT1/MI1+oUctwhSE5mRLR
	 ivWRyrmqByO8T1DPpoDOd+8/v68gzwT2RQCgCz4nwnTp4MyW9Vwy//ERRDgEFpG2kQbPF
	 Fyn/GrdJWhsXXgnxRIahltVzRp3dKoOW5iZNpN9iVmO8l6Dl0znetj7CXIo4nQJZEncWx
	 7jAOnuLys9/JBDVpF+ZX9cYpdcGrHI0AMW+PnqyjdaafOBi/f5GxRGqAqFKvwTk/KTsiB
	 QpKuTn+OkpGy/tCJbo411jgDu7FKRrfJDCiKa27r/pPEc5A6E3OGaAfZTy/Lvs39DfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
	b=ZV4PN+WhDhV0huSemGa1YeXHYOM0e1nTsKPzNAcIpq+MLsoDBPXT6VXNeyUq38vOUIx4
	 bnw/Q3y9CFj1gERYwNc7oDwSiHRYdPupFrQnMKzXmp54qlJPEPmSKRHiIXWkqZ4B1yy60
	 mxdjzje3UYkZVdi+BdVPPqHIELmZuo/xrpujRPCWxL74JDTX+gPXUO91N7N9OPJQS5vKP
	 oED2bY2fY7EttIq80pC5ZbXP8iQn3WahnVOdRb4pgJlKwHbgMlpY9SX8iuHqyw3rWrySx
	 GU5TtdY1SLBpEVxdAdKtlvckNIbtG+XKK2VbuWv4wRftqiXbxKlN4CjUantX0lgi3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlffDsTq;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF263606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlffDsTq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso1348745ad.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 05:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117397; x=1798722197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
        b=GlffDsTqjVVrHYZ59IHrcSco3wGB5YZaLPrUJC46UjSslwq3TftnEI1PvzXto1/9Oi
         riZaPZF00T0xFZ8vPtyK+2Wk+ldh85STvLcV2trruUbddfiQa/erGSq3ek4Z2qUB1gMl
         Cy83wYiX2lUR/Wgq6soxJD/bMRCgolM2o0w5fSsgNKxQc56nRWAUrYVejiYCn3q8ecC8
         kxcmafHW5J0tlYfCDq/s6BIrrxYjVVYpbiGeIRexe5ryKuamAnsmGjXXp13i6/KrGzBe
         +kKIE97D3RDytmtvj5kSTKPAp+GZ/G3sMwmP8XYdUewJVwlXq32XwcRzw/iolxvFASOJ
         n7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117397; x=1798722197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bUXCI023nLsyi7C+4lAbyY3KTF8hdowb6/ZlfmCt+MU=;
        b=W4ZYEJyCL+MEjL4TUFmMe9OFu53rJcJx76JMy9FeLn0aYbFU7mW/FPsfkW+ntwPfgp
         jcL2Y1vpbzURK7z++OnUCZHWGARs+gi1nwhxva9NlU+VD3VZ5dKu9GUFVzq5kzW2bsNN
         YBOkiLcTokaeO1EClZnNKYcXGoCEvR2DhtB0bnATFrleDnL3px8x34fbCQLLP7t0YJ4V
         ZDt9/K5JEbw7SgyA293Ik2jFSlAFJqAPV8GjWGWo20atpYmR7zm+cAFpkOQJWR7cIc0Z
         QBJrQqbOADG3uVeJJthJ3rmtNh4WvljS/EYYeAq9VLrQ/QWScUS9eCaJfj2YF9sj1nyw
         IwtA==
X-Forwarded-Encrypted: i=1; AL+hErEbmJ2tsPhy8sjhlDcXtqrtfUbV0wNxYpn0YWKLjGuo+pVmWmfhG7HNX5gyBdw8H0qw5+uGZGUmtLPAWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMxUjn3WM5nJH5Xi+O0kjXjz51kHgd9lnwaVeEZDcy12zbMHzE
	JrdwfFbQsduH2E9S3d+r8y5Dyhe/DGswa+23ql76LDgCcGB+Gt/Z8SUT
X-Gm-Gg: AZFdTZerQR2IgAZRMmKIUFCcKLaqEiCXNx7P7dNeuUaeDYNMIDznYVGRKF9ownYP3YQ
	tfZKo4NixR5IJF7y+dQj+4aEbNN3RmAmB6UMcSomsGVeW4sjP9V60D10A497EeoDm/HoYROUOev
	LbrOGu9lcc19AwuhEQnRLvmkSyCGFsjWXGt5MddqXSqMt7P2gyW+kksGwobkRl6oIBzFOwnvV8t
	NM80kCKQiaIvtzAOlovmt1Qya+beFmtBVt3N7ciofMdh2Ew9cgZGlXBvVwKavP2jkDshebGQNWc
	lJTyPnIyJE1YV4FzvKHY/sIdM8a2Kko+YSufbsDg01LJNb0UD2nLEAV7+BEQVW66a8KyTN/80Vs
	tViZ5zW+tM3c/v1Z1CWuKy3+U7GjK7jXsS7QC+M5ET3TSvj1m7cpqoFTajlKpRDCsEY5pBVo/Zu
	Kod1SX32wnxmz7tcOn+oIjr5bXCiLVWRBPPd4JVBt9UuWilAMVhjWqUDaCSF+SQvvTkvVTMRDb+
	+e6nLb8u5Z+X1e6SZnDuBpqVQiFe/lg+P1kyXai+XIligPaOo1AP7hQ4tyUFqasaNFr76sXwZO8
	ae6JtoBnTNh4ryrSOaVDMKTbhHGGcg4pIqZWeZiHIF2so5GJQ9av
X-Received: by 2002:a17:902:ce01:b0:2f5:3364:727a with SMTP id d9443c01a7336-2f7722e76camr70488615ad.17.1798117397143;
        Thu, 24 Dec 2026 05:03:17 -0800 (PST)
Received: from bima-laptop ([182.253.251.165])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm115926545ad.67.2026.12.24.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:03:16 -0800 (PST)
From: bimskttt <bimatokyo@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kaden Berger <kadenb816@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Fix bass speakers on HP Spectre x360 14-ea (103c:89da)
Date: Thu, 24 Dec 2026 20:02:54 +0700
Message-ID: <20261224130254.101225-1-bimatokyo@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The HP Spectre x360 14-ea (PCI SSID 103c:89da, codec SSID 103c:89db)
is currently mapped to ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX. That
fixup sets up the treble (0x14) and bass (0x17) speaker pins
correctly, but it assumes CS35L41 amplifiers. This machine has no
CS35L41: its bass speaker amp is enabled by toggling GPIO0, as on
the other Spectre x360 14 models using ALC245_FIXUP_HP_X360_AMP.
As a result, only the treble speakers above the keyboard play, and
the bottom (bass) speakers stay silent.

Forcing model=alc245-hp-x360-amp makes the bass speakers work, but
then pin 0x14 keeps its BIOS default (unconnected), so the treble
speakers go silent.

Add a fixup that applies the EU0XXX pin configuration and DAC
routing, then chains to ALC245_FIXUP_HP_X360_AMP, and use it for
103c:89da. Both speaker pairs now work, including after runtime
suspend/resume of the codec.

The code and this changelog were largely written with Claude, an AI
assistant from Anthropic; the result was tested on real hardware as
described below the cut line.

Fixes: 50a098e3e9b1 ("ALSA: hda/realtek: Add quirk for HP Spectre 14t-ea100")
Signed-off-by: bimskttt <bimatokyo@gmail.com>
---
Testing, on an HP Spectre x360 14-ea1xxx:
- Runtime tested on 7.3.x only, with the fixup forced through
  hda_model=alc245-hp-spectre-x360-ea: both speaker pairs play, and the
  bass speakers keep working after the codec runtime suspends.
- NOT tested: automatic selection through the 103c:89da quirk entry.
- This version is rebased on sound.git for-next. alc269.c builds
  without W=1 warnings against 7.3.9 headers, but this version has not
  been booted.

Kaden: 103c:89da was mapped to EU0XXX based on your 14t-ea100 report,
so this changes the behaviour on your machine too. Could you test it?
If some units with this SSID do have CS35L41 amps, a different match
is needed (e.g. on the codec SSID, 103c:89db here). I found no CS35L41
on I2C/SPI on my unit.

 sound/hda/codecs/realtek/alc269.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..cfea979bc 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4146,6 +4146,29 @@ static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
 	alc245_fixup_hp_gpio_led(codec, fix, action);
 }
 
+/*
+ * HP Spectre x360 14-ea (PCI SSID 103c:89da): same speaker pins as the
+ * 14-eu0xxx, but no CS35L41 amps; the bass speaker amp is enabled by
+ * toggling GPIO0 (ALC245_FIXUP_HP_X360_AMP, chained below).
+ */
+static void alc245_fixup_hp_spectre_x360_ea(struct hda_codec *codec,
+					    const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x14, 0x90170110 }, // top/treble
+		{ 0x17, 0x90170111 }, // bottom/bass
+		{ }
+	};
+	static const hda_nid_t conn[] = { 0x02 };
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		snd_hda_override_conn_list(codec, 0x17, ARRAY_SIZE(conn), conn);
+	}
+
+	alc245_fixup_hp_mute_led_coefbit(codec, fix, action);
+}
+
 /* some changes for Spectre x360 16, 2024 model */
 static void alc245_fixup_hp_spectre_x360_16_aa0xxx(struct hda_codec *codec,
 					  const struct hda_fixup *fix, int action)
@@ -4738,6 +4761,7 @@ enum {
 	ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED,
 	ALC256_FIXUP_HEADPHONE_AMP_VOL,
 	ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX,
+	ALC245_FIXUP_HP_SPECTRE_X360_EA,
 	ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX,
 	ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A,
 	ALC285_FIXUP_ASUS_GA403U,
@@ -7461,6 +7485,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_eu0xxx,
 	},
+	[ALC245_FIXUP_HP_SPECTRE_X360_EA] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc245_fixup_hp_spectre_x360_ea,
+		.chained = true,
+		.chain_id = ALC245_FIXUP_HP_X360_AMP
+	},
 	[ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_16_aa0xxx,
@@ -8166,7 +8196,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89c6, "Zbook Fury 17 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89ca, "HP", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x89d3, "HP EliteBook 645 G9 (MB 89D2)", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
-	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
+	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EA),
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
@@ -9319,6 +9349,7 @@ static const struct hda_model_fixup alc269_fixup_models[] = {
 	{.id = ALC255_FIXUP_XIAOMI_HEADSET_MIC, .name = "alc255-xiaomi-headset"},
 	{.id = ALC274_FIXUP_HP_MIC, .name = "alc274-hp-mic-detect"},
 	{.id = ALC245_FIXUP_HP_X360_AMP, .name = "alc245-hp-x360-amp"},
+	{.id = ALC245_FIXUP_HP_SPECTRE_X360_EA, .name = "alc245-hp-spectre-x360-ea"},
 	{.id = ALC295_FIXUP_HP_OMEN, .name = "alc295-hp-omen"},
 	{.id = ALC285_FIXUP_HP_SPECTRE_X360, .name = "alc285-hp-spectre-x360"},
 	{.id = ALC285_FIXUP_HP_SPECTRE_X360_EB1, .name = "alc285-hp-spectre-x360-eb1"},
-- 
2.56.1
