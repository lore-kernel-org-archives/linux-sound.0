Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330411;
	b=CF1xQIcUlTc3ZUJLOE9xl7IxLxDD7avvIuqsnqwcg70MDg3rz39aUBkEdeLcGdWRLm3o
	 XJQdOIA+nB7BSSrUOuVTW/Nwo3IJ1gKDctPiU6I3UbOR+yigUfKcT3PMmGIeMQI7vO53Q
	 LaKJvYfDVEYx2qr530X2Xhv0xL08CGB7PFCDeHy0Haf1o3fzxgnBZ0LYCJ/5PI3Rx5wxN
	 ++3xv0K9Pl6ONw7j/sh6aQAfbk9GXp6Qh0cJMDlFzQ8hKX0igiYtiz4+TZr2Ok3G3L3Zw
	 fxHX7NSvM3g9ZO9A9Lk58BaZZ0xCYep8x23ZpqmYHf9KkqH3WT2fAcuOOkSUTya3hSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330411;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=ZD7unlrewgqSEogYTifrymWQ0fn/RY/Ulolb2QqCVSw=;
	b=eUDw6klxIpulI+mtk5MHkb1lB7us6m0BWf0+P/KHym0FpAol++4vzCBmfPfgwJq3COX3
	 eK0WuQMyr7rJI0H/B+aOlSiTSg5bIxzSoH3BHZyFC6f1U6NMK+b1nugd9QmpgT3GN0R7I
	 TFYqazdz6zvBsVD8JmRCMOwkbShKSsujzR/OB610WFyyYmV3qUdMsYVfdRmUKCTk89ia2
	 kJmPMGgqyrRKdYRDsGqFLWa4N+QqLgkj/WDeIpl+v6lGvJxz9D49IADysuHpIpC6oP6lW
	 jT/pue8U/wo59Xb8rv2yfPO5fic5VgrOc6rEHAGCXi1yj/ijJyivJNfRLYl4/nUzoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=GpEvj8cZ;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B928A606A32F;
	Tue, 15 Dec 2026 10:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B928A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=GpEvj8cZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZD7unlrewgqSEogYTifrymWQ0fn/RY/Ulolb2QqCVSw=; b=GpEvj8cZsOMFE5UtvfgI///nH9
	jaMGcdKZRvHL3a62ajfIG8yreCNp3kFh/W7LapLI8ZnHmXSZsQSSamREPgZpLWWHYC5zn1O2ZLohs
	DBzUo38x3LYCqqecdWqvCtDxR8onRgTT4FdmC6rt2dM3JHJfbXGOkusdFq2cSpWmdfba+ZgVMoXQT
	wC3XGGd1S5GOGIwGlcEn5OipUzk2f+PYnGZdLBvyZCqDqRpP+F0K3/e0mkrkUtqH3ZWlFrPije0xT
	024FOT+iXQTZNpDhO/NAHqhYhwTBSy76zfdBBJKXGJV2QcrbZkv+thbe4rUUhJfzGVVl5u0rAkUGQ
	d22BnR3g==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <fourdollars@debian.org>)
	id 1xdPjz-004OWO-31;
	Tue, 15 Dec 2026 10:26:40 +0000
From: Shih-Yuan Lee <fourdollars@debian.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Andrea Righi <arighi@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shih-Yuan Lee <fourdollars@debian.org>
Subject: [PATCH v5 1/2] ALSA: hda/cs420x: Add CS4208 TDM speaker fixup for MacBook8,1
Date: Tue, 15 Dec 2026 18:26:26 +0800
Message-Id: <20261215102627.12834-2-fourdollars@debian.org>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215102627.12834-1-fourdollars@debian.org>
References: <20261215102627.12834-1-fourdollars@debian.org>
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
X-Debian-User: fourdollars

The 12-inch MacBook (MacBook8,1, codec SSID 0x106b:0x6400) drives four
Maxim MAX98357B Class-D TDM digital speaker amplifiers via CS4208 digital
pin 0x1d (converter 0x0a) enabled through codec GPIO0.  The two left
amplifiers latch TDM slot 4 (ch 0) and the two right amplifiers latch
slot 12 (ch 1), while slots 0 and 16 (ch 2/ch 3) are unused.

