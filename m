Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775905;
	b=PkP7PIoVjCDV1f4/TvAp0VK1KgVpAPdHUzEJYV0ci8uH9mKhjNKwTvseGpGw0hluTBl9
	 zvBWyvEbw+bvWYtBXVDHAmb3VHykmIBZbHFcEIpTRy4YkGdMEfMx0WqjospesYVIOrwjE
	 KxT9noLyoLgTEbwT6I5x/wYlThqnjmyKcEgSXLLhSIoeZe6ppr6hvt81f31ZplqA0JGUE
	 JgacSrUW0m9R1HTDet0pyJNXjJAIJV6evaZG7uIJSTaQm23uwRAU4JLqvbvBFz0/hu+b6
	 yNuJ4tac0YCKEUfuCMSmwSTooc+gX3W95X+ygvKGbD4UME/Q/OvQKgHyEYbZ12AQxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BvPH5CLV/RtsINeaNOhFPwy5ybgmfthZKbp0nABCng0=;
	b=r3EjT4PjQmhJOjAxZm+DLCzulB3Vn+MAxjVesft3z14YN51WDV1h1iIA52Oy9Fa3AazG
	 CzEjeFHhbvCCgp+izioW6zkLcaadpyHkCDX++5v/DFERnjCYqipjewij7EG5Y2GIKwc2s
	 HrTPLcI1DD9+lNE4Lz7vGzibzjUG3vfAMs75kQx7644Ar88ZleYXaE42jdCBGFpWJMCZA
	 MaiDtXZ6VAAisJKl2sG73Rj31aVQA82p0XGOmkC3Oq06MdYwLMncGXeeslIOKfwhOO3sx
	 jdXx7L4IqRjQCn34htF7RPhKDGn2V/4w8sdCUHx11ihaDQS7kWE+Uz9t+8G0JVWySaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep42DGpy;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FDF606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 00:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep42DGpy
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04ad2c46dso2627255ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 16:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796775904; x=1797380704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BvPH5CLV/RtsINeaNOhFPwy5ybgmfthZKbp0nABCng0=;
        b=Ep42DGpyMPffwMxBWFphp3JOW9wVXNR5liv35WPD6ULqljWJrAiL+FtsQQtUF/wPTQ
         UFvp/Fm1UEBvzskvcpO5ZriJ1zeZasA8gN6HeSovGW0WIAf0hd3r7FSaGktyU5boNgJY
         3F9N6b3Y9Jou6tCYH5dtv608d40TbeJDtK5mW51GGB0VcyUHR9IZEmYGULCh2uDg3eJK
         kA5YXpsj00/7IXrY2yqDpcjLp+4oh11fp3tJvKDAO9R7LuvVkcdpfHQGEyoF3rEavYIj
         rgobdGXGjFmalw1DDroqRUp8mbeCTrZ0VfUuXwUxzArcWL7zi10lrbzrVf4sz4Aesz58
         Ll4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775904; x=1797380704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BvPH5CLV/RtsINeaNOhFPwy5ybgmfthZKbp0nABCng0=;
        b=sTz5HyxjRA+fbxpzNXJpnxTCLMNLWwb4avjU2PnN//80KoeyJTiACEiRm8t7brYS2n
         9cMnILl+X92n1TuXFXfV+vM3s3gM3w6+3KjtOCbDGuKW/sCqvGNAbNiy1h26YuFwP/Gv
         JHawvegUlKXdlJ4Lo9Dyrl8JAy90C7WvPtrIHreJ3A/MQUFevSY1TMqMq9TNry0PFhdI
         z1PWhy9yJ/Dbe22dvUAwZjjHYpm70Gy+XoXeFM6s7QBg4BM0Jr2b9ePcU88GHqYF/8co
         P0OtnnMLIUc6F8hNnq84PBbcipeY8qVIg7KcZ/gCl6Ycdr6RuwZk6O18tP6YqNicBW2P
         yUWQ==
X-Forwarded-Encrypted: i=1; AL+hErGNA/AYBaCkufC3G51dYFG5lbtjoWYuoNmimNIdE9+YjPnIQIRHOWVzrCJuPIvygvNRIXGL14bFJnZxmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEg4eApdrO7d/N+0uCyZxaMGFRYznhiUbhY0DvApWNFwzPLvFs2
	ZEzGq0Icy2u/5/aafaL9OZ6G/aOnHUiFJSiB2gVadwBoF7hE6UW1zKKz
