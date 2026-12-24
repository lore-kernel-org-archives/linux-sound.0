Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133418;
	b=wHdMKHTQ1CBp/yRwH9weQ58ZQgzsoGxFr7wX+TUt3KZXxX9AlocdJJ5SA3zNpfleS2rM
	 Cqti+oZfUukMH+P051BxldO4vIvuwa9G1SIhYA9o6T5h6KUEyfXL4dczrDtxLTno81GK+
	 AkUmHKCDX947t9NjOAgbapRQOrO9Gj5u8QtZuWuLmG+O1VL346+qfggMjctiD4vXHaBFj
	 +AOyqiMAnRUHBHLs1WGYJ4qluobWttN2F77lh0lNLZcgk88HNXY41710Gm9m5f1kmr4Po
	 7Q6ULbIquvuyHzILTpTa5rPzNEXgFXkFj5qo2DTj3j9l5VJWnkpG/xYhmizzUxVgpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XztMNFUe9ysC3krKEuBPVX+b5cvHVi5qbKMM0o15OyM=;
	b=Npwv/iGJ1oVeHaY60hAjt8RnSd92bMQF/Q97gm+q1Zr2LsrkWRH4nyZuS2IJgT3uBTw1
	 z4PdEAlK6+v4bq67JT7RaydUi79FBa7yz7wUTC0ppz1Wun+JfnPZWnwmIy0YcmsQPBslx
	 TuQ6EIcWZ0kQG27n2SHIJ3JEPQv91YeblswjltOM1+HqOG5Erv8/7FWge3h6Ot9DK8DTM
	 dHCOnCVYrlYn65ecMyVaEWhpcoJ5QIo/XBuTRvF5AQ7lnKLFFPcgGI3bdOSQoIyLNiP8L
	 fsrDpjMVi5jTWEgrIJ8oE9CXz4VIehlPEdlAg8gDECqOpqc53KcKDpsH+yawPYBeGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDSo5k0Z;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10A5606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDSo5k0Z
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso2514513a12.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 09:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133416; x=1798738216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XztMNFUe9ysC3krKEuBPVX+b5cvHVi5qbKMM0o15OyM=;
        b=zDSo5k0Z84fLnQDashxwOgegB8QrUSZQVvuqTNrXrc7slDeRdwu+4Kmg535QUzwMvb
         M8sbO/Bk75DDHpBh6SoI710Tnyo7BE4YLiL8VAaE86kPMj3/MTFZOn+1olZEwYeWNEDb
         z4nnucLdBpah+NU2nZeOySX53ktAHLlXUsFsXMi9h61ijbFk4/1MkUcU2nIfzjN6dFtO
         yqe7yo1ImYdGmSvTIAFsVFdmaLe0AVmSitymEO5PQYsZyarpwKnH+O58Tf0kymdQXFgr
         Cp/jP59jVyJr0RfkwHMhTOhtFuipoR64m42zRtzYH4hccUP3fqMEXO97OarVT2mE25I3
         yWdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133416; x=1798738216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XztMNFUe9ysC3krKEuBPVX+b5cvHVi5qbKMM0o15OyM=;
        b=UqqsEz9wEue/9Kh/ThKA/XFLAw3UoxWYGOj4Dbhmrlz7rRUW1gqtByoR4j0zNKfgyO
         idFxpHAcsCtZmgYBXYdsoxAsibnXdiKE5Nkbhtt71JVYryq0eO679ZTU9lm2i9ehKeZC
         2PftSOjfKYjTo0sdJJ65BiFz0FSnevRSCuMkw86ukgZQSJj2tN92gPPnHlaW10stPOUM
         X0uV4AxoHgxrVSG0Ip4IRqd92Jofi+R2WGWqzQHSP63/PvTqMQJFTGRcNFr9YPQspaP+
         vriJzKglw29RdmnZ26fWnI/ZqdTzApQv4saK+idFJv30jleY0j8pcxeprU7vqNcLEJ/W
         YKDQ==
X-Gm-Message-State: AB4q+uHTiGX42p3xtw+6fzvNtEU4EogyyGeEEOdaXEK+Vt4yvETqjUOs
	yKaghAj7OUMq6bCwCS4fWItaz/v0LCvBFKiWemZ1Qz26GWIlunvX12FX
X-Gm-Gg: AZFdTZdFD3+7w6o6z86gfKd8l95SGJTIF7es81L1N9QBopjR0zkviaVlra3NjzrURRC
	eoofwSlJaaiyC8R2+W2QKRFRM/FqcxH8nGh80fyDaKXMOSjl7z1ly8H9mA1BldBaPZS09aDT4iD
	l7TnMr6jv9zsry30wLtZ2SGDH1SvZA94x9AM27gI8DJcTpz9RVUSoHD92Ng1QztRNoY1ObwVgFO
	LjZ/rIzRoK/AVb/XAmG4ks6O+K1+w+PCOd5d2HGMvQaxRFYO7VojujMOKGFO+pZVkt6sFDEEfmt
	UjgzRO4PEgT3Z2HwV6rKIVnRp4MATpnT10MuVLo6PdzvP/Q7HVWGVvyCsVM+2Ueb5udwJSI/9Qi
	0mmgWjkIt/LRBvJjVYYE4ZFCLaBnRrr455ykLNqniPOGe3D5EfmEX1nTjpOqVur7Ebf7Cyp78qv
	Rl8tyIC6VKyVRxV0Ml2rteyOtbDOjx6bftUMpAxB9nZQVFhqrP6jSroiXVd8t95zoV5UKq+HM5Y
	oXJtNEEbouyr8j0n/CebmMOgIO259D/wSLhlGt4LRzN/LmX3oxyW6xON5LmcPSw6WCQ2dH1umqJ
	J6KSTGf74wEdyWuPq07nXU7K8HlevsEcOWU18brPymGXV2UgUQBvko1pSbALe0k2moIQ
