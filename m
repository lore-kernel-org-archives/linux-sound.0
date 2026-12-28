Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425963;
	b=QS19aewg3aGS/sQgH5jkIkc3Vg1edh9BYtOLK/hlY3ShB84hnuDPobgB1gt+LEpUG1ps
	 QOn7ZzMlpGa+ZVk1nACNqRHSKM5y0wQj6J8pk5xTSrzy2SXRcazFwRDLL9qt8nbqdBTGj
	 7a5ty1JMxtH4x+qZlHXWPBdpbQwxtK7+pj422A1sSjCdlaqR1JvBm54/HFinCda2Loexi
	 ISUn2eVZcxIcgtBcCou+xlZ8vMy0kWih4Mk9USvC9BK2ducIgwI/yGeeTdLrp28nryQ6L
	 cESkcwQNrw4hgivdKXpUov/+/uOlwQexj080tL1sb6gHmIhm5hd1vg08V77OsZTB4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425963;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=h5dRGfGQt4UruSHcV1V9PWzufB+DSkv//GlelSoySh0=;
	b=mp8ZzZ49wDXh1TJA3eVKFwHLWH1VcNogeSwW8ljU1isyV/ovtAUDIfXPUIymus9GAEAG
	 oyLNkHlWm/pALF6lFNC2NZsp/0WGSHHmYMjqf8LCiyqtUi/ulbpB/1r9MkP/4WT8K91VK
	 d5iyfTbMmwTeygFOJjoZrn7LJiDmgF9t92QDJRp0BHlxR4kJZ1o+O40OCNyCJdl8LMnIC
	 PR1+a7jEkcjZu1l5PQDZU/50o2374UY8qtMkV/qujDtOhOUVbvb/X0HxvxkasyMt9NoMf
	 7LJ6tZiV6YkLbCQ3djO3XNbCSYt99DLKM0cWTljGaGX+YKonxXO6AT69ucDR4fQBnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiedada.net;
	spf=pass smtp.mailfrom=xiedada.net;
	dkim=pass header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=Zt+wM6nt;
	arc=none smtp.remote-ip=101.71.155.69
