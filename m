Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536498;
	b=PLeWkKCFopI1jBdrRu08KBDRYmn4/o7EpSgQ3W2FxHQ3fa3qVYaQaDzJDIDnVxukKAqp
	 nn5GllBTQ60wInZufU7BmjBvbh7j8Ei6Ne8y+cakzP62sSk+BsTiSTJbdy1ScTsYNKEVG
	 Zi09hD14NnVSCLGG+aruHGX4RcA901SmVDR5QvbWrG9juusLbhwdfPGiiIxxHDApRSynb
	 LpoG2/Nlr1ba+pUe6D0iii+OzbcbOTIS8fS853toObQBh0Tb6zmpdI+vw/Sonbz8EEraf
	 lF4P/OlmH6gOoRFVIyBatoDFGIZP8apFCLEjq/r74uniIan3etJE3ptNC/QMGyhBhWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MHVmjcFV+PLcOuDL5kE9a+on7Cgq9gWpK1xujZBow2s=;
	b=DTqgTbZU5Hg5Jucp3nT3ly8P5XwWfR3G2LMurHVZsHc/CL4n7EwPwf7aA2DtgkbOwat5
	 PTjlJd2keBAH4uatzkVSKzEDfle4FEScLUjujpDJoSg4AqkPhJ5OgoZEZKiGpEeMZfvw/
	 XU9SRpgDG+gNFlZVA3WSVHaaI9Cuf2aok9iNdADFW8VyGhicgosVQ2Vl5gcdG5+/qdpof
	 ok7hjCxO3J1ZgU22heOZnAwBTAaLnT82jIfCQ27qycdzxuxVhQ1ueyc9LqkLnavRMO3H7
	 Bi2Ph2PHtGXRwIcAhGFNA3W+9CWX59TLyW388fh6OhEQd6owwxKo9Y/TWQW+gKnd0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKdpuyQW;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CD9606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CD9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKdpuyQW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12096265e9.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536496; x=1798141296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHVmjcFV+PLcOuDL5kE9a+on7Cgq9gWpK1xujZBow2s=;
        b=kKdpuyQWzKrUFur/Ehv4LIAKZhu7NZtzaLt4wRDzxIG4maR3uclOI49LMkdIZsWWZm
         fMuwnwQ5V2hCsiXInboC7l5ww7j3Bt0PmPnEo4Wdsy7KpZTthnwVL9lvVsD29pLeN4rF
         E023j1uLkJw9gaX5YH5Xbdz0bT4Mmf6mqYdWB29y2RgNGdW2FOND+TsdWhg8dAuqH3oi
         Nfx14Kw9/jBDGp2O6OTkMzeKB3TZy0I3w0WAi2gtsm7mmX+FXkmVnHn5WaEUD6olOGy1
         zhjyL7WKm7J+qrE7xPZmUUvuJn7Apey9SyRHoPAPqoJwtSTTsh+GReW5OwXbmszU4bDZ
         vH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536496; x=1798141296;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MHVmjcFV+PLcOuDL5kE9a+on7Cgq9gWpK1xujZBow2s=;
        b=FK+W239hDeMpa1zb0LrQeAFP8yq+8Z/LCmB0HuuAekXI/XCGzAEJeIvrv7qw81M38R
         Taf2AVQg4zFo77kWB8W91t4Et5WZL7tnAjEoCVVa6IjlxoE9BSiYR9xlAQYYr0dYVihl
         sClR5WRPL7PtfhpxZGUM5DsDEVQhmLt5Wl4G4jZ2AiDrCbt8wlGCJ4CRpPW5cEcFmZWg
         E6f8vta8sppmGS+ltirchm8YwoXhEE/9P+fqiBOJWXtCp5pRoc+1j3Vdusicdb1Vez0t
         9TNLHcyK8saXDBwrnwt990MDU4AtkNP7e6FwTcXMeplZRSWb5NTg91qZEyXjnQFikpZE
         2h0Q==