X-Received: by 2002:a05:6402:1d4d:b0:6d4:bb14:6dd8 with SMTP id 4fb4d7f45d1cf-6d4bb147220mr3165114a12.21.1798133416193;
        Thu, 24 Dec 2026 09:30:16 -0800 (PST)
Received: from cachyos-x8664 ([62.217.142.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm4071967a12.5.2026.12.24.09.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:30:15 -0800 (PST)
From: Javid Guluzada <cavid.quluzada.corp@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Javid Guluzada <cavid.quluzada.corp@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15-da0xxx
Date: Thu, 24 Dec 2026 21:30:08 +0400
Message-ID: <20261224173008.4638-1-cavid.quluzada.corp@gmail.com>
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

The mute LED on the HP Laptop 15-da0xxx (PCI SSID 103c:84a7, ALC236)
never lights up. The machine has no quirk entry, so it falls back to the
HP vendor-wide ALC269_FIXUP_HP_MUTE_LED, which looks for a
"HP_Mute_LED_%d_%x" OEM string. The BIOS provides "HP_Mute_LED_P_G"
instead, so no LED is registered.

Toggling the pin VREF with hda-verb shows that the LED is wired to pin
0x1a. The existing fixup for that pin, ALC269_FIXUP_HP_LINE1_MIC1_LED,
also registers a mic-mute LED on pin 0x18, but toggling the VREF of pin
0x18 lights nothing on this machine. Add a fixup that only handles the
mute LED on pin 0x1a, and use it here.

Tested on the affected machine with 7.4.0: the LED follows the Master
playback switch.

Assisted-by: LLM
Signed-off-by: Javid Guluzada <cavid.quluzada.corp@gmail.com>
---
Changes in v2:
- Add a mute-only fixup for pin 0x1a instead of using
  ALC269_FIXUP_HP_LINE1_MIC1_LED, which also registers a mic-mute LED
  that this machine does not have (reported by Sashiko AI review)

 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343..e5f4ef6 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1375,6 +1375,12 @@ static void alc269_fixup_hp_mute_led_mic3(struct hda_codec *codec,
 	alc269_fixup_hp_mute_led_micx(codec, fix, action, 0x1b);
 }
 
+static void alc269_fixup_hp_mute_led_line1(struct hda_codec *codec,
+				const struct hda_fixup *fix, int action)
+{
+	alc269_fixup_hp_mute_led_micx(codec, fix, action, 0x1a);
+}
+
 static void alc236_fixup_hp_gpio_led(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4425,6 +4431,7 @@ enum {
 	ALC269_FIXUP_HP_MUTE_LED_MIC1,
 	ALC269_FIXUP_HP_MUTE_LED_MIC2,
 	ALC269_FIXUP_HP_MUTE_LED_MIC3,
+	ALC269_FIXUP_HP_MUTE_LED_LINE1,
 	ALC269_FIXUP_HP_GPIO_LED,
 	ALC269_FIXUP_HP_GPIO_MIC1_LED,
 	ALC269_FIXUP_HP_LINE1_MIC1_LED,
@@ -5150,6 +5157,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC295_FIXUP_HP_AUTO_MUTE
 	},
+	[ALC269_FIXUP_HP_MUTE_LED_LINE1] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc269_fixup_hp_mute_led_line1,
+	},
 	[ALC269_FIXUP_HP_GPIO_LED] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc269_fixup_hp_gpio_led,
@@ -8026,6 +8037,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	HDA_CODEC_QUIRK(0x103c, 0x8486, "HP Pavilion x360", ALC295_FIXUP_HP_PAVILION_X360),
 	SND_PCI_QUIRK(0x103c, 0x8497, "HP Envy x360", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x84a6, "HP 250 G7 Notebook PC", ALC269_FIXUP_HP_LINE1_MIC1_LED),
+	SND_PCI_QUIRK(0x103c, 0x84a7, "HP Laptop 15-da0xxx", ALC269_FIXUP_HP_MUTE_LED_LINE1),
 	SND_PCI_QUIRK(0x103c, 0x84ae, "HP 15-db0403ng", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x84da, "HP OMEN dc0019-ur", ALC295_FIXUP_HP_OMEN),
 	SND_PCI_QUIRK(0x103c, 0x84e7, "HP Pavilion 15", ALC269_FIXUP_HP_MUTE_LED_MIC3),
-- 
2.0
