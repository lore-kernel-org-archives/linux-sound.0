Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331793;
	b=pcJdYsV4m6/58MENsuT9seu2VEi+nK3nj8qT7+iQ8rCz7CPJTO6iShbxd3WLPs8y+j9B
	 uq/V3B2t8VG1mVXsgDXmDzth+Qy1o0qpbObcmgyldGUs0INMxL5oVSyAQ6PfeJCk+IiY+
	 qxhI4vlG/YYZRdz17CO/tzTBUF/daw9ges6FBuvO8I3Jk4r6SSHM8IVq7V+3ZP5QL9kmW
	 3Pd1P4E1XKnqclrpT6ylN1lRUJ3fQ+oEJ+udAs+Zr1rP6VyBmdbgMCbqlBV+cJQ9oQ/YJ
	 LcVyTroh28ijvIiLEe/LcXLG82gRfLRRU3c4+JhRUOjSJ5HQTDIs4QZ3Tn2Ll1501VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331793;
	h=DMARC-Filter:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9l7r3YSMLbHv1XaxAuAkaMTPZwtj7aWseA/c4yBGk14=;
	b=YJ/tvOohDQHMQ7Oi/bdURYzLrqkxeJudiCp8bjSP96V3CdLq+BqWUfVC/F6yX061ywU6
	 mZI33RkMyszIynQBZH5iPlPEV+AfJO5ReH+ULHtUY2KkZSKGDQY6CuqD7UOfknPFxm3p6
	 xwG+r5iBhapfeR7Im9DPlA1ozCPAvdJLEDBgjYYc6RcyR6UxVoDB5l1eEZHguuZ+DNHSm
	 53+9Bjt5PhF+I1XGeoZj/X5FgXAMiT4bjwkM1tgdKdiJlwfhfeCm3XHtOblIeuZcy1nuG
	 bTWwbIQhAm2KbnXn62kQJoY0zAeyYaVshHUy+55B+6QO1QQ935M9O0dhMIm1ojwpHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF38606A31A;
	Sun, 27 Dec 2026 00:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Received: from [127.0.1.1] ([240e:341:4d3b:2900:3ac7:3a7d:1fba:7fad])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 91919A0C; Sun, 27 Dec 2026 08:36:25 +0800
X-QQ-mid: xmsmtpt1798331785tcrspqxre
Message-ID: <tencent_F19FDFB95AF76282312A257932571DCCEF05@qq.com>
X-QQ-XMAILINFO: NwebEXNZyX/5Jm9J1vz1zhTrV8Bo8Ru0Jkzdhmg+Nsle+WsscJWRbYpVdmoOGo
	 cHZGXulnKcNRkzyMi6NhTc568yNHEW2LzStHpPjQINrTdv315TMGEQP46V1gMTmTbalVZbRnlUIR
	 DbDH3V4c/sJpch90yW6ILGRYbTWUPfdwS9QoKnyQTn+xAkPFVIGdUJH2Gt/lGAZGAAZxGC+fVtdJ
	 C/ZLa+0z8QTd5NSF1KSagpHAsI3QIlMNQvbaWRNYaVyPWIq4fQEfbnYHWyES/dZXkU4McnA/4aL1
	 qZrMqdiU3FiliWyH1WQxcLj0efP7ddURU+Tp1ZEwQT1Pl+Q48GXrAbC7bfootDj2b9Xjq3+86DBM
	 oHF2g++yGstt/tIZQ4cPybWQ898KKYnI3ZvngGr9Y0ztdSQQQRu/6mnI4v+9VN7pACcOAw5dQGQu
	 of1iiGTtMTUb+LuBka0DgDA10yD9fh9Y+xd330aUaskXVft4RojoAiRnwfc+uYC1FIRT7WYwQLJZ
	 IwWJeV13U7mRr/YRBgJY2lzJ8mjCLnUg+MN0T/3JxS9UwdsT+gZSm3zM85zYPkidzDGIh4Ba/Zbi
	 zmKfqVoMEaSB5zo95xWy0VSST8vHSY9tlunGhLR8hYBB6fwnE83FYyNXCUpGj4S1KYcCjt6cx0hx
	 psQjlH70XIYf4KGfjSCbtZ0LzabzjPnxpUheJrJFeCQWJKjhCopckvT2wMSq7YGyc83YuIAXa2Ix
	 jWq5gfcIoAZU9BBqest/o3B5chTB4JVLdr2Qcuvy4whU14DYWAjNMPzmCqjUalc6nKcTXlvIXjnY
	 gw1s2CUHyNtRcgb3HlkpVx6Tm8V8hlUlDFmcKgFbr/o7HGGXUCIb5Q4Vnswgm7Sjo1a0RztYPHyX
	 CKB2WRyre8iDYM51tUt9Txwmdv7CighpE+C6nHjmNoCq9Iva5HKkm0bDH/frM9+WgpCWzTKWTCs7
	 fqyRbnuwJsxg66sl198J13PCzx0K8L8NNaq2z0bgPZd/cyHlKVs/cqPlrmb5q/UmssY5ZtUUYZgK
	 BcbmrbMUIsUhp/MprI51FW0HdHefdmXEMvHWM+Roo0LqX0cSsNzluIUiDNO+rdIc5vboJePg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Superboy188 <2704706375@qq.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, Superboy188 <2704706375@qq.com>
Subject: [PATCH] ALSA: hda/realtek: Fix speakers and mute LED on HP ENVY 13-ad1xx
Date: Sun, 27 Dec 2026 08:36:25 +0800
X-OQ-MSGID: <179833178510.4301.8890180003918013556@qq.com>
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
X-Mailer: git-send-email-compatible-python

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