X-Gm-Message-State: AB4q+uG2CdT2aGB73mL3J1xTKKPp7FQjs1ca+B6NrlaS4YEew8rhKhb7
	J/tv1wn2Kdz0JA4aWrwO00g0O67Dyrz3ftYIHE/fFak5pevsKu5N+IZ2
X-Gm-Gg: AZFdTZehibpvBlo6OD9hXxKA8S+wFgXK0s2bH2V5lkiSfeqy2hGzn6XWfpQ202c10FY
	VYuzuEiIpdG8a6TsxU3FlY/aUi46bGgRmY0KQfdhp0jiNkrinxMPtWnqHrp6uEUQ9lrk2MyuLXu
	2MYPvDYh3tYz2UYoTC9HzYZJZE3cLMHt7g8IA9U2fHs1yoUGWWGCTN/3Odwo/yWdPGug/JVqsob
	bf0NDFUhRBa1Pf1WDtWWR7d0lHhGNSWMk/vkyYnlOnIRhp8lqzywnz3yafuz/idHa50X+kPcIyZ
	X0byJLC8i0p/bCep0o2TSALin5YVxpjIG9UFEC16K6QYXJvKL7ky/z3A7w6RaCqCMwyyNJtQEMG
	JU0QuvvNEyeq1Vn48rpJ/XuL79k46729+1g9WztVNZ6eTs0LlCeyIt5RZaI8e0ESv9DZtjzdI8n
	DckCYldAIJTo0bzHaOeGPJfRrOUkAZ1bomcfJuoohrSG1adHgSP6/TNnWFWQcHsUfWezt05GW5R
	9jT5fq7nq9ji8VUHX0YOBa0YmGurX3kAln922FTcBwFwW/6xfLgXHcS09X/NPQuLqRRcuRfB5wM
	O4+VEOyzzfv3BVeoninIQ0VNYBMR8mxuY8xdHTv9p0wnAN5rgdd0vA+YcaWoLdv+fy7nR5iDrL+
	mBmKKkv7H+K01lw0vvwHC32BM44etHFImSSY57HGKoAAn3w6pNKjbod16zeBkvvaVCKFeQkBBCo
	W8RYuuhP5wbHdz7H3UymTWsiGhtUZMnSYEmuz06OXPajeEww==
X-Received: by 2002:a05:600c:6303:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bd9e0b4a0dmr54872595e9.16.1797536495992;
        Thu, 17 Dec 2026 11:41:35 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm10110383f8f.3.2026.12.17.11.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:41:35 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dmitriy Barabanov <qbarabanov@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:41:31 +0100
Message-ID: <20261217194131.6491-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Huawei MateBook 16s (CREF-XX, PCI SSID 19e5:3e5f) with an SN6140
codec, the speaker is silent unless a headphone is plugged in, and with a
headphone plugged in the sound still comes out of the speaker only.

There are two reasons for this:

- The speaker pin 0x17 ignores its own connection select and follows the
  one of the headphone pin 0x16.  The speaker is therefore fed from the
  headphone DAC 0x10, which the ALSA UCM profile mutes as long as no
  headphone is plugged in.

- The headphone amp is enabled only while GPIO1 is driven low, but nothing
  sets up this GPIO.

Add a quirk that selects the output: DAC 0x11 in pin 0x16 for the speaker;
DAC 0x10, GPIO1 low and the speaker EAPD turned off for the headphone.

Do this in hp_automute_hook, because the ALSA UCM profile disables the
auto-mute mode and selects the output with the playback switches instead.
So follow these switches, too.  Otherwise there would be no sound when the
user selects the speaker while a headphone is plugged in.  Changing the
auto-mute mode doesn't call hp_automute_hook, so select the output in
automute_hook as well.

The output is selected with several verbs, from the jack work as well as
from the controls.  Serialize this with a mutex, so that two of these
can't leave the codec in a mixed state.  Power up the codec before taking
the mutex, like the Realtek codecs do for coef_mutex since commit
2a845837e3d0 ("ALSA: hda/realtek: Fix deadlock by COEF mutex"), because
resuming the codec selects the output, too.