Received: from mail-m15569.qiye.163.com (mail-m15569.qiye.163.com [101.71.155.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E827606A689;
	Mon, 28 Dec 2026 02:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E827606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiedada.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiedada.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=Zt+wM6nt
Received: from [10.64.198.176] (unknown [IPV6:2408:8459:a20:4df5:80eb:5588:7611:f2eb])
	by smtp.qiye.163.com (Hmail) with ESMTP id 726740bfe;
	Mon, 28 Dec 2026 10:45:46 +0800 (GMT+08:00)
From: Xie Youtian <xiedada@xiedada.net>
To: tiwai@suse.com
Cc: perex@perex.cz, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 christophm30@gmail.com, qbarabanov@gmail.com
Subject: [PATCH v5 1/1] ALSA: hda/conexant: Fix speaker and headphone routing
 on Huawei MateBook 16s
Date: Mon, 28 Dec 2026 10:45:33 +0800
Message-Id: <20261228104533.54009-1-xiedada@xiedada.net>
In-Reply-To: <20261228104533.54009-0-xiedada@xiedada.net>
References: <20261228104533.54009-0-xiedada@xiedada.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-HM-Tid: 0aa2ba8a2aa00a37kunm0eb25ec1141fc5
X-HM-MType: 4
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOSEhLS043V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGk5DQ1ZMTkhPQkNJS0
	ofTE5WHQkeHlUCFhMWGhIXJBQOD1lXWRgSC1lBWUlPS0NBQ09OQkEaSUtBTx8dTkFDSx4ZQU5OQ0
	NBTE1KSkEdSR4ZWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=Zt+wM6ntAMcA0rHho36/ahw4fWj6v/6BZXH50IcYosEr1TVFdImK7SZbmtQtvpao9IZ+2xV7RVnoOrnzfs/d9UFTvmklFTQYjiWTLEJG1qOnc1aBOilsTRJ40mIowNhw2dmm1FIWccZ60TU30e6+XVwEhCn4zBPYxLeaOpidlgc=; c=relaxed/relaxed; s=default; d=xiedada.net; v=1;
	bh=h5dRGfGQt4UruSHcV1V9PWzufB+DSkv//GlelSoySh0=;
	h=date:mime-version:subject:message-id:from;

On the Huawei MateBook 16s with an SN6140 codec, the speaker amplifier
on pin 0x17 and the headphone jack on pin 0x16 share the analog output
line of pin 0x16.  Pin 0x17 ignores its own connection select and follows
pin 0x16.  The headphone tap is enabled only while GPIO1 is driven low.
The EAPD of pin 0x17 gates the speaker amplifier.

Set the pin configuration explicitly for both pins.  Pin 0x16 is HP out
with presence detect and pin 0x17 is an internal speaker.  The generic
parser registers the jack and builds the headphone and speaker paths.
The automute hooks select the shared DAC, GPIO1 and the EAPDs:

 - 0x16 CONNECT_SEL = DAC 0x10 for the headphone, DAC 0x11 for the speaker
 - GPIO1 low for the headphone, high for the speaker
 - 0x17 EAPD off for the headphone, on for the speaker

dynamic_eapd prevents cx_init() from turning the speaker EAPD back on.
The ALSA UCM profile disables Auto-Mute Mode and selects the output with
the playback switches, so the quirk installs hp_automute_hook.  That hook
calls the generic HP automute helper to update hp_jack_present, then
applies the routing.

This follows the approach Takashi asked for in the v4 thread.  Tell the
parser the truth first and add only the GPIO1 bit that the parser
cannot know.  Christoph's v2 solves the same machine and samples the DAC
mute states and wraps the playback switches.  This version needs no
switch wrapper and no mutex because the routing follows the jack state
and the parser's automute path.

Readback on the unit verified the routing.  Without a headphone,
0x16 CONNECT_SEL is 1, GPIO1 is high and the 0x17 EAPD is on.  With a
headphone, 0x16 CONNECT_SEL is 0, GPIO1 is low and the 0x17 EAPD is off.
A static connection list cannot express the GPIO1 and EAPD gating, so
the small automute hook is required.

As reported by Christoph for his v2, the speaker can remain audible for
about 40 ms when a headphone is plugged in because the codec reports the
jack late.

The CREF-XX PCI SSID 19e5:3e5f is covered as reported by Christoph.
Codec SSIDs 0x3292 through 0x3294 come from the vendor driver's shared
configuration and are untested.  Only the CREFG-XX with codec SSID
19e5:3291 was tested here.

Tested on the CREFG-XX with SN6140 under the SOF driver.  Tests covered
module load with and without a headphone, hotplug during playback in
both directions with PipeWire and bare ALSA, and suspend/resume.  The
legacy snd_hda_intel path was not tested because this platform selects
SOF through snd-intel-dspcfg.

The problem analysis and initial patch draft were assisted by an AI
coding assistant.  The submitter reviewed the code, understood it,
verified the hardware behavior above and takes responsibility for this
submission.

Signed-off-by: Xie Youtian <xiedada@xiedada.net>
Cc: Christoph Müllner <christophm30@gmail.com>
Cc: Dmitriy Barabanov <qbarabanov@gmail.com>
Link: https://github.com/geniusinsanity/huawei-matebook16s-speaker-fix
---
 sound/hda/codecs/conexant.c | 56 +++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5b5250043..9ae49dc3d 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -315,6 +315,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_MATEBOOK16S_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +889,52 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
 	cxt_mb14_route_unmute(codec);
 }
 
+/* Huawei MateBook 16s (SN6140): pin 0x17 ignores its own connection select
+ * and follows pin 0x16, so both outputs share one DAC at a time.  The
+ * headphone tap is enabled only while GPIO1 is low.
+ */
+static void cxt_mb16s_select_output(struct hda_codec *codec)
+{
+	struct conexant_spec *spec = codec->spec;
+	bool hp = spec->gen.hp_jack_present;
+
+	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE,
+			    hp ? 0x00 : 0x02);
+	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
+				  hp ? 0x00 : 0x01);
+	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0x00 : 0x02, 0);
+}
+
+static void cxt_mb16s_automute(struct hda_codec *codec)
+{
+	snd_hda_gen_update_outputs(codec);
+	cxt_mb16s_select_output(codec);
+}
+
+static void cxt_mb16s_hp_automute(struct hda_codec *codec,
+				  struct hda_jack_callback *jack)
+{
+	snd_hda_gen_hp_automute(codec, jack);
+	cxt_mb16s_select_output(codec);
+}
+
+static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
+					 const struct hda_fixup *fix, int action)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		snd_hda_codec_set_pincfg(codec, 0x16, 0x03211020);
+		snd_hda_codec_set_pincfg(codec, 0x17, 0x90170110);
+		spec->gen.automute_hook = cxt_mb16s_automute;
+		spec->gen.hp_automute_hook = cxt_mb16s_hp_automute;
+		spec->dynamic_eapd = true;
+		break;
+	}
+}
+
 /* ThinkPad X200 & co with cxt5051 */
 static const struct hda_pintbl cxt_pincfg_lenovo_x200[] = {
 	{ 0x16, 0x042140ff }, /* HP (seq# overridden) */
@@ -1149,6 +1196,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_MATEBOOK16S_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook16s_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1256,6 +1307,11 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
 	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
+	SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
+	HDA_CODEC_QUIRK(0x19e5, 0x3291, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
+	HDA_CODEC_QUIRK(0x19e5, 0x3292, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
+	HDA_CODEC_QUIRK(0x19e5, 0x3293, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
+	HDA_CODEC_QUIRK(0x19e5, 0x3294, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),
-- 
2.56.1

