Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329333;
	b=k1pulM2yP5uy2zZG2Kny5mLDom1nx52aT8fJUCRpWtGbnjXnqcCl7kVeuHptW6/K1+Mj
	 NYCyoC4wpdMve0Y14RtgePl3I0eGiL5zwCISt8MA2ia4o45m2xQBcUXtsvq8gOWsBvFD3
	 nHKG+3aeqXUCkt41+oBNz2odRV9uve++QScE4NXhHuthzeWAFRDSHXs7DiOZZKySYZr9N
	 plNF5RMtWjrFfM0XzmfDXtyHmKwgte+Taw1hQRHFrmHgh+Iqxq1D20aoqSJpDXneWE1dD
	 i/D1GOcGNac/h6lX3L2+cFqN6iXRwZHQL7YuKvI6ZoSQfZyZFmqVC6XYYkTpvcBVRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329333;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lIFObVkhWVsG50MnY7zrv0hnYHHZO3/BZdzcUIajTRM=;
	b=aHMXDRaIzNTSCZ5tQt1Rg69EHMGzYbSBC74bes1g9h2H/tCcBrAyoUjOwFqq5/wnY5zw
	 7/D2qvn9tsPVlMN6Y3vm7HgeR61J8x+3yi7nWYZYY1J87DqSnH5Axx6TJbCbJgyXs5m2V
	 N1q+0fOkLtUxcMF9BAZ7kPSQ6k8hwrGSnRm829Qc88r88dCANMXJHg2a666ThkoDsFX9r
	 7n/CEdf3k0KndOpipaek6a47KyI2sKARyEirBT7Kj8Uf82fBz5QLg2WdAlITt0xDbndOG
	 h6O30M1sggLmkP8cc6uxeDauIFtdnTFbOilAU7uaGghKPLV4Ss4mhGoHf95laLr725Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7EE606A31D;
	Tue, 15 Dec 2026 10:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 8379686cf86f11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ae2ed7d2-8e2c-47a3-8846-674ed40abe2c,IP:0,U
	RL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-20
X-CID-META: VersionHash:7db8b62,CLOUDID:2547f6f87edd16d634447c590fceed0d,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:1|-100,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8379686cf86f11f19a56ed5b684f684d-20261215
X-User: aichao@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <aichao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 836600805; Tue, 15 Dec 2026 18:08:45 +0800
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
Subject: [PATCH] ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42
Date: Tue, 15 Dec 2026 18:08:39 +0800
Message-Id: <20261215100839.1332110-1-aichao@kylinos.cn>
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

Codec: Realtek ALC269VC (0x10ec0269), SSID 0x10ec0000

The original SND_PCI_QUIRK used 0x1d17:0x3288, which is the Zhaoxin HDA
controller PCI ID shared by all Zhaoxin machines -- not a machine-specific
subsystem ID. The codec SSID 0x10ec0000 is likewise a Realtek default
shared across many machines. Neither can uniquely identify the Boyue G42.

Switch to SND_HDA_PIN_QUIRK matching on codec vendor ID 0x10ec0269 +
codec SSID vendor 0x10ec + the machine's specific pin layout:
 NID   0x12      0x14      0x15      0x18
 Pin   90a60140  90170120  04211010  04a11030

Fixes: 7ee5faad0f8c ("ALSA: hda/realtek - Enable audio jacks of Haier Boyue G42 with ALC269VC")

Signed-off-by: Ai Chao <aichao@kylinos.cn>
---
 sound/hda/codecs/realtek/alc269.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 618ff25eff18..fd34be17069e 100644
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
@@ -8833,11 +8832,16 @@ static const struct snd_hda_pin_quirk alc269_pin_fixup_tbl[] = {
 		{0x1a, 0x90a70130},
 		{0x1b, 0x90170110},
 		{0x21, 0x03211020}),
-       SND_HDA_PIN_QUIRK(0x10ec0256, 0x103c, "HP", ALC256_FIXUP_HP_HEADSET_MIC,
+	SND_HDA_PIN_QUIRK(0x10ec0256, 0x103c, "HP", ALC256_FIXUP_HP_HEADSET_MIC,
 		{0x14, 0x90170110},
 		{0x19, 0x02a11020},
 		{0x21, 0x0221101f}),
-       SND_HDA_PIN_QUIRK(0x10ec0274, 0x103c, "HP", ALC274_FIXUP_HP_HEADSET_MIC,
+	SND_HDA_PIN_QUIRK(0x10ec0269, 0x10ec, "Haier Boyue G42", ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE,
+		{0x12, 0x90a60140},
+		{0x14, 0x90170120},
+		{0x15, 0x04211010},
+		{0x18, 0x04a11030}),
+	SND_HDA_PIN_QUIRK(0x10ec0274, 0x103c, "HP", ALC274_FIXUP_HP_HEADSET_MIC,
 		{0x17, 0x90170110},
 		{0x19, 0x03a11030},
 		{0x21, 0x03211020}),
-- 
2.34.1