The fixup for the MateBook 14 can't be reused, because it doesn't handle
GPIO1, so the headphone would remain silent.

The speaker is still audible for about 40 ms when a headphone is plugged
in, because the codec reports the jack late.

Tested with the SOF driver: boot and suspend/resume with and without a
headphone, plugging and unplugging it during playback, selecting the
speaker while a headphone is plugged in, and changing the auto-mute mode.
Tested with snd_hda_intel: boot with a headphone, suspend/resume, and
plugging and unplugging it during playback.  With both drivers the playback
switches and the auto-mute mode were also changed from several processes at
once and while the codec was runtime suspended, with lockdep enabled.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Select the output when the auto-mute mode is changed, too (automute_hook)
- Treat a DAC as muted only if both channels are muted
- Serialize the output selection with a mutex
- Extend the test description

v1: https://lore.kernel.org/r/20261215232101.2409182-1-christophm30@gmail.com/

Dmitriy Barabanov posted a quirk for the same machine on 2026-12-13:
https://lore.kernel.org/linux-sound/20261213140220.40362-1-qbarabanov@gmail.com/

Compared to that one, this patch caches the connection select of pin
0x16, so that it survives a resume, keeps cx_init() from turning the
speaker EAPD on again, and follows the playback switches, so that it
also works when the auto-mute mode is disabled.

 sound/hda/codecs/conexant.c | 126 ++++++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5b5250043a50..62525edcda5e 100644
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
+	struct mutex output_mutex; /* serializes the output selection */
 };
 
 
@@ -315,6 +320,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_MATEBOOK16S_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +894,121 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
 	cxt_mb14_route_unmute(codec);
 }
 
+/*
+ * Huawei MateBook 16s (SN6140): the speaker pin 0x17 ignores its own
+ * connection select and follows the one of the headphone pin 0x16, so only one
+ * of them can be used at a time.  The headphone amp works only while GPIO1 is
+ * driven low.
+ */
+static void cxt_mb16s_select_output(struct hda_codec *codec, bool hp)
+{
+	/* The pin control doesn't silence the speaker, only the EAPD does */
+	if (hp)
+		snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0);
+
+	/* DAC 0x10 for the headphone, DAC 0x11 for the speaker */
+	snd_hda_codec_write_cache(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL,
+				  hp ? 0 : 1);
+	snd_hda_codec_set_gpio(codec, 0x02, 0x02, hp ? 0 : 0x02, 0);
+
+	/* Turned off by cx_suspend(), and not turned on by cx_init() */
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
+	snd_hda_gen_hp_automute(codec, jack);
+
+	/* Don't wait for user space to change the switches on jack events */
+	cxt_mb16s_update_output(codec, !!jack);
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
+		spec->gen.hp_automute_hook = cxt_mb16s_hp_automute;
+		spec->gen.automute_hook = cxt_mb16s_automute;
+		mutex_init(&spec->output_mutex);
+		/* The hook controls the EAPDs, cx_init() must not turn them on */
+		spec->dynamic_eapd = true;
+		break;
+	case HDA_FIXUP_ACT_PROBE:
+		/* Follow the switches, so that the user can select the output */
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
@@ -1149,6 +1270,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_MATEBOOK16S_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook16s_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1256,6 +1381,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
 	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
+	SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),

