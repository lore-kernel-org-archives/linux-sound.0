Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726287;
	b=mNIz0js1nRqYWr7obTcG+VRHOc7fKX7dc1+K8/GunUNnDINssMeTyWzpPsZz73VoZ7QR
	 eDOzT4JD/8ObZ93IUvC8Bnmlmi9/f0s/1lWGR7v8Gh4mjkQTpphuhV8jL5074+/XccGT8
	 WMjCh9YsiGAe12/F2+wBqRab4OCC+eS9HAAQ6Sw0fZnSCb433tIjsYhvpDRQAoXJmv9qc
	 +hCCCw2T7bYIbXdDGQo6NFf0UjBm2jqSg3AV2Jxa+YXCUNafyCyqAu+psvPOGOqNyTyiS
	 rRvbNZpDNzbSMuetiIHp+j/0MxFS+Y+dhIjloMdMsPvPnW0xdX/DeUPcjGO3zN529Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
	b=BM3QMHyqgoUZ4HGxQyVYUa+tmZUa48brH/zFh/cBk/0TwpzzcsOF1sJQMH+R4L0JvW9g
	 dNXX5zcc1NfaATXQFMY1U/29oWzUPtW5TYaN0cnCzmqRXkd+1KfeUtO03PKi9wTRmrtow
	 eM0YfIyHzVulgkQcV+wcV7xnXBSnYccY0QTaHiay7NSwFNnrLdMe5hggfmbe4ly70wyAv
	 NBg0WfObjUXynzqloYNYYklBI9TkbgF/uf7fD1vGQiZV9a/Ln5YRB27vPSvGz+RYh6uJY
	 3Dux5QgJ+bemyV+G/bLRuUIv/3ehqvgkm5p3ESQ01jnRXq/mYoVgYxI2yHpYccfPLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCCQ34Tc;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1E9606A332
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 00:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCCQ34Tc
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56ac34384bso447909766b.0
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 16:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726285; x=1798331085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
        b=jCCQ34Tcn7IuxOAKk+OKr4i7pqhYOHEnh08LMKTmc5snZbePuiUQ30JHyEBEGE3C9m
         913Vrf4n6twXW9sddl3MjP6sHnFO0Nu4FyDh6kvC4BYj6BXIqkPbd9L7UtY2YDjc1aRr
         mMRolKopNg43Uzwv2HZpSR4FNzaXy4voxXCKBl59wzTcM1aTDYPEECPPp59yNUslVcCt
         tZLsKR7qSLIPDgdUpKx/RfLzveQsMgM5ub1Vu9O+9EneWBnx6CeCvwbSDCqTuv35fzDu
         3cRDGRS943lFbi8h0f5bhUL5QWT7yXuug/X6LezKerA9Kkrb6dRSz40ESJhrdajeyozT
         MgWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726285; x=1798331085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
        b=FUBRg7aMa5zLe3iuiLbZcDPxUPuS6XVtH897LPRM5gIqaMgDq+3b5uf/5UA1wU/KtZ
         9anHYyDA2x1MM/QB0IA8WF0lurA9HAADSmJqSQyjXF0NQ9CK/eLYZinB3Lw6XAcU0c75
         Wu9lIssVSNTbIrXMhZzNuCIpkXwRIm9rD/Nfz3rJ6ntsGMO4NjGewl7AM/YhqNThfWFG
         tRlWJgJjP7dx7k6rUdcJOnl8vPEH0GINxs0ECTO8lazR0X0kcUxFqvvqiHT2mfD85tVh
         2sYrdlwPKueCD8+mBh3ING29cIsmtWLOukYm2RDpUdsqjHWlcd851iPQqcbJHVwneWSH
         FTuw==
X-Gm-Message-State: AB4q+uGxjpckrdWgeJnkoMQvbCyxcbJ5lzYHDJspld21xK07wT4n9ooL
	nSQFGLMfnZpgJFicYek6fKLxpBg8arSkXDn3eu67enYNIdCsN52CzJtnYSoIWcUlkw==
