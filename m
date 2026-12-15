Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376867;
	b=m0//rJU4CHZn2LgMjrcVyETqtfeS8WKi8tBw59vZEeuatVgVuJHsaZPt2vW0738MV27x
	 eKQJkSKFfmdjeogQGleWHjR/kOOclBU/husC7MFPY7WVre9IIQ1ZmagkHUZ65UUtWDl3u
	 rWEFhPTrV1CYwh4UPchO/c/xMwTNp1ZU12GyUQvPJ1c7ChbKEV6Wnx1lod3lS5omul34s
	 8snFzPOmKHW2A83Tmnr/QdMXo+ehCPjfwvVCMD7sAL8Ue+0SUojx+9ujmqEuvi8b3CVJb
	 cv9Jfj7SLBQEfSLLEEzZVvlrL/5ePHR7aucS4MKCQbAEMg2v1HdGaaclo8sJECGwpmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
	b=RDCvj5yxnunJD44QuY7WxTdW7JKqvAZVbwbIeg+p3iHTaiBI7jZxFjs4v4vURJTuS0U9
	 UeVn78N18NcFd7iE7orJbrbbpE/JxSmnaSyRArsbszBDUQJ91rPISYm0jVDTW4E5pd5Ne
	 doLjEpE5jn3HbGMU6l6escaDOetnTYngKlJob0iVIZf65niKDHIQiv4TfmiU9d+HRawwM
	 Z1dDuWBuX3qhLZd8wUNRaQeTjPW5CRXMhHsZf+iVJGJBTOIaar1JH+FW2HvzG1wNrJ7iA
	 eisE2ey5Z32gjH7LupBN+i5D9oKV4/yjEZcLnYpa9eC8gclw72omtR29kMVHFMK1b7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWHyVe82;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B92606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWHyVe82
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so876893f8f.2
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376864; x=1797981664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
        b=pWHyVe82ax1tt8QIRQmyaJ8e3eMdyzGhwHW2oUeSD6Kfa+6tArWoYUjsD7kFnvVDsZ
         9Zofx0m1XOtIlZsWQmsDcp25lf7B7XBTK7+yVNw9LoArMzk2yYO7UTdWIEAKC3/VPZmS
         EL29OOMOUbvPBg7DjeP7QEtHjkPAFUeHgO34BSyttOxfHizW1J+NKLUW9M/unn3ktjKb
         UVZxmjpJutyZbFqSELAajj4U7FTwMTyEnEyJ0w6lpGxVIT5WMLRxlKMASk3P41DK9VMH
         ltVqlUhXVNnm/eWWDnK7h32yF2r0co8Pv8BbLiWxDczDs/CtQi1v4hWzu8Wn2FKtuO+6
         luxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376864; x=1797981664;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W13WKZzdfa/3xoZJT0TAU6qLiQ+ZztgPIQvQfRrB6TE=;
        b=grZtTVoDVoYWwvYlMfHp1MrhPxq8AMcmOJ++UIPgWMGRmwkCwDmt6JVoHmYs+8S5FR
         4GaI+/pdV2BRqctAlwiaDf4TWDrTcE53qr9X/HQsILO7pv1PDhgwfpu4mZDK8moJBkx4
         WKYwj1pYtJjzjU+WSCkX62RD3M1Ghh+61zNYQvuJTzEZ8tI/L/wgbGKx2cI0dValGniU
         k3PAGzqxHTO//EVwGjf5UeM1LHaxfoZf9mRQKOd2YdBB/FQkQsqfVC39nfEMDpvHI4wa
         eK+dyIIxrI6/wHIQoIQK7VobhjwPFgV4wb7oO995l3WUmtACn6U912QcWCNkWnaZlUj2
         VSbQ==
X-Forwarded-Encrypted: i=1; AL+hErG8PrWgZ6wu4+SgYOI7ThPUfCg0zYKXJNXhyJQuzOLc9nv2x6eI3AEateswAu6nrkpmdHu9ZaOmfBFuIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFG9wJM7ibpMq5RGgv1pjt2wsV0mRfrLg4O4wug/vhYqzKg0J5l
	pKfi4HJ/l54OK6BDLNPEltTb3jSOvSfWVbX9MPIY80YMjXegM9Fyxs8k