base-commit: 4ce2a02a314739cafb6c44433324c13f92060a7d
prerequisite-patch-id: 844ac64bc4018eed877b09d82b2a99f80c8fd17d
prerequisite-patch-id: d0a7942b4df0d63b61e84aa9a31702093dcd1563
prerequisite-patch-id: 97d771cdfb1ca28e011e0c41f9baca4f1b83473d
prerequisite-patch-id: d25cd3a7f8aa2556fc503ad8c1a635987ef9b609
prerequisite-patch-id: 81666abceec4edd45b66404853590d474df24963
prerequisite-patch-id: 732c6941e9822ada3e938537f2f191854ddc7f29
prerequisite-patch-id: b4f3cf6e2fdf221b0b0ca28610b681820fd53557
prerequisite-patch-id: 0ddee50f826b66ab4c51d1dfc6e18a4f0cfc5947
prerequisite-patch-id: f9f0364d46b05e39b7078c866e323630d9a547c5
prerequisite-patch-id: a5a0a577eca1040c1c6b140b043f0636f8f99082
prerequisite-patch-id: e27b2dd06ea7d9d20a71a72e75dc74a871bbc0a2
prerequisite-patch-id: 90ad262989ca64e14d9ec83ac6391dd8803dce3b
prerequisite-patch-id: f2e3fa3e4ce869d29c34e0291226f9084011e1e3
prerequisite-patch-id: f6c0b69bdb459a45f9cd2b329fec224bdd237eb3
prerequisite-patch-id: 09adcee91095c42201caa136dd47340e5d1e3030
prerequisite-patch-id: 142d69fa2541d5154e82789955d5fad5f97f368d
prerequisite-patch-id: 192e18145af72d1588bb1f527c2a3e90e70a21df
prerequisite-patch-id: 0c5f2d81b1fdab30d3acbcab7835fcb07aea407c
prerequisite-patch-id: c67b873e9f09f9243a4770b04f20f24115a168c4
prerequisite-patch-id: e2dc6f9e20301d25eb59edd7b874631cf7d5ecc8
prerequisite-patch-id: 033101fa8b8093069a99967f57fb20686cbcd6e5
prerequisite-patch-id: 36818b3fa817031a02e3b77c992319fa906d0042
prerequisite-patch-id: 8de7e0d5647c24dcd9c2c0bae6c4d858b36f3f9b
prerequisite-patch-id: 9d125f2ef9e1b22d80c80c036caf25fcb85539cd
prerequisite-patch-id: 74016f199193c9119dd82dfd5343114c1263989b
prerequisite-patch-id: fe69ee29db8039fc10996819cf2b97bdef0aa790
prerequisite-patch-id: ca1820292bb18d87094b2fb10dca3f1458872e3d
prerequisite-patch-id: 2eceed7abbd713f7cd80f871a53e798fe5a20cd9
prerequisite-patch-id: 565f8344260e82c67a3f6292bcafb2db8a3ae26b
prerequisite-patch-id: 2c8041547cd09e072a871de61d79165d5b6fe8e5
prerequisite-patch-id: 3171b97e134ace3e09d061fbc16d8b7037d1e5e6
prerequisite-patch-id: 72a55858d0ca7752588f7309ade0dca735b7730a
prerequisite-patch-id: 53ce90aa63683c7d2b01553f0a4e53b6186311a5
prerequisite-patch-id: 42dbeb5428b5d504f0fe053841cc8c2d8e21658d
prerequisite-patch-id: 382e8ce6e71b02ff2906c883f7060dfb290bdaa8
prerequisite-patch-id: 9d18eb22615cdf17b93cca12401633319a0d503c
prerequisite-patch-id: a5a4947525e2ff9e8a9b80ffddb10c087ccd5a66
prerequisite-patch-id: 86abfc0aef5a7bf594f0074fa92f1312b7776643
prerequisite-patch-id: 093c859aa5e7ee1f50c16a8864002d11fa11fc32
prerequisite-patch-id: 731d94c1bc0a269c582f75dd781120c89d227c3c
prerequisite-patch-id: 2f2327a05e2debbb3511e0a66ef284a6fddd0cd3
prerequisite-patch-id: 737ba18e620cb5aab588a24c98ef80caa6c6aa16
prerequisite-patch-id: ce379de3552197e7db753803b80feaf952e538ed
prerequisite-patch-id: 0b4d89443984213703e6ccc3db10ee09a007d45c
prerequisite-patch-id: 4ef02ba8e7058072385a58eca2ef41200ff444f6
prerequisite-patch-id: 61d27bc1862f46c3c239a845ff1513a88cc15b65
prerequisite-patch-id: 2bde9f841ab4d9e90fa2f63ea7b4d78f0ce1b762
prerequisite-patch-id: 2d56cf43693b64046b961c9298c1ee4b1cce5e71
prerequisite-patch-id: 1b73e7090aa160c4c24ad7cb9f78a9a3ae33e07f
prerequisite-patch-id: a8382460f70bc236be888bb27bc5af0bb521e8b1
prerequisite-patch-id: 5a04a97fd7ee10131996af9f21cb27eb00369a1e
prerequisite-patch-id: 606b2d790fd55934729e880b1666a9a04be9f758
prerequisite-patch-id: 1f96fabc618828ce2ef658e908bcab467b595715
prerequisite-patch-id: 8da87ef0e8d09ec5794af95ed11663cd0f93079d
prerequisite-patch-id: 7ba63c86bdc8eb646486e984be2eac59f475310a
prerequisite-patch-id: 3f50d4c9996645ab3c478ff0efe5065aea82d7a7
prerequisite-patch-id: 5d2edc2406ed63050243dc9c67e0c3ab97ab7bb2
prerequisite-patch-id: d14577a17dc4bb33bb46579fa15f4342ee11b523
prerequisite-patch-id: 24b74a9f928dafa21a3a693c23b1e26fe3ae9977
prerequisite-patch-id: 9daedef39e349405c325347e73c951e4495ff003
prerequisite-patch-id: 2a13912a7e0d81078e60f15ad7efb8befd6d8527
prerequisite-patch-id: d031f1faba735e1e8e21ac21c08018b9e3212590
prerequisite-patch-id: f82c41750b17d538b06b200fa47690b30e204924
prerequisite-patch-id: 5f9ce98d64429f1b24fdf88c212d171c1554c12e
prerequisite-patch-id: 2b8ee9f9208ac7535a984fc4469a6d984f6cda74
prerequisite-patch-id: e352c50998ca4c83586677fe11620f8b4a6a9230
prerequisite-patch-id: 71b0e4c1be652a07b2f26fdca68c80b4f857041d
prerequisite-patch-id: 8617c434c455690e955aff4cfd59593ed3a5397f
prerequisite-patch-id: 18e96193e46f70c3f1e816efa4af55f6286ed0f2
prerequisite-patch-id: 556d7dbec0cac8176607ef6f7221fbe96021eff7
prerequisite-patch-id: 1bc1afe25aae8b837aba490e5fb78690c015fbef
prerequisite-patch-id: a59a16186a95d77334d66eb2c3492d8a7cbe21c9
prerequisite-patch-id: f3640791313912a93ebef31cd2ecc2d01343c695
prerequisite-patch-id: f98d76ace3abb32a1b1b63e8ed2794cdb4575a73
prerequisite-patch-id: c1511ff403268cf725fb211e484b184d55f44ca0
prerequisite-patch-id: e1c1ee2bb1662031653d97ab5f27dd7b9b598274
prerequisite-patch-id: d03ccb7cac59ebf7e2d0f08c0853d08599d7ca05
prerequisite-patch-id: bb069d25d4b4e23dbc31487d58b596df2765d341
prerequisite-patch-id: 01bca3bf1e622b5067b4d6b9f0738201030fd78d
prerequisite-patch-id: 54e89967bb4b52ef1c37edafa4e51185f4473dee
prerequisite-patch-id: ba0940329a18bf709602d9b8225d459936f553c2
prerequisite-patch-id: 3fdf6066d09be896a14e912aca9e17f0b6aaf3e0
prerequisite-patch-id: 13fc9ca8fa30f20ffe266734a96aaaffa6c9c20f
prerequisite-patch-id: d5139ef90158bf7a323a59107219d0ad7135fdd4
prerequisite-patch-id: 3fbb490cc4719726eebef673117ec42b10cb2200
prerequisite-patch-id: 1c0a869d27d82553286f0173a105b94eb16e9c9e
prerequisite-patch-id: a084db069ceb51b30065337c715a9aebf5ef787b
prerequisite-patch-id: 2f9cc4429fd4e531e37a8e25c10392b93ca73851
prerequisite-patch-id: b3c96dd68eb2984d4aa569d4e14dce9645a202a2
prerequisite-patch-id: e66b149902274741f181333c9b9b384c80fb7817
prerequisite-patch-id: ceece98e23520e3800f3fd6765bb5cdaf535e8b7
prerequisite-patch-id: b4a228dc120137628619d8374c4b8bf9b3ff172a
prerequisite-patch-id: 0a8a6dc17148250adc4877a448b582502d7d1bd6
prerequisite-patch-id: af29cc7396cd86e00bd6d68fd688581560df377b
prerequisite-patch-id: bfc21d3f74455e3f2777730cb102e36a6bdc5616
prerequisite-patch-id: 75ffcb1707b07a1b234f85e618b17fdf5e3ac8dd
prerequisite-patch-id: e5a6257e46efa1b8344affcf15fa8deb4e4d1ff1
prerequisite-patch-id: 47aa41c19c8ac4048c3c63cfd2037352d7a04993
prerequisite-patch-id: bdcfa1699eb7d27268f79e085ee330b42df7d7f3
prerequisite-patch-id: 6e0c0a84a119b3ff794eece5e7166192a2279f52
prerequisite-patch-id: 795758138e8cfa98f1177c0f49658a9c316693e5
prerequisite-patch-id: f34c57e8fb9e4c7d03173441f173a5debe25a7ad
prerequisite-patch-id: c6d928296752ccf6ed5a969acb057997b37e7e68
prerequisite-patch-id: 23f108f15184c2d7f182b32639d86bd14081c657
prerequisite-patch-id: 050e5a49b1d493e11c5019f72c7e12cc41b0013c
prerequisite-patch-id: 491884f3313583cd4d82b2360edae18f5af6eb22
prerequisite-patch-id: 3bf85dcac694129114d51ec7d9f3168012369504
prerequisite-patch-id: 5b63d841bb9de365f9ffca932be6768c0a223cde
prerequisite-patch-id: 8b68c9af4975bc7218e12c0dca76008067704cd9
prerequisite-patch-id: 294d99428354b21a2603072af6e03e9df10fcca2
prerequisite-patch-id: bd99e8361b6b795f391973662cde94973dd5df2b
prerequisite-patch-id: 6ccab38dcb67259fb0756149a3ffe9a541db0b93
prerequisite-patch-id: 44661eca4963438a31af77ecc03389e476d981e1
prerequisite-patch-id: 3268ed75cf10a24c1bcc3311e708eacaf8815d8a
prerequisite-patch-id: 6b5b925ba85f4fed75e58a93493cbad50b61abb0
prerequisite-patch-id: 0ea4b035826b79cca4dfc57ee451e65f67a16967
prerequisite-patch-id: 39a3104b88e5737149a0de211f570aa6829ef51a
prerequisite-patch-id: 13bd620af0837ae719c50c2b9e17e59b67867f10
prerequisite-patch-id: 27a5a123e782f9be73b95c1b1df885d17581117b
prerequisite-patch-id: 774b159b8d07f7275eed1f0e825af802feb5fffe
prerequisite-patch-id: 79b94dc83ed2884132e0bb17978b556792c8457f
prerequisite-patch-id: 155e54f0df9ac129b1f184669b65292e576bbafe
prerequisite-patch-id: b013961cbc8aab938e386b9c0ecabfd508c55160
prerequisite-patch-id: 58ba4a71fae5bcab57e9de8dc454d2f756e53f1d
prerequisite-patch-id: da7b0d6d9b2efba71a806fa438b2c84116ae5118
prerequisite-patch-id: 78f9b608fd0470dbfb19a903bf75f1961d41ab45
prerequisite-patch-id: 79edaef721b312a909bb449e90ad20577e06dc2d
prerequisite-patch-id: 72a96b4103230deb2e1c440e0575b90d4ba87b83
prerequisite-patch-id: 53e1977801f01de233b1049bc21dff2717d904bb
prerequisite-patch-id: c1fb71a07706a9830f9dd7e42a84a77f0cd9f3a0
prerequisite-patch-id: 0db89a826e0caf219fc37b843fd298564576eedb
prerequisite-patch-id: efca6cb48fffe950f712335aae0b5e115f3dfde7
prerequisite-patch-id: ab5105d1065916aad8917ea708f7f59106547e61
prerequisite-patch-id: 05b6ea80b7e9adb695ca2d875ab624cb85532e82
prerequisite-patch-id: e55eb16b3e68205c5fdeef3afd601c35b9674b4c
prerequisite-patch-id: c440254662b53da1a5dac55d83db5a4b0fc79a2a
prerequisite-patch-id: a4a245e182a67082774cb581271b15189cbf47ae
prerequisite-patch-id: d4f7c3435bfe3f51e31cbbc954df4e27710c79e9
prerequisite-patch-id: bd0767ec7d8d0fc3b095dd362fc75cad892b0b63
prerequisite-patch-id: 6ca90e72db818fb877607b59eef96e00faa52270
prerequisite-patch-id: fb24b24faf6c7493ce3a319dd48a7e0aea84889c
prerequisite-patch-id: 913ab34ec5502f9d226011ddace13f392491210e
prerequisite-patch-id: a95e3d643baa59bbdb67bbe6b5d954909ca56920
prerequisite-patch-id: a8315f54e205baa0fba0210d257b8df857bad135
prerequisite-patch-id: cb40fe981d5d50d47d2314335f0b3a1c84533557
prerequisite-patch-id: 51585927882abbc2e9f25656c65034571e36646e
prerequisite-patch-id: 559a20b91b66a327d0f6cd7fa5a900f387dc85f5
prerequisite-patch-id: c67b6479f7225c712062f87066caeae40f5463e8
prerequisite-patch-id: f8af3b6cff597729be67b4f13d9a61888eec6cde
prerequisite-patch-id: bd780f237c1e3a7cc90be952d16803fd64c15a04
prerequisite-patch-id: a1a8b938aa76ab18fbe14a80c354156c38f3a68e
prerequisite-patch-id: 01075321680100708ae63ee020c8cfadd153a800
prerequisite-patch-id: 908c70ea2baa8f24bfcc7a8973bed3c3020bd450
prerequisite-patch-id: f4854fabce310876b7de74c1aca0ba08be8f5f09
prerequisite-patch-id: b217507f046226925048a5e0e0754644063c5fcc
prerequisite-patch-id: d927f46a7de54f9a40a3830c3122e1574cea8eb4
prerequisite-patch-id: e4b8f5d543e71f5c297c65d4186560ff729821db
prerequisite-patch-id: 0e06d3c8db05b50312cd2af896ed85b5abf23c13
prerequisite-patch-id: d37b1565b8a9218e66ebdde3b43c9dec38c6335a
prerequisite-patch-id: 06e2daca4bca8182fee345fe182503636bd0530c
prerequisite-patch-id: c1e813ee6d17e3ad867fcd795c56c034988c66cd
prerequisite-patch-id: d347324ed8f20fdc3007111d8913b992d0b1ee7e
prerequisite-patch-id: 2f572dc8f8f78349380145e68a832a194c4a84db
prerequisite-patch-id: 874940e98a192e586d4f727b9f4af88bce37ddf2
prerequisite-patch-id: 328a7f171ae6fc72d7952a152b4084e83e92ca3f
prerequisite-patch-id: 5254cefae7040f97ce14ec5e3f9d9fefde7e514c
prerequisite-patch-id: a91e92963cfbb091d4bb5f68525b1d36831836e6
prerequisite-patch-id: d8196303b5db2dcaaf2f92f6c5584479fa703dd8
prerequisite-patch-id: f2e817c369963358675aaff4d310f3d083883706
prerequisite-patch-id: 6cb018cc88b2a92eca6636231e6aae40db5ab92d
prerequisite-patch-id: f148805b6cdaed30e21edde036d71a89ca2c5c1b
prerequisite-patch-id: d4cffe7c96984830c49f0390e060e2c7a2483672
prerequisite-patch-id: ebd62e386d6e3b0919fcd051f4a2669c4cf8beb8
-- 
2.56.1