X-Gm-Gg: AZFdTZeonZyEWy9p+Ust5HmrhD24RIKsAvF1UU/gcNOZ08/jSZTKqmrKOsOsrBuWMxb
	Fkm5QCMLP5kNk+faTEKzIqjkn8SObiDN4W8HP+MqpamCfdiRpf24HhgPKTIvPFyigApD4J4LmHK
	kmi1jKxxMy4HrEhcSfuodczw57Hn+2ZK2FEY777Jsqfhe1v7dI2YhEuQsBNgOL3vag63eeaMIlY
	zUDGkTiK0RibJHfu8KpQrkAK/1/ucNQiijhqcirYQ2t219vnY3co+pOq8T1kKkjY+pC8VvGPNyY
	CZOOF8uIS5Fl/5CNTWx38MF8LONX9RU9JrKeCU+DLcfVFA9bA1GYV6Dt2YsBczLUKNMBt0Ekwyq
	UN6WHMiQInZ4m7yZ9fyxDmv9VtlfX+RHzMCAw8h/IxBmuPRVf7S+sJTzaV63ngl/gQZhG1xAX+P
	rTeH4/C7EJXC59k9NSsM8bxK8H9Vu6DlLelomf/1G91hINLgSjo4/fyaXzDhJHeYf7PblT9fLlY
	cvjnUIYaCuGShDi24WoHoNi7JNZf8z8Fseet8yVAo2a2CscvVcxFvf0pUxRJTmEwA5cZ/rSTpJn
	OR9f4WCJQNslqgi85CHGSRHhE7WvLhFUg/OurkcEK8lD6lB24o+bx8bRBLcynKVp0QvP3I2PMg=
	=
X-Received: by 2002:a17:903:1c3:b0:2ef:e28e:8f17 with SMTP id d9443c01a7336-2f42c55f4bbmr10906005ad.49.1796775904417;
        Tue, 08 Dec 2026 16:25:04 -0800 (PST)
Received: from acelan-Precision-5480 (211-75-139-220.hinet-ip.hinet.net. [211.75.139.220])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm4134675ad.6.2026.12.08.16.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:25:03 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Add quirks for new HP HDA audio platforms
Date: Wed,  9 Dec 2026 08:24:56 +0800
Message-ID: <20261209002456.282347-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Add SSID quirks for unreleased HP platforms that use HDA Realtek
codecs.

- Intel-based 14/16 inch models (0x9038-0x903d, ALC3247),
  including the 5MP-camera SSID variants -> ALC236_FIXUP_HP_GPIO_LED,
  as on HP EliteBook 6 G2i
- AMD-based 14/16 inch models (0x904c-0x904f, ALC3247) plus the
  shared AMD audio SSIDs 0x9050/0x9051 ->
  ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF, as on HP EliteBook 6 G2a
- 13 inch model (0x8f2f/0x8f30/0x9035, ALC3247) ->
  ALC236_FIXUP_HP_GPIO_LED
- 16 inch workstation (0x9032/0x9033/0x9036, ALC3247) ->
  ALC236_FIXUP_HP_GPIO_LED, as on HP ZBook X G2i 16W
- 16 inch workstation (0x9068, ALC3315 with 2x TI TAS2783A I2C
  amps) -> ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED, following
  HP ZBook 8 G2a

Without these entries the codec gets no fixup, leaving speaker and
headphone output silent and the mute/mic-mute LEDs unconfigured on
these models. The quirks have been verified on hardware.

Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
Resending: my first submission from my @canonical.com address was
rejected by some recipients due to Canonical's DMARC policy
(p=reject) and may not have reached the list. No code changes from
the original posting.
---
 sound/hda/codecs/realtek/alc269.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 5c3b383bb618..01bdc7d85e0e 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8171,6 +8171,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8f0e, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f2d, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f2e, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8f2f, "HP Cheddar 13X", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x8f30, "HP Cheddar 13X", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f37, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f38, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f39, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPIO_LED),
@@ -8185,6 +8187,23 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8f7e, "HP Messi", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f94, "HP ZBook 8 G2a 14", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
 	SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
+	SND_PCI_QUIRK(0x103c, 0x9032, "HP ZBook X G3i 16", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x9033, "HP ZBook X G3i 16", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x9035, "HP Cheddar 13X", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x9036, "HP ZBook X G3i 16", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x9038, "HP Rummikub 14 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x9039, "HP Rummikub 16 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x903a, "HP Scrabble 14 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x903b, "HP Scrabble 16 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x903c, "HP Scrabble 14 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x903d, "HP Scrabble 16 G3i", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x904c, "HP Scrabble 14 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x904d, "HP Scrabble 16 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x904e, "HP Rummikub 14 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x904f, "HP Rummikub 16 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x9050, "HP Scrabble/Rummikub 14 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x9051, "HP Scrabble/Rummikub 16 G3a", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x9068, "HP ZBook Fury 16 G3i", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED),
 	SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),
-- 
2.53.0