X-Gm-Gg: AZFdTZfOS+JnET3yQNv6jbnzE3XEtvzFNewAjPptoi+2+n27TWnAvYFBzkFV/0TQxOT
	zMGYfRiGWgE/e6XoSYIvt+WaeKh+ZSkbeLBd0ESygIW/snrRLiEpAIoi7+4oe9s08XDcPFN3AN8
	5UFY6/vI8NqI3DWfALQ/OfanEB/Q1lKEhLMu1UocP4Ndg9gkfS9cNPZh7/5/GWL6dc3MmQPMJIp
	+itAK+ytT2t46aB5+swgbAvp+ClJ6ATx883FCO4KMedE3DuHi2P52o501S4l60EJO+GIq7ecgyA
	XPjyhCTMkq7hUe82L5DZa48rMB6rvuJmRkcalUqioY5qY87G2J5TxfX5HCZIj/STKB/akXtdsHR
	Cf3fWBGjK3nVHpM70Zn7ffG/JAQUZL86ZmvicRtGfKvJaEjjOy7b2LCG4068w3uKPP7pFGfsxNd
	5qEsEW2qolWtvoRFJ0xp07XhGnhiUdsHcQ6hb/g1nHSOo/cu1V8iaux0iFJO2SIoqLpjqUB4AK2
	HHOao5RInJSCWPh1obbUYthYoFNBzetBgu7zCnKJWZCNb6OpEt2q+xnItzsB0plwBybIZ7RQOeY
	VNW/DLFVTui6mBJpm5I9b7+S0kigYqcQS+XgkTU9ojSYrcySc2HSGFjR8iHb4TFVnyTM/UgB6gQ
	8dOZOuISy8pizhbicZV07vx6OqNHM/FFPc/vhHVHrOfs99kW95akn0FesbUUlgtEphCdhXZU+iB
	rp7JcRUO68PbgIhNULDxiZMqNxFjnBgFZQlpGUL/IWAT4mIw==
X-Received: by 2002:a05:6000:4386:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ea7f0a82c2mr627758f8f.22.1797376864181;
        Tue, 15 Dec 2026 15:21:04 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm1502995f8f.21.2026.12.15.15.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:21:03 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Dmitriy Barabanov <qbarabanov@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] ALSA: hda/conexant: Fix speaker and headphone on Huawei MateBook 16s
Date: Wed, 16 Dec 2026 00:21:01 +0100
Message-ID: <20261215232101.2409182-1-christophm30@gmail.com>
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
user selects the speaker while a headphone is plugged in.

The fixup for the MateBook 14 can't be reused, because it doesn't handle
GPIO1, so the headphone would remain silent.

The speaker is still audible for about 40 ms when a headphone is plugged
in, because the codec reports the jack late.

Tested with the SOF driver: boot and suspend/resume with and without a
headphone, plugging and unplugging it during playback, and selecting the
speaker while a headphone is plugged in.  Tested with snd_hda_intel: boot
with a headphone, suspend/resume, and plugging and unplugging it during
playback.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Dmitriy Barabanov posted a quirk for the same machine on 2026-12-13:
https://lore.kernel.org/linux-sound/20261213140220.40362-1-qbarabanov@gmail.com/

Compared to that one, this patch caches the connection select of pin
0x16, so that it survives a resume, keeps cx_init() from turning the
speaker EAPD on again, and follows the playback switches, so that it
also works when the auto-mute mode is disabled.

 sound/hda/codecs/conexant.c | 104 ++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5b5250043a50..376a05f5c152 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -43,6 +43,9 @@ struct conexant_spec {
 	unsigned int gpio_mute_led_mask;
 	unsigned int gpio_mic_led_mask;
 	bool is_cx11880_sn6140;
+
+	/* MateBook 16s specific */
+	snd_kcontrol_put_t *output_switch_put;
 };
 
 
@@ -315,6 +318,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_MATEBOOK16S_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +892,101 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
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
+	return snd_hda_codec_amp_read(codec, nid, 0, HDA_OUTPUT, 0) & HDA_AMP_MUTE;
+}
+
+/* Select the output that is switched on, or let the jack decide */
+static void cxt_mb16s_update_output(struct hda_codec *codec)
+{
+	struct conexant_spec *spec = codec->spec;
+	bool hp_muted = cxt_mb16s_dac_muted(codec, 0x10);
+	bool spk_muted = cxt_mb16s_dac_muted(codec, 0x11);
+
+	if (hp_muted == spk_muted ||
+	    (spec->gen.automute_speaker && spec->gen.hp_jack_present))
+		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
+	else
+		cxt_mb16s_select_output(codec, spk_muted);
+}
+
+static void cxt_mb16s_hp_automute(struct hda_codec *codec,
+				  struct hda_jack_callback *jack)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	snd_hda_gen_hp_automute(codec, jack);
+
+	/* Don't wait for user space to change the switches on jack events */
+	if (jack)
+		cxt_mb16s_select_output(codec, spec->gen.hp_jack_present);
+	else
+		cxt_mb16s_update_output(codec);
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
+		cxt_mb16s_update_output(codec);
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
@@ -1149,6 +1248,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_MATEBOOK16S_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook16s_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1256,6 +1359,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
 	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
+	SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_MATEBOOK16S_SN6140),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),

base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
-- 
2.56.1

