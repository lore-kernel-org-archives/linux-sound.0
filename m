Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798168853;
	b=opxEmwFMSxMbXWpN6LRMGbdyEdRHSqzEoY0NuseE+lsKVEkcNUeQvY/wqxRFRee3HkNZ
	 W1CwHjWIKi2IWbxXP81+NINSyHckPJrTVUnd0so2xJOkhtbLprx1B0a1yDiE8AyPwk/MF
	 vBjRsaUHbPxheGl3p0QwiuvhoiYuf9+AyRW5MP849GvZrKAcnYW68Big7D/qppuQbhIBF
	 kzbdM2Y31/j7A1PXLPm24MEoeHHnz76PqqhrEtBNlAsTfRFVT9ABdkK9fJxueWp8zW8fF
	 IPukaNViL9uGVM6663E43J1qkfkImd3oxAKLdBLooXyfYELdk3kjc7xy9uA+KHfDLBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nmGOE1CGSFN1JHtDE4RmQEOCl+sq3uwSxBGem1Ysseg=;
	b=pQ9dSdA4akzn2ED6A6L8+AjHk3n5oUgAZqL0x+DOi8EIuc1GfNnoL4MOAa6XwhKugarI
	 jDMDuYVottZMJyHXr90pVZtvohTAlyxR6jaSNG7211ZZskRxVEuki/2sXSC9fbJjjKk+f
	 zFZqpW7Ph/WWWgl311pyiGfaSy8ht8E+rtVOc9eieS6z28qt/a+Un458ubAqozSWci1eZ
	 mekzPTvmESzaqsQVMQYUOK8NCvfcu0hcPYIFZjRceBtieyw9vZ6lCA4wfVsdptHC65Pn1
	 GHT7rHBjD1R4FyVvYQuw46c42THHZoOun9Ut7CaD42/F+YggQc/hcZ+QJzqBLXubZXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um5Alevd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F85606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 03:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um5Alevd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798168853;
	b=lLPJQJ/3kYuBzgi5eImJiSO92Mgt6erKKYiB3Wc918hUZw++p+kzzRLKHrbqCd7rT4tY
	 tS8K568JAnTGPLiW/JbU6aeINBivB8UDG+rvBiUcnez6VQb7cbtIe7RcRuLYkfaZXRF/j
	 5hZkrji5t5Q2Bi3Jon1+ECRNuxNt8YjTY0YUpe8hS4XXpfVsDvFGS3MWJqG91Jj1VUg6X
	 U6xkdK28YBWd1gPsjqq4Sxf9mPJPfPpRqbLZOC9Sw+il1f/jrXuAPu9qT9lgzj5E3RvJm
	 6ovYpft+KUG57TUwuiVhEL8M2DImQHAgfMsAWdWixLzmCT16XTSQyT//1zwteTJ011A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798168853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nmGOE1CGSFN1JHtDE4RmQEOCl+sq3uwSxBGem1Ysseg=;
	b=JPw+Z2ZpTduE4aZHW0rYqqv4o/H/wIOoVIetJOFMeNZHyIDR1HAalsiOLht25o8unZb1
	 +EBNiJjJHGchQEi6U1Rd/pXnDcF/QW9oLk0X1x+RnKqEVLeAydOfbeDE/spEHilwJSxNw
	 t29zaUiTcvHqnP/4TWRmrQaJi5cEOu5pxpSnpDlpQIyr+EDTUtyTvnjLANZWM3Eiu2b2U
	 i8nnHziudk+bv/Ib3SxYKizhZjMWf6mij3nRigOCCzg77v15LXoQHmZdRkCNv+7AI1O8o
	 zg5QenOsMwBXj20AlgOSSJXKpy8/gWLyDw06xsC6qAHYbN5pjBVlLI+w3lpyDZU9Cvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB79E1F000DA;
	Fri, 25 Dec 2026 03:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168853;
	bh=nmGOE1CGSFN1JHtDE4RmQEOCl+sq3uwSxBGem1Ysseg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Um5Alevd1m1YiWls6I/Y70ovjgMhz2mD/IW0DwQw2K1JBX66LmUkjQMyA5zFTQ3XV
	 OJERq4pbuvvolBUwjQBe6VMF42vNFYtolKpAQgczBT76PAR2ffk7Q9+VId7CG91MNR
	 jV/6s4zwUGiIrHrsk7zsnye2A79KqWt3LFjQyv5QulU8Kjm0CsJaLwljQaMpfZ0NIO
	 Sph5rSE03UV/FxaDxXjZ7cNa9tSlLLNTHFktDcUVD9WDHAXlfWllWB27MpG/yICFOL
	 80X9Y3QCpRfRk9y5qkGTVYVXNt29kJGfYhFif70wnjKFwl0tKxsbeIy34aGbDJ9Tnz
	 Z855WaP67yCcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CA19577C8;
	Fri, 25 Dec 2026 03:20:52 +0000 (UTC)