Add a CS4208_MB81 fixup that:
- Applies explicit MacBook8,1 pin defaults with pin 0x1d retasked as a
  fixed internal digital output (0x904600f0), propagating -ENOMEM from
  cs4208_probe() if allocating MacBook8,1 fixup data fails.
- Constrains the digital playback PCM (paired with ALSA UCM2 SplitPCM
  for stereo speaker routing) to the 4-channel, 44.1 kHz, S16_LE TDM
  frame format (0x4013) with a { FL, FR, NA, NA } channel map so
  userspace does not treat it as 4.0 surround.
- Programs the Boot Camp CONF_0807 NID 0x24 TDM and A1 combo-jack
  coefficients directly on init/resume (instead of cs4208_coef_init_verbs)
  and sets the converter channel count (AC_VERB_SET_CVT_CHAN_COUNT) on
  stream prepare.
- Enables the parsed digital speaker converter before control creation so
  IEC958 starts unmuted, and disables analog-to-SPDIF stream sharing
  under controls_rwsem -> spdif_mutex (clearing WRITE access on
  multiout.share_spdif_kctl, clearing share_spdif, then emitting
  INFO | VALUE notification) so analog headphone playback cannot
  cross-route onto or clamp against the 4ch TDM converter.
- Serializes GPIO0 speaker amplifier power updates under gpio_mutex
  (pinning runtime PM via CLASS(snd_hda_power_pm) beforehand to preserve
  runtime PM -> gpio_mutex ordering) across init, resume, and headphone
  jack plug/unplug events, checking is_jack_detectable() and
  HDA_JACK_PRESENT so jack_detect=0 phantom jacks do not mute speakers.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=110561
Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
---
 Documentation/sound/hd-audio/models.rst |   2 +
 sound/hda/codecs/cirrus/cs420x.c        | 291 +++++++++++++++++++++++-
 2 files changed, 288 insertions(+), 5 deletions(-)

diff --git a/Documentation/sound/hd-audio/models.rst b/Documentation/sound/hd-audio/models.rst
index 120430450014..edcc71f9b956 100644
--- a/Documentation/sound/hd-audio/models.rst
+++ b/Documentation/sound/hd-audio/models.rst
@@ -800,6 +800,8 @@ mbp11
     MacBookPro 11,2
 macmini
     MacMini 7,1
+mb81
+    MacBook 8,1 (12-inch Retina)
 auto
     BIOS setup (default)
 
diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/cs420x.c
index 160c4e10714e..f515b5f5a653 100644
--- a/sound/hda/codecs/cirrus/cs420x.c
+++ b/sound/hda/codecs/cirrus/cs420x.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/init.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <sound/core.h>
@@ -17,6 +18,10 @@
 #include "hda_jack.h"
 #include "../generic.h"
 
