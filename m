Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332165;
	b=wc3nMNWBnhvcsEntgET26CofK0z0ZLm6qBLOPVEvpKF/gXI1D7cdonXq6XhnW2fk8ksy
	 tALO+g+6+xSXK3+pGUcNz2Zf3MlF4hLiFz5VTTwbUeEAVxf0VTvwJdgDuO0VTPOkQCbHW
	 5WthgouCwpOI2kMf4l10Nffrg74gILEt8m8lnuKbchjXN9Zo+CxUX4jfbKkRRh60D5NI9
	 7LWLtaZv42Kj4d5OASNvGv7VSl7V74Q9DWL5qZFtddGLI8JCLmohyZvCBaBy0QCjSZ1Pc
	 bvytTYy1a/uAkC1oM9BAsH55WZC6g8UM/v5zN2v5gQPd0MvHY7/6jyzySZuAvAh8kVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332165;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9l7r3YSMLbHv1XaxAuAkaMTPZwtj7aWseA/c4yBGk14=;
	b=sOqvNS4V5wVrtXeo9px3mOCKwql2VC42XzuJhyY7Kw2hEwcCCycDSHF1Cc9Hlo/EabUX
	 clW00sUAAPMh43aMX4uMuHdMbzS5LNIdueNizixmwXOyjXNOMRFAEk3oPTL11Iswv4eqy
	 RusZaq60FuV/sT9hwNfFtK819QZ9XZazDK91FOQ4Vwmm0c1et6kQ33EQS/P+q8QLuGMNx
	 noFg5Lx2vvbAnalvP79X+FUfhVRgRlaPUxlXQZ3yHMsjKV3nV4qpG5iswWGy/EqsrLDjk
	 0bPAH61837M8lvCR1uurg7gHapD0athEfJZN3MtpWceWSwPYUU6OeTxiRjEIQVnR69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Sim2TV+V;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92297606A31A;
	Sun, 27 Dec 2026 00:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92297606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Sim2TV+V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798332158; bh=9l7r3YSMLbHv1XaxAuAkaMTPZwtj7aWseA/c4yBGk14=;
	h=From:To:Cc:Subject:Date;
	b=Sim2TV+VL9nuBBPBuIMLh6dlSNyWssKopafduDY2w2CKGld6pw8F8s97M06UDMKjg
	 SpkUdNB0sjtbQ/ATyzpWq6KfHHVQk4M2kphnnAP88e3iSP3OWuUtrbju3wnn3LWZyu
	 cRDnUakwL/afIlE0Ao2iAA2vT7cTc/1HUkMTiGQ4=
Received: from [127.0.1.1] ([123.180.45.60])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id AA432073; Sun, 27 Dec 2026 08:42:36 +0800
X-QQ-mid: xmsmtpt1798332156t7ehq3x2c
Message-ID: <tencent_E1AF96DFBA1AE222929122256C9248DDC705@qq.com>
X-QQ-XMAILINFO: M2fYR77PcAoOofLCuSIwbX76E2ryFSc77em/1+/bj9NUCvMdMpzYzwDgwdtOUR
	 mouX+CB+5HotnNg5L9zUwE7PLrVWCQvv8u1yivsgCUUUDfwPZYv5RbdqNltwkWkpgVLXpnka4QL0
	 hVo+z9vEoj9B5PV5BeljxxV7+Fe58sQeu93SQ9hZYpYr3zSuPiuN8J22rPHMuvYRSFazT9MA8Aes
	 +NGfKHIW5EJsi5GTJfu37h+GVwBKSer9oiqOrS9xrbL+eu0nhmgMtv0cTe/6f0x+Dzb72utJI20e
	 CJZ/96IOgJ82cXTxzMyo9lcaf1jc0AYqnKBL5fS+yp4mmxq2bbp812e4Ef0mRqXJW2OUOR3TCmYB
	 QXowxLnN6vBw4VyhkAUjWXxedJL1oACVbiMDEzgOd4r68iWwwbWwkvOqjPOFhEnI3qwj7w8tflQJ
	 9E76jOY2KHgy94j0onBPI+mMDdVX2k1nn9f3Gc6oz6ZXKSaqrbcQxZgKhmSVTyj1JH1SWCkIdshu
	 1jdfmOyn6LU2HZzB4gbjzkHRWd1a1OJa4YAgn2YX9ZVRXdT7oXNiJy8cKhd3IZyCP8EUi3cNcH8u
	 iF5RfKWUAubWs5L/7n3jArUkkhUP7Mk7kMgSkfuka/zK0aYM05K32MIal76YEVvHNqH/WxOYFujN
	 quD7AtQ4RN+7g3h8ul5T38T3AIJcjrpfOyAFIlKUDq87CwjgWijD3DxOYOUPa+sdxsJKmXYmjbtl
	 3nwZMKIfNbaOSHE1f9UoxhNchLK8Y3yb66BNL26L11DCczsEijf+GKKzx+Z9Lc9D6DO+AO0VFqD7
	 ztoHMWXGSs5q6dO5DJvXYIYxmL7KyhK1EsKdLZ/H3M7hfnn1oQClSdsuR6KGZs1cMLhe4yo0NVAh
	 hmSo7dqPrVRGbbIuG8aIM1RdopibJKdEjIzWi0Y6irJLNCSmZbWfLAbn0kkleM6N4xTOLpARUD9o
	 Q+IHUSHz5QFjfZkh9gy7VP8Hu8fdpLUOHS4zLhxowBPF7fJfKf+mo/o9736k6eAKhHPwFwgWTosj
	 pV3vIh9J3583C7LSzMx/ZoZ1u0dcgqyOdY1mdTXnQtf6YQFn90so6A4TYNyUCXgnKOz59NF2/2EJ
	 L6PsFI/Q8Wf2gtpCnNjKJqIv2WBhSI9TLdo3FbDy2Jn1SFssfmJPJL40Z7LA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-USESPAMBG: true