X-Gm-Gg: AZFdTZcpcU/m5NXGOwjCfEar0fRpwOLlYWF0j6ZTuTpvUy6IiutUXbTb35d7ZPOQojR
	MtzAzVD76V88HvLvaRgWphu0oob45Fm9lmfawC7rrJaQiuj1WhZ9+KHi1dBK/9Iq5Sv2gPqpivw
	Z8xT2GmN5fBD6LAaSoTrVhR5s30b/HzYHNAmZ99xseQhL6jkvckIBAon25hW0HxH8/QsuXrtUzD
	inE+w9wa2LF/VXjhlGxI+cDS+cln1kITjSQQ5l5/pqBn0+0XdmZdKbC6pHsMBE3EuyxK4inGuo2
	5MacA+QXCYZU77RqU0X9DnUiJUPvpaYvr6SSk9j/lhL70IYJkSU4lFzsY9/wHe9VkVj1Xmgt8br
	Jyy8vmXEoGjdeyuffLyQVWS8I60Qop6QHVdoJozN11OKtsuK8mjD6A39KlXG9GVimK2iAXlNtZ4
	eEA4J7F3uzCTEmiuFNXQ4E/cRHeEHjeqcCv7zaTRWZMkv/iLSXbQ549oFHF82w9YHE15sEOwEQk
	pRyOIomq7MFsoa+EWSYiUZxKN8VBh2fqNO9HEw08l0mrvEjEwt8DLCkkgYBp6dBdvMYeLGVqfh5
	Xz9ixDrvGyMBe9GDrQv+mQ76cV9ybiXP8dWT28DB5ujXrH6l9Co2iCU/6jodBeqA
X-Received: by 2002:a17:907:1c90:b0:c1c:4a80:30c4 with SMTP id a640c23a62f3a-c599c65c574mr139752166b.11.1797726284950;
        Sat, 19 Dec 2026 16:24:44 -0800 (PST)
Received: from lilred.bigeye-becrux.ts.net ([79.142.232.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm70249366b.51.2026.12.19.16.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:24:43 -0800 (PST)
From: Frederik Popp Bak-Hansen <frepbh@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Frederik Popp Bak-Hansen <frepbh@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on Acer Nitro 5 AN515-56
Date: Sun, 20 Dec 2026 01:24:35 +0100
Message-ID: <20261220002435.17032-1-frepbh@gmail.com>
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

The speaker mute LED on the Acer Nitro 5 AN515-56 (ALC295, PCI SSID
1025:152f) never lights up. It is wired to codec GPIO 2 (mask 0x04),
active high, which was found by toggling each GPIO with hda-verb.

ALC285_FIXUP_HP_GPIO_LED uses the same GPIO for the mute LED, but it
also registers a mic-mute LED on GPIO 0, which is not known to be wired
to an LED on this machine. Add a fixup that only sets up the mute LED.

Tested on the machine with this change applied to 7.3.9: the LED
follows the mute state, also after suspend and resume, and the speakers
and microphone still work. Headphone output was not tested with this
change.

This patch was prepared with the help of an AI assistant (Claude Opus
5.5) and tested on the hardware by the submitter.

Cc: stable@vger.kernel.org
Signed-off-by: Frederik Popp Bak-Hansen <frepbh@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..7b53bd1d2 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1431,6 +1431,12 @@ static void alc285_fixup_hp_gpio_led(struct hda_codec *codec,
 	alc_fixup_hp_gpio_led(codec, action, 0x04, 0x01);
 }
 
+static void alc295_fixup_acer_gpio_mute_led(struct hda_codec *codec,
+				const struct hda_fixup *fix, int action)
+{
+	alc_fixup_hp_gpio_led(codec, action, 0x04, 0);
+}
+
 static void alc286_fixup_hp_gpio_led(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4566,6 +4572,7 @@ enum {
 	ALC256_FIXUP_HONOR_DRA_XX_HEADSET_MODE,
 	ALC245_FIXUP_HP_ENVY_X360_15_FH0XXX,
 	ALC287_FIXUP_ACER_MICMUTE_LED,
+	ALC295_FIXUP_ACER_GPIO_MUTE_LED,
 	ALC274_FIXUP_HP_89E9_GPIO,
 	ALC274_FIXUP_HP_VERBS,
 	ALC287_FIXUP_AW88399_I2C_2,
@@ -7446,6 +7453,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC2XX_FIXUP_HEADSET_MIC,
 	},
+	[ALC295_FIXUP_ACER_GPIO_MUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_acer_gpio_mute_led,
+	},
 	[ALC274_FIXUP_HP_89E9_GPIO] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc274_fixup_hp_89e9_amp,
@@ -7566,6 +7577,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1430, "Acer TravelMate B311R-31", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1466, "Acer Aspire A515-56", ALC255_FIXUP_ACER_HEADPHONE_AND_MIC),
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x152f, "Acer Nitro 5 AN515-56", ALC295_FIXUP_ACER_GPIO_MUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
-- 
2.56.1

