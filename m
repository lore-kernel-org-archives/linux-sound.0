Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829414;
	b=dujP4h17CmNV44y/u4U2b+Jm6w7Z55frImczV1Sx94n+MDQ9TUNm3zPg7RO4UstiYk2R
	 Um/zR3dgldc0ben3UmDelMuMCd990aNxnLLCL8F4+BBUvjIe1MfTAkpcQ14uSKUdc9fyf
	 7KBXFWMhWdUIQt16tZ2qCXWm0Y0vulV6Ujo9Cgtbiju8mloNNPZAxd5/ozUA8gM5163Vo
	 /G4IYgRxa7w6CzKxfY1gVoJpycQCeI0hSgWgePVzXFClyNfnNySpuqJa/DVgO6IeQUX0b
	 vn9EjBJJsTXuIU0LTxzu11mSEAouzSFClEh7VJCgZuqw0MSKkTvsXJjQHEDI1kJlp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829414;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=KYuYmcn7E+N3nsstFfyMn/KgaqeD/ip5iyETXJr6Jlg=;
	b=dsHznWjMIPIXvYo4ELL33iPO2kT+ywB2kQaDQqxloQqAiHLGl+uxAtb3NYWfsSADprpw
	 d/jBCXJDjIb9e2CovIW9KHGYWDnzvcOU6gQdIIJhrjHLTAe1AAk4wCDIwixitdBv0JLnv
	 iRkGFW1U5KUkQTYBhBtphYw0t/O/Ttc44SXNkFAVpxfMCMRv/p7YB9hyv9sUXhejCiLXf
	 +UxikyGlxVhJdFWg/Bga1yWSZODKlQbNxdwLAbrzHlDADHzx3FEChDcqjfFBzDhN1YYWv
	 mmkoDzQYTaf1FuSHAHKO4yrTJBm9rXn6dhAPFTDjz+BZEk/toZj5F4sNghGUOlWUxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiedada.net;
	spf=pass smtp.mailfrom=xiedada.net;
	dkim=pass header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=P+OLWeNy;
	arc=none smtp.remote-ip=101.71.155.68