From: Superboy188 <2704706375@qq.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, Superboy188 <2704706375@qq.com>
Subject: [PATCH] ALSA: hda/realtek: Fix speakers and mute LED on HP ENVY 13-ad1xx
Date: Sun, 27 Dec 2026 08:42:28 +0800
X-OQ-MSGID: <179833214803.5239.18006576370615369192@qq.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

HP ENVY 13-ad1xx (PCI SSID 103c:83a8) uses a Realtek ALC295 codec paired
with an external ALC1309 smart amplifier (I2C address 0x12) for its four
internal speakers:

- Pin 0x14 drives the top speakers via ALC295's internal Class-D amp,
  but BIOS leaves its default pin config disabled (0x411111f0).
- Pin 0x17 drives the bottom speakers via the external ALC1309 amp.
- Simply enabling Pin 0x14 causes the auto-parser to assign Pin 0x17 to
  DAC 0x06, which lacks hardware volume control, and leaves the ALC1309
  uninitialized so the bottom speakers are quieter than the top speakers.

Enable Pin 0x14 (0x90170110) and chain ALC295_FIXUP_HP_X360, which
removes DAC 0x06 from Pin 0x17 (sharing DAC 0x02 hardware volume across
all four speakers), initializes the ALC1309 amp via Node 0x20 COEF I2C
writes on init/resume, and chains ALC269_FIXUP_HP_MUTE_LED_MIC3 for the
mute LED and auto-mute handling.

Tested on HP ENVY 13-ad1xx (103c:83a8): all four speakers, hardware
volume control, mute LED, internal microphone, headphone jack detection,
and suspend/resume (including unplugging headphones during suspend) all
work properly.

Signed-off-by: Superboy188 <2704706375@qq.com>
---
 sound/hda/codecs/realtek/alc269.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343..67cd88f 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4561,6 +4561,7 @@ enum {
 	ALC256_FIXUP_HUAWEI_MACHC_WAX9_PINS,
 	ALC298_FIXUP_HUAWEI_MBX_STEREO,
 	ALC295_FIXUP_HP_X360,
+	ALC295_FIXUP_HP_ENVY_13_AD1XX,
 	ALC295_FIXUP_HP_PAVILION_X360,
 	ALC295_FIXUP_HP_CW1XXX,
 	ALC221_FIXUP_HP_HEADSET_MIC,
@@ -6063,6 +6064,15 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC3
 	},
+	[ALC295_FIXUP_HP_ENVY_13_AD1XX] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = (const struct hda_pintbl[]) {
+			{ 0x14, 0x90170110 },
+			{ }
+		},
+		.chained = true,
+		.chain_id = ALC295_FIXUP_HP_X360
+	},
 	[ALC295_FIXUP_HP_PAVILION_X360] = {
 		.type = HDA_FIXUP_VERBS,
 		.v.verbs = (const struct hda_verb[]) {
@@ -8021,6 +8031,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x82bf, "HP G3 mini", ALC221_FIXUP_HP_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x103c, 0x82c0, "HP G3 mini premium", ALC221_FIXUP_HP_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x103c, 0x832e, "HP 250 G6", ALC282_FIXUP_HP_250G6_EQ),
+	SND_PCI_QUIRK(0x103c, 0x83a8, "HP ENVY 13-ad1xx", ALC295_FIXUP_HP_ENVY_13_AD1XX),
 	SND_PCI_QUIRK(0x103c, 0x83b9, "HP Spectre x360", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x841c, "HP Pavilion 15-CK0xx", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	HDA_CODEC_QUIRK(0x103c, 0x8486, "HP Pavilion x360", ALC295_FIXUP_HP_PAVILION_X360),
-- 
2.98.0