+struct cs4208_mb81_data {
+	struct mutex gpio_mutex; /* serializes jack-to-GPIO updates */
+};
+
 struct cs_spec {
 	struct hda_gen_spec gen;
 
@@ -31,6 +36,9 @@ struct cs_spec {
 	/* for MBP SPDIF control */
 	int (*spdif_sw_put)(struct snd_kcontrol *kcontrol,
 			    struct snd_ctl_elem_value *ucontrol);
+
+	/* for MacBook 8,1 TDM digital speakers (NULL on other models) */
+	struct cs4208_mb81_data *mb81;
 };
 
 /* available models with CS420x */
@@ -118,12 +126,61 @@ static inline void cs_vendor_coef_set(struct hda_codec *codec, unsigned int idx,
  * HP/SPK/SPDIF
  */
 
+static hda_nid_t cs4208_mb81_hp_pin(struct hda_codec *codec)
+{
+	struct cs_spec *spec = codec->spec;
+	const struct auto_pin_cfg *cfg = &spec->gen.autocfg;
+
+	if (cfg->hp_outs)
+		return cfg->hp_pins[0];
+	if (cfg->line_outs && cfg->line_out_type == AUTO_PIN_HP_OUT)
+		return cfg->line_out_pins[0];
+	return 0;
+}
+
+static bool cs4208_mb81_hp_present(struct hda_codec *codec)
+{
+	hda_nid_t hp_pin = cs4208_mb81_hp_pin(codec);
+
+	return hp_pin && is_jack_detectable(codec, hp_pin) &&
+	       snd_hda_jack_detect_state(codec, hp_pin) == HDA_JACK_PRESENT;
+}
+
+static void cs4208_mb81_update_gpio(struct hda_codec *codec, bool write_mask)
+{
+	struct cs_spec *spec = codec->spec;
+	struct cs4208_mb81_data *mb81 = spec->mb81;
+	bool hp_present;
+
+	/*
+	 * Pin runtime PM before taking gpio_mutex so verbs inside the lock
+	 * cannot trigger runtime resume -> cs_init() -> gpio_mutex deadlock.
+	 */
+	CLASS(snd_hda_power_pm, pm)(codec);
+	mutex_lock(&mb81->gpio_mutex);
+	hp_present = cs4208_mb81_hp_present(codec);
+	spec->gpio_data = hp_present ?
+		spec->gpio_eapd_hp : spec->gpio_eapd_speaker;
+	if (write_mask)
+		snd_hda_codec_set_gpio(codec, spec->gpio_mask, spec->gpio_dir,
+				       spec->gpio_data, 0);
+	else
+		snd_hda_codec_write(codec, 0x01, 0,
+				    AC_VERB_SET_GPIO_DATA, spec->gpio_data);
+	mutex_unlock(&mb81->gpio_mutex);
+}
+
 static void cs_automute(struct hda_codec *codec)
 {
 	struct cs_spec *spec = codec->spec;
 
 	snd_hda_gen_update_outputs(codec);
 
+	if (spec->mb81) {
+		cs4208_mb81_update_gpio(codec, false);
+		return;
+	}
+
 	if (spec->gpio_eapd_hp || spec->gpio_eapd_speaker) {
 		if (spec->gen.automute_speaker)
 			spec->gpio_data = spec->gen.hp_jack_present ?
@@ -193,6 +250,34 @@ static const struct hda_verb cs4208_coef_init_verbs[] = {
 	{} /* terminator */
 };
 
+/*
+ * MacBook 8,1 NID 0x24 vendor coefficients (from Apple Boot Camp CONF_0807):
+ * configures the 4-channel TDM speaker link on TX1 (CIR 0x00/0x03/0x04/0x05/
+ * 0x1f/0x36) and board-specific A1 combo-jack sense parameters (CIR 0x33/0x34)
+ * in place of the generic cs4208_coef_init_verbs sequence.
+ */
+static const struct hda_verb cs4208_mb81_coef_verbs[] = {
+	{0x01, AC_VERB_SET_POWER_STATE, 0x00}, /* AFG: D0 */
+	{0x24, AC_VERB_SET_PROC_STATE, 0x01},  /* VPW: processing on */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0000},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x00c4}, /* ASP/TDM master & frame config */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0003},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x0baa}, /* TX1/RX1 TDM slot format */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0004},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x0c04}, /* TX1 ch 0: slot 4, ch 1: slot 12 */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0005},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x1000}, /* TX1 ch 2: slot 0, ch 3: slot 16 */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x001f},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x0000}, /* ASP/digital routing control */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0033},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x0821}, /* A1 ICS (MB8,1 combo jack) */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0034},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x3b21}, /* A1 Enable/threshold (MB8,1) */
+	{0x24, AC_VERB_SET_COEF_INDEX, 0x0036},
+	{0x24, AC_VERB_SET_PROC_COEF, 0x0034}, /* ASP clock/interface config */
+	{} /* terminator */
+};
+
 /* Errata: CS4207 rev C0/C1/C2 Silicon
  *
  * http://www.cirrus.com/en/pubs/errata/ER880C3.pdf
@@ -259,12 +344,17 @@ static int cs_init(struct hda_codec *codec)
 		snd_hda_sequence_write(codec, cs_errata_init_verbs);
 		snd_hda_sequence_write(codec, cs_coef_init_verbs);
 	} else if (spec->vendor_nid == CS4208_VENDOR_NID) {
-		snd_hda_sequence_write(codec, cs4208_coef_init_verbs);
+		if (spec->mb81)
+			snd_hda_sequence_write(codec, cs4208_mb81_coef_verbs);
+		else
+			snd_hda_sequence_write(codec, cs4208_coef_init_verbs);
 	}
 
 	snd_hda_gen_init(codec);
 
-	if (spec->gpio_mask)
+	if (spec->mb81)
+		cs4208_mb81_update_gpio(codec, true);
+	else if (spec->gpio_mask)
 		snd_hda_codec_set_gpio(codec, spec->gpio_mask, spec->gpio_dir,
 				       spec->gpio_data, 0);
 
@@ -558,6 +648,7 @@ enum {
 	CS4208_MBA6,
 	CS4208_MBP11,
 	CS4208_MACMINI,
+	CS4208_MB81,
 	CS4208_GPIO0,
 };
 
@@ -566,6 +657,7 @@ static const struct hda_model_fixup cs4208_models[] = {
 	{ .id = CS4208_MBA6, .name = "mba6" },
 	{ .id = CS4208_MBP11, .name = "mbp11" },
 	{ .id = CS4208_MACMINI, .name = "macmini" },
+	{ .id = CS4208_MB81, .name = "mb81" },
 	{}
 };
 
@@ -578,6 +670,7 @@ static const struct hda_quirk cs4208_fixup_tbl[] = {
 static const struct hda_quirk cs4208_mac_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x106b, 0x5d00, "MacBookPro 11,1", CS4208_MBP11),
 	SND_PCI_QUIRK(0x106b, 0x5e00, "MacBookPro 11,2", CS4208_MBP11),
+	SND_PCI_QUIRK(0x106b, 0x6400, "MacBook 8,1", CS4208_MB81),
 	SND_PCI_QUIRK(0x106b, 0x6c00, "MacMini 7,1", CS4208_MACMINI),
 	SND_PCI_QUIRK(0x106b, 0x7100, "MacBookAir 6,1", CS4208_MBA6),
 	SND_PCI_QUIRK(0x106b, 0x7200, "MacBookAir 6,2", CS4208_MBA6),
@@ -664,6 +757,177 @@ static void cs4208_fixup_spdif_switch(struct hda_codec *codec,
 	}
 }
 
+static const struct hda_pcm_stream cs4208_mb81_dig_playback = {
+	.channels_min = 4,
+	.channels_max = 4,
+	.rates = SNDRV_PCM_RATE_44100,
+	.formats = SNDRV_PCM_FMTBIT_S16_LE,
+	.maxbps = 16,
+};
+
+/*
+ * Although the TDM frame carries 4 slots, the two left-side MAX98357B amps
+ * both latch slot 4 (ch 0 = FL) and the two right-side amps latch slot 12
+ * (ch 1 = FR); slots 0 and 16 (ch 2/ch 3) are unused.  Mark ch 2/ch 3 NA so
+ * userspace treats the speakers as stereo rather than 4.0 surround.
+ */
+static const struct snd_pcm_chmap_elem cs4208_mb81_chmaps[] = {
+	{ .channels = 4,
+	  .map = { SNDRV_CHMAP_FL, SNDRV_CHMAP_FR,
+		   SNDRV_CHMAP_NA, SNDRV_CHMAP_NA } },
+	{ }
+};
+
+static int cs4208_mb81_dig_playback_prepare(struct hda_pcm_stream *hinfo,
+					    struct hda_codec *codec,
+					    unsigned int stream_tag,
+					    unsigned int format,
+					    struct snd_pcm_substream *substream)
+{
+	struct cs_spec *spec = codec->spec;
+	int err;
+
+	err = snd_hda_multi_out_dig_prepare(codec, &spec->gen.multiout,
+					    stream_tag, format, substream);
+	if (err < 0)
+		return err;
+
+	snd_hda_codec_write(codec, hinfo->nid, 0, AC_VERB_SET_CVT_CHAN_COUNT,
+			    substream->runtime->channels - 1);
+	return 0;
+}
+
+static void cs4208_mb81_hp_cb(struct hda_codec *codec,
+			      struct hda_jack_callback *cb)
+{
+	cs_automute(codec);
+}
+
+/*
+ * MacBook 8,1 drives 4x MAX98357B TDM digital speaker amplifiers via
+ * digital pin 0x1d (converter 0x0a) enabled by GPIO0.
+ */
+static void cs4208_fixup_mb81(struct hda_codec *codec,
+			      const struct hda_fixup *fix, int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x10, 0x002b4020 }, /* Headphone */
+		{ 0x11, 0x400000f0 },
+		{ 0x12, 0x400000f0 },
+		{ 0x13, 0x400000f0 },
+		{ 0x14, 0x400000f0 },
+		{ 0x15, 0x400000f0 },
+		{ 0x16, 0x400000f0 },
+		{ 0x17, 0x400000f0 },
+		{ 0x18, 0x00ab9030 }, /* Headset Mic */
+		{ 0x19, 0x90a60100 }, /* Internal Mic */
+		{ 0x1a, 0x400000f0 },
+		{ 0x1b, 0x400000f0 },
+		{ 0x1c, 0x400000f0 },
+		{ 0x1d, 0x904600f0 }, /* Internal TDM speaker digital out */
+		{ 0x1e, 0x400000f0 },
+		{ 0x1f, 0x400000f0 },
+		{ 0x20, 0x400000f0 },
+		{ 0x21, 0x400000f0 },
+		{ 0x22, 0x400000f0 },
+		{ }
+	};
+	struct cs_spec *spec = codec->spec;
+	struct cs4208_mb81_data *mb81;
+	struct hda_jack_callback *cb;
+	struct snd_kcontrol *kctl;
+	hda_nid_t hp_pin, dig_nid;
+
+	switch (action) {
+	case HDA_FIXUP_ACT_PRE_PROBE:
+		mb81 = kzalloc_obj(*mb81);
+		if (!mb81) {
+			codec_err(codec,
+				  "Failed to allocate MacBook 8,1 fixup data\n");
+			return;
+		}
+		mutex_init(&mb81->gpio_mutex);
+		spec->mb81 = mb81;
+		snd_hda_apply_pincfgs(codec, pincfgs);
+		spec->gen.stream_digital_playback = &cs4208_mb81_dig_playback;
+		spec->gpio_eapd_hp = 0;
+		spec->gpio_eapd_speaker = 1;
+		spec->gpio_mask = 0x01; /* GPIO0 (speaker amp enable) */
+		spec->gpio_dir = 0x01;  /* GPIO0 output */
+		spec->gpio_data = spec->gpio_eapd_speaker;
+		break;
+	case HDA_FIXUP_ACT_PROBE:
+		if (!spec->mb81)
+			return;
+		hp_pin = cs4208_mb81_hp_pin(codec);
+		if (hp_pin && is_jack_detectable(codec, hp_pin)) {
+			cb = snd_hda_jack_detect_enable_callback(codec, hp_pin,
+								 cs4208_mb81_hp_cb);
+			if (IS_ERR(cb))
+				codec_warn(codec,
+					   "Failed to register HP jack callback: %pe\n",
+					   cb);
+		}
+		/*
+		 * Enable the digital speaker converter before control build so
+		 * IEC958 starts unmuted; upper byte sets DIGI_CONVERT_2 (0x01)
+		 * matching Apple firmware.
+		 */
+		dig_nid = spec->gen.multiout.dig_out_nid;
+		if (dig_nid)
+			snd_hda_codec_write_cache(codec, dig_nid, 0,
+						  AC_VERB_SET_DIGI_CONVERT_1,
+						  AC_DIG1_ENABLE |
+						  AC_DIG1_COPYRIGHT |
+						  (0x01 << 8));
+		break;
+	case HDA_FIXUP_ACT_BUILD:
+		if (!spec->mb81)
+			return;
+		/*
+		 * Never mirror 2-channel analog HP playback onto the 4-channel
+		 * TDM speaker converter or clamp HP stream capabilities to it.
+		 * Follow controls_rwsem -> spdif_mutex ordering and drop WRITE
+		 * permission before clearing share_spdif so concurrent ioctls
+		 * during reconfig cannot race and leave share_spdif stuck at 1.
+		 */
+		scoped_guard(rwsem_write, &codec->card->controls_rwsem) {
+			kctl = spec->gen.multiout.share_spdif_kctl;
+			if (kctl)
+				kctl->vd[0].access &= ~SNDRV_CTL_ELEM_ACCESS_WRITE;
+			scoped_guard(mutex, &codec->spdif_mutex)
+				spec->gen.multiout.share_spdif = 0;
+			if (kctl)
+				snd_ctl_notify(codec->card,
+					       SNDRV_CTL_EVENT_MASK_INFO |
+					       SNDRV_CTL_EVENT_MASK_VALUE,
+					       &kctl->id);
+		}
+		break;
+	}
+}
+
+static int cs_build_pcms(struct hda_codec *codec)
+{
+	struct cs_spec *spec = codec->spec;
+	int err;
+
+	err = snd_hda_gen_build_pcms(codec);
+	if (err < 0)
+		return err;
+
+	if (spec->mb81 && spec->gen.pcm_rec[1] &&
+	    spec->gen.multiout.dig_out_nid) {
+		struct hda_pcm_stream *hinfo =
+			&spec->gen.pcm_rec[1]->stream[SNDRV_PCM_STREAM_PLAYBACK];
+
+		hinfo->chmap = cs4208_mb81_chmaps;
+		hinfo->ops.prepare = cs4208_mb81_dig_playback_prepare;
+	}
+
+	return 0;
+}
+
 static const struct hda_fixup cs4208_fixups[] = {
 	[CS4208_MBA6] = {
 		.type = HDA_FIXUP_PINS,
@@ -683,6 +947,10 @@ static const struct hda_fixup cs4208_fixups[] = {
 		.chained = true,
 		.chain_id = CS4208_GPIO0,
 	},
+	[CS4208_MB81] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cs4208_fixup_mb81,
+	},
 	[CS4208_GPIO0] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cs4208_fixup_gpio0,
@@ -715,6 +983,8 @@ static int cs4208_probe(struct hda_codec *codec)
 	snd_hda_pick_fixup(codec, cs4208_models, cs4208_fixup_tbl,
 			   cs4208_fixups);
 	snd_hda_apply_fixup(codec, HDA_FIXUP_ACT_PRE_PROBE);
+	if (codec->fixup_id == CS4208_MB81 && !spec->mb81)
+		return -ENOMEM;
 
 	snd_hda_override_wcaps(codec, 0x18,
 			       get_wcaps(codec, 0x18) | AC_WCAP_STEREO);
@@ -731,6 +1001,17 @@ static int cs4208_probe(struct hda_codec *codec)
 	return 0;
 }
 
+static void cs_remove(struct hda_codec *codec)
+{
+	struct cs_spec *spec = codec->spec;
+
+	if (spec) {
+		kfree(spec->mb81);
+		spec->mb81 = NULL;
+	}
+	snd_hda_gen_remove(codec);
+}
+
 static int cs_codec_probe(struct hda_codec *codec,
 			  const struct hda_device_id *id)
 {
@@ -747,15 +1028,15 @@ static int cs_codec_probe(struct hda_codec *codec,
 	else
 		err = cs420x_probe(codec);
 	if (err < 0)
-		snd_hda_gen_remove(codec);
+		cs_remove(codec);
 	return err;
 }
 
 static const struct hda_codec_ops cs_codec_ops = {
 	.probe = cs_codec_probe,
-	.remove = snd_hda_gen_remove,
+	.remove = cs_remove,
 	.build_controls = cs_build_controls,
-	.build_pcms = snd_hda_gen_build_pcms,
+	.build_pcms = cs_build_pcms,
 	.init = cs_init,
 	.unsol_event = snd_hda_jack_unsol_event,
 	.stream_pm = snd_hda_gen_stream_pm,

base-commit: b3edb5894c81528937dcd2f9d8e61072d1a98f04
-- 
2.39.5