Received: from mail-m15568.qiye.163.com (mail-m15568.qiye.163.com [101.71.155.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B0B606A31F;
	Fri,  1 Jan 2027 18:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiedada.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiedada.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiedada.net header.i=@xiedada.net header.a=rsa-sha256 header.s=default header.b=P+OLWeNy
Received: from [10.64.198.235] (unknown [112.96.63.77])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f75d9ec;
	Sat, 2 Jan 2027 02:49:56 +0800 (GMT+08:00)
From: Xie Youtian <xiedada@xiedada.net>
To: tiwai@suse.com
Cc: perex@perex.cz, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 christophm30@gmail.com, qbarabanov@gmail.com, karatayy61@gmail.com
Subject: [PATCH v6] ALSA: hda/conexant: Fix speaker and headphone routing on
 Huawei MateBook 16s
Date: Sat, 02 Jan 2027 02:47:34 +0800
Message-Id: <20270102024734.56934-1-xiedada@xiedada.net>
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
X-HM-Tid: 0aa2d29650740a37kunme59140ec6184a
X-HM-MType: 4
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOSEhLS043V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ0wYHVYdSB1PQhhOSk
	oZQh9WHQkeHlUCFhMWGhIXJBQOD1lXWRgSC1lBWUpKSVVCTVVNSFVMTFlXWRYaDxIVHRRZQVlPS0
	hVSktJQkNDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=P+OLWeNyGlK3tZDMx4iRPv/milo+9e3B6yCTl0yhX1SauOw2W11oZIXqYn06diNkQFNrH99QHB8Crz1pKJJUhcIOKA6AFbpdaN/g50o0jeL/uJNYaITCZavZFojPMdBkcYRTEnUDApLvfuvoZjF/+gz78v0VXD3mBdU/nN3fB5c=; c=relaxed/relaxed; s=default; d=xiedada.net; v=1;
	bh=KYuYmcn7E+N3nsstFfyMn/KgaqeD/ip5iyETXJr6Jlg=;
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
the playback switches, so the quirk wraps the Headphone and Speaker
Playback Switch controls and selects the output by the DAC mute states.
Otherwise the routing would follow the jack only, and selecting the
speaker while a headphone is plugged in would silence both outputs; this
was reported for v5 by Fatih Karatay on a CREF-XX.  Changing the
Auto-Mute Mode doesn't call hp_automute_hook, so select the output in
automute_hook as well.

The output is selected with several verbs, from the jack work as well as
from the controls.  Serialize this with a mutex, so that two of these
can't leave the codec in a mixed state.  Power up the codec before taking
the mutex, like the Realtek codecs do for coef_mutex since commit
2a845837e3d0 ("ALSA: hda/realtek: Fix deadlock by COEF mutex"), because
resuming the codec selects the output, too.

Disable the inactive output first and enable the active one last, so the
speaker amplifier is not driven from the headphone DAC while the
connection select and GPIO1 are switched.

This follows the approach Takashi asked for in the v4 thread.  Tell the
parser the truth first and add only the GPIO1 and EAPD gating that the
parser cannot know.  A static connection list cannot express the GPIO1
and EAPD gating, so the small automute hook is required.  Christoph's v2
solves the same machine and v6 adopts its playback switch and locking
approach; this version additionally sets the pin configuration
explicitly.

Readback on the unit verified the routing.  Without a headphone,
0x16 CONNECT_SEL is 1, GPIO1 is high and the 0x17 EAPD is on.  With a
headphone, 0x16 CONNECT_SEL is 0, GPIO1 is low and the 0x17 EAPD is off.

As reported by Christoph for his v2, the speaker can remain audible for
about 40 ms when a headphone is plugged in because the codec reports the
jack late.

The CREF-XX PCI SSID 19e5:3e5f is covered as reported by Christoph.
Codec SSIDs 0x3292 through 0x3294 come from the vendor driver's shared
configuration and are untested.  Only the CREFG-XX with codec SSID
19e5:3291 was tested here.

Tested on the CREFG-XX with SN6140 under the SOF driver.  Tests covered
module load with and without a headphone, hotplug during playback in
both directions with PipeWire and bare ALSA, suspend/resume, and
selecting the speaker while a headphone is plugged in.  The legacy
snd_hda_intel path was not tested because this platform selects SOF
through snd-intel-dspcfg.

The problem analysis and initial patch draft were assisted by an AI
coding assistant.  The submitter reviewed the code, understood it,
verified the hardware behavior above and takes responsibility for this
submission.

Signed-off-by: Xie Youtian <xiedada@xiedada.net>
Cc: Christoph Müllner <christophm30@gmail.com>
Cc: Dmitriy Barabanov <qbarabanov@gmail.com>
Cc: Fatih Karatay <karatayy61@gmail.com>
Link: https://github.com/geniusinsanity/huawei-matebook16s-speaker-fix
Link: https://lore.kernel.org/linux-sound/20261228104533.54009-0-xiedada@xiedada.net/

Changes in v6:
- Follow the Headphone/Speaker Playback Switch and select the output by
  the DAC mute states, so the speaker can be selected while a headphone
  is plugged in (reported by Fatih Karatay)
- Serialize the output selection with a mutex and power up the codec
  before taking it
- Disable the inactive output before switching the connection select and
  GPIO1, and enable the active one last
- Don't select the output twice when Auto-Mute Mode is enabled
---
 sound/hda/codecs/conexant.c | 142 ++++++++++++++++++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5b5250043a5..487556b2be7 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/slab.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <sound/core.h>
 #include <sound/jack.h>
 
@@ -43,6 +44,10 @@ struct conexant_spec {
 	unsigned int gpio_mute_led_mask;
 	unsigned int gpio_mic_led_mask;
 	bool is_cx11880_sn6140;
+
+	/* MateBook 16s specific */
+	snd_kcontrol_put_t *output_switch_put;
+	struct mutex output_mutex;	/* serializes the output selection */
 };
 
 
@@ -315,6 +320,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_MATEBOOK16S_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +894,133 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
 	cxt_mb14_route_unmute(codec);
 }
 
+/* Huawei MateBook 16s (SN6140): pin 0x17 ignores its own connection select
+ * and follows pin 0x16, so both outputs share one DAC at a time.  The
+ * headphone tap is enabled only while GPIO1 is low.
+ */
+static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
+{
+	/* The pin control doesn't silence the speaker, only the EAPD does */
+	if (hp)
+		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x00);
+
+	/* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
+	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
+				  hp ? 0 : 1);
+	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
+
+	/*
+	 * The pin EAPD is turned off by cx_suspend(), and not turned on by
+	 * cx_init(); enable the output that is used last
+	 */
+	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+	if (!hp)
+		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+}
+
+static bool cxt_mb16s_dac_muted(struct hda_codec *codec, hda_nid_t nid)
+{
+	/* Muted only if both channels are */
+	return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) &
+	       snd_hda_codec_amp_read(codec, nid, 1, HDA_OUTPUT, 0) &
+	       HDA_AMP_MUTE;
+}
+
+/* Select the output that is switched on, or let the jack decide */
+static void cxt_mb16s_update_output(struct hda_codec *codec, bool follow_jack)
+{
+	struct conexant_spec *spec = codec->spec;
+	bool hp_muted, spk_muted;
+
+	/*
+	 * This is called from the jack work and from the controls.  Power up
+	 * before taking the mutex, because resuming the codec ends up here
+	 * again, see coef_mutex_lock() of the Realtek codecs.
+	 */
+	snd_hda_power_up_pm(codec);
+	mutex_lock(&spec->output_mutex);
+
+	hp_muted = cxt_mb16s_dac_muted(codec, 0x10);
+	spk_muted = cxt_mb16s_dac_muted(codec, 0x11);
+
+	if (follow_jack || hp_muted == spk_muted ||
+	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
+		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
+	else
+		cxt_mb16s_select_output(codec, spk_muted);
+
+	mutex_unlock(&spec->output_mutex);
+	snd_hda_power_down_pm(codec);
+}
+
+/* Called when the auto-mute mode is changed */
+static void cxt_mb16s_automute(struct hda_codec *codec)
+{
+	snd_hda_gen_update_outputs(codec);
+	cxt_mb16s_update_output(codec, false);
+}
+
+static void cxt_mb16s_hp_automute(struct hda_codec *codec,
+				  struct hda_jack_callback *jack)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	snd_hda_gen_hp_automute(codec, jack);
+	/*
+	 * With Auto-Mute Mode enabled the helper above already ran
+	 * call_update_outputs() and selected the output; don't repeat the
+	 * same verb sequence.
+	 */
+	if (!spec->gen.automute_speaker && !spec->gen.automute_lo)
+		cxt_mb16s_update_output(codec, !!jack);
+}
+
+static int cxt_mb16s_switch_put(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct hda_codec *codec = snd_kcontrol_chip(kcontrol);
+	struct conexant_spec *spec = codec->spec;
+	int ret = spec->output_switch_put(kcontrol, ucontrol);
+
+	if (ret > 0)
+		cxt_mb16s_update_output(codec, false);
+
+	return ret;
+}
+
+static void cxt_fixup_matebook16s_sn6140(struct hda_codec *codec,
+					 const struct hda_fixup *fix, int action)
+{
+	struct conexant_spec *spec = codec->spec;
+	struct snd_kcontrol_new *kctl;
+	int i;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		snd_hda_codec_set_pincfg(codec, 0x16, 0x03211020);
+		snd_hda_codec_set_pincfg(codec, 0x17, 0x90170110);
+		spec->gen.hp_automute_hook = cxt_mb16s_hp_automute;
+		spec->gen.automute_hook = cxt_mb16s_automute;
+		mutex_init(&spec->output_mutex);
+		/* The hook controls the EAPDs, cx_init() must not turn them on */
+		spec->dynamic_eapd = true;
+		break;
+	case HDA_FIXUP_ACT_PROBE:
+		/*
+		 * Follow the playback switches, so that the user can select
+		 * the speaker while a headphone is plugged in
+		 */
+		snd_array_for_each(&spec->gen.kctls, i, kctl) {
+			if (strcmp(kctl->name, "Headphone Playback Switch") &&
+			    strcmp(kctl->name, "Speaker Playback Switch"))
+				continue;
+			spec->output_switch_put = kctl->put;
+			kctl->put = cxt_mb16s_switch_put;
+		}
+		break;
+	}
+}
+
 /* ThinkPad X200 & co with cxt5051 */
 static const struct hda_pintbl cxt_pincfg_lenovo_x200[] = {
 	{ 0x16, 0x042140ff }, /* HP (seq# overridden) */
@@ -1149,6 +1282,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_MATEBOOK16S_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook16s_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1256,6 +1393,11 @@ static const struct hda_quirk cxt5066_fixups[] = {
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

