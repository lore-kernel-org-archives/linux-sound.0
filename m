Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848035;
	b=bPeHJPdaHiX34ir2kSXohzQqBuC304jUBqitWrlLvtEbWtK6yayLd8zi2iTN74vW5o3Y
	 6NJd2nvp0RSdwfxsXw//6+QKkAXl/VN1iFcnrxEmyhaTDZWU7rXSqwpS9mV2IYrsP6f/o
	 Jm25gXxxe8yHf21T8m1toGnwlXiAl3xxG7u9DyUtA1u+SOGuDY2/2KBIiJ3o8r7hoePVP
	 LXsKBWtONtPQeVhKintzPCPjG9lFJWV5YU0iPhNHRWnbAINdohaTm1t0uBipmlUE6a/et
	 n3/n3ka2opHjg0pvcl65dufr+DfPXUNO7dE+G3opgvW7w9jeJb44BuxEZua0lcOcJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848035;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6qg2ulaDBni7F92PraiO+N8glc07NiZ+ZM9P3Oumks=;
	b=wyUgu6vQygCYSYyxMQ2JOaps4ddCuvPzVx9xcmgOZCgt7bz/gusrrnVkjyd0Rhjouo1u
	 NOtUgqAO/0BrorZfeEruSNQib8ZuUAQx/tCFZVPG0dh7zXDiiyAfSJbL6XFtGy+uQEc9y
	 RARu0pzHQjH72247O+NHm3qCiXsUMnm4+HqBbvEo21v1jUTA7wlSq+Wznds7vKFni4m8X
	 Eu2xUEISzGZVuKEOSDfjIYDnobSXq8r5fwO4BYuGQj1OYbcACwxBO8wXxGYU6orThac7K
	 haQNxD3BUy1WrDu4sLyKdwtPz1jc2fwPLgN/JWudJon0EN+dt5H2U54eJrNZVRG+/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8C9606A681;
	Mon, 21 Dec 2026 10:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8C9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 355f5580fd2711f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:af46ad7b-32d4-4ffa-895d-36861e5cb2f8,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:c109577d2b32ec58ec3bf772d6e758fb,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:nil
	,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:
	1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 355f5580fd2711f19a56ed5b684f684d-20261221
X-User: aichao@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <aichao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 111034033; Mon, 21 Dec 2026 18:13:46 +0800
From: Ai Chao <aichao@kylinos.cn>
To: perex@perex.cz,
	tiwai@suse.com,
	zhangheng@kylinos.cn,
	dnaim@cachyos.org,
	damien.dagorn29@gmail.com,
	kailang@realtek.com,
	habilerenturker@hotmail.com,
	sean@starlabs.systems,
	songxiebing@kylinos.cn
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ai Chao <aichao@kylinos.cn>
Subject: [PATCH v2] ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42
Date: Mon, 21 Dec 2026 18:13:40 +0800
Message-Id: <20261221101340.2609465-1-aichao@kylinos.cn>
X-Mailer: git-send-email 2.34.1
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

The Haier Boyue G42 is built around a Zhaoxin ZX-E/KX-6000 SoC, and
neither identifier the existing PCI SSID quirk keys on is specific to
this machine:

  - the codec SSID is 0x10ec0000, Realtek's default (Haier did not
    program a custom codec SSID);
  - the HDA controller PCI subsystem is 0x1d17:0x3288, the Zhaoxin
    KX-6000 controller's default subsystem, which is shared across
    Zhaoxin-based machines and has already been observed to make
    SND_PCI_QUIRK(0x1d17, 0x3288, ...) match an unrelated Zhaoxin
    machine carrying a different (non-G42) ALC269 codec.

With both SSIDs generic, the only G42-specific discriminator is the pin
configuration.  Replace the PCI SSID quirk with a pin quirk entry in
alc269_pin_fixup_tbl.  The entry is registered with match_all_pins=true,
so it matches only when all four connected pins (0x12/0x14/0x15/0x18)
equal the G42 layout exactly (association and sequence ignored) and every
other pin (0x17/0x19/0x1a/0x1b/0x1d/0x1e) is unconnected (0x4xxxxxxx);
the 0x10ec subvendor is the real codec SSID and cannot be narrowed
further.

Also switch the fixup from ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS to
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE.  VCOPPERBOX_PINS was borrowed from
the Acer vCopperbox and overrode three pins on the G42: 0x14 (whose BIOS
default 0x90170120 is already a valid internal speaker), 0x18 (headset
mic without jack detect) and 0x1a -- which reads 0x411111f0
(unconnected) on the G42, so the override manufactured a phantom
line-out node.  The G42 only needs 0x18 as a headset mic without jack
detect, which ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE provides; it chains to
ALC269_FIXUP_HEADSET_MIC exactly as VCOPPERBOX_PINS did.

Switch to SND_HDA_PIN_QUIRK matching on codec vendor ID 0x10ec0269 +
codec SSID vendor 0x10ec + the machine's specific pin layout:
 NID   0x12      0x14      0x15      0x18
 Pin   90a60140  90170120  04211010  04a11030

Fixes: 7ee5faad0f8c ("ALSA: hda/realtek - Enable audio jacks of Haier Boyue G42 with ALC269VC")
Signed-off-by: Ai Chao <aichao@kylinos.cn>
---
Change for V2
- Remove fixes for spaces/tabs.
---
 sound/hda/codecs/realtek/alc269.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 618ff25eff18..d9ed7b2ea235 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8382,7 +8382,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1d05, 0x3033, "TongFang X6SP45xU", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1d05, 0x3034, "TongFang X6KK45xU", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1d05, 0x30ba, "TongFang XxAF5xxx", ALC2XX_FIXUP_HEADSET_MIC),
-	SND_PCI_QUIRK(0x1d17, 0x3288, "Haier Boyue G42", ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS),
 	SND_PCI_QUIRK(0x1d19, 0x0006, "VAIO VJS131", ALC233_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1d72, 0x1602, "RedmiBook", ALC255_FIXUP_XIAOMI_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1d72, 0x1701, "XiaomiNotebook Pro", ALC298_FIXUP_DELL1_MIC_NO_PRESENCE),
@@ -8837,6 +8836,11 @@ static const struct snd_hda_pin_quirk alc269_pin_fixup_tbl[] = {
 		{0x14, 0x90170110},
 		{0x19, 0x02a11020},
 		{0x21, 0x0221101f}),
+	SND_HDA_PIN_QUIRK(0x10ec0269, 0x10ec, "Haier Boyue G42", ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE,
+		{0x12, 0x90a60140},
+		{0x14, 0x90170120},
+		{0x15, 0x04211010},
+		{0x18, 0x04a11030}),
        SND_HDA_PIN_QUIRK(0x10ec0274, 0x103c, "HP", ALC274_FIXUP_HP_HEADSET_MIC,
 		{0x17, 0x90170110},
 		{0x19, 0x03a11030},
-- 
2.34.1