From: Zacrain via B4 Relay <devnull+zacryon.proton.me@kernel.org>
Date: Fri, 25 Dec 2026 04:20:50 +0100
Subject: [PATCH] ALSA: hda/realtek: Enable headset mic on Acer Helios ZPD
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-acer-ph18-headset-mic-v1-1-ee66434c45f6@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQBBqjVxEXcfJrRrCWTCtC6
 d2NuvwW761kqAqjY7dSxUtNn2OD23UkJY03sOZm8r0PzvuBk6DyVFzkgpQNMz9U2A0xH9CHGGR
 PrZ0qrvr+fU/nv2253CHzd0bb9gGwSLlOeQAAAA==
X-Change-ID: 20261225-acer-ph18-headset-mic-158d9e0686c7
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, 
 Stefan Binding <sbinding@opensource.cirrus.com>, 
 Zacrain <zacryon@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798168851; l=3225;
 i=zacryon@proton.me; s=20261225; h=from:subject:message-id;
 bh=phfeWSWx10lzUZPmDqcMarGDnC7pcUIMDSGEGTVsw/M=;
 b=wmoORHzKuUIJfzq/wfbGkCR2u/APnHpHEA+2ds/dzUNR3mtQ9QCreaVgbKhEg+1v/rzmXpDCk
 CzxWcEfAtVeBb/HJ2ijSkgf4y0kMPzbvqUKy0Nefd4Fj5kZkqu6kaVO
X-Developer-Key: i=zacryon@proton.me; a=ed25519;
 pk=SbPP//yvw495NXope/OmMV2QneJ55agumRSn28lRHa0=
X-Endpoint-Received: by B4 Relay for zacryon@proton.me/20261225 with
 auth_id=1993
X-Original-From: Zacrain <zacryon@proton.me>
Reply-To: zacryon@proton.me
Content-Transfer-Encoding: 7bit

From: Zacrain <zacryon@proton.me>

The Acer Predator PH18-73 (Acer Helios ZPD, SSID 1025:182c)
uses an ALC245 codec and two CS35L41 amplifiers. The existing
speaker fixup does not enable the analog headset microphone.

The firmware marks pin 0x19 as unconnected (0x411111f0).

Chain alc2xx_fixup_headset_mic with the existing Predator
speaker fixup to enable headset microphone capture while
preserving the speaker and amplifier configuration.

Tested on physical hardware with multiple locally patched
CachyOS kernel releases over several months, including
7.4.0-3. Headset capture, jack detection, automatic device
switching and playback work.

Compile-tested alc269.o against the sound for-next tree using
Clang. No runtime test on that tree has been performed.

The fix was collaboratively developed by the submitter with
ChatGPT assistance. The submitter participated in code
development, review, kernel builds and hardware testing.
ChatGPT assisted with codec analysis, troubleshooting,
implementation and preparation of the commit message.

Fixes: d64cbb5ed922 ("ALSA: hda/realtek: Add support for Acer Helios Laptops using CS35L41 HDA")
Signed-off-by: Zacrain <zacryon@proton.me>
---
 sound/hda/codecs/realtek/alc269.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..83b8f0afa 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4759,6 +4759,7 @@ enum {
 	ALC294_FIXUP_ASUS_CS35L41_SPI_2,
 	ALC274_FIXUP_HP_AIO_BIND_DACS,
 	ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2,
+	ALC245_FIXUP_ACER_HELIOS_ZPD_HEADSET_MIC,
 	ALC285_FIXUP_ASUS_GA605K_HEADSET_MIC,
 	ALC269_FIXUP_POSITIVO_P15X_HEADSET_MIC,
 	ALC289_FIXUP_ASUS_ZEPHYRUS_DUAL_SPK,
@@ -6294,6 +6295,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC255_FIXUP_PREDATOR_SUBWOOFER
 	},
+	[ALC245_FIXUP_ACER_HELIOS_ZPD_HEADSET_MIC] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc2xx_fixup_headset_mic,
+		.chained = true,
+		.chain_id = ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2
+	},
 	[ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -7848,7 +7855,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x173b, "Acer Swift SFG16-72", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1758, "Acer Nitro ANV15-41", ALC245_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1826, "Acer Helios ZPC", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x1025, 0x182c, "Acer Helios ZPD", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x1025, 0x182c, "Acer Helios ZPD", ALC245_FIXUP_ACER_HELIOS_ZPD_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1844, "Acer Helios ZPS", ALC287_FIXUP_PREDATOR_SPK_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1025, 0x1909, "Acer Nitro ANV16-42", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1028, 0x0470, "Dell M101z", ALC269_FIXUP_DELL_M101Z),

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261225-acer-ph18-headset-mic-158d9e0686c7

Best regards,
--  
Zacrain <zacryon@proton.me>


