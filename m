Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797664779;
	b=t71hjzNpV94CVAjMv1RAgLd210Rhwi/aovZLQB99/EwiEtOBbmbn9xd+ZlQwtVX1RlBC
	 HXI0Lxj3Yqsk2EdfhiArCgiauch6FGLTlR4UAQpIRDD3rpOnriWVK7kV94FRZdsgwwnM8
	 KhisWDa/86M7w77PxkrDyptqquVE1OnzgAugy8TLJ1rnALqeD4QD2yPLe3/8NX5yEevPJ
	 /CLr8WNSSoamCAp9cPsPyxRb8b8Zpr7ySpw68y6KhLCk7+R/4bfc0FYV5ZR5ViCWyorl8
	 yG+oKGrrOUsHu/zfeYFUPyByQ3ZHKAM6/29kxIDOZVspqpjbMHdBM9zMQpDexQ5jrMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=9uUfeOXv58T2iZn0e78AO8ybqxy5zMkTIWrPYA5n1/k=;
	b=g/eyy+3hYx/6oAS2R4byledVkiyA2kVECaZRIazH4bXIQZx+b9fcAT51bXthLTIxRL6g
	 RhC+8E+iGXWVrQWpRRXs80hXuTyk3t5pTkX47MO+jo7MaqWvrYkn8MAFUEZvzM9yLnhY9
	 rXtRq+C6LHlJtNikpqfTatcdW8a13K56ARfrb+b8kVioAo7H7yvVIRrbF0eY7qH5EUnAM
	 Q/ER7pmpHmv6z+QVJGEr1kWKwSxvPvpzkAESJ7gwnmbraUBs5i5GtvqBv86O8nCUhU9bq
	 rYgVLWPxvMlABJbYNJLa/tyknS8tAS2RfHSQFdVFu/ywecJURpezEHjqO9nUdOSyE6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=YpRyG1m4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDC5606A336;
	Sat, 19 Dec 2026 07:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=YpRyG1m4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797664779;
	b=hyUgTYNysjCRSShligs5YWuvaXn+ZBb4txDeg/T+JB391/zfVUpJYV4HOU10pLWRkmtx
	 V8fcNryujEPqwWWCVYWzeJLxytVEjZX7mF5N02CUpTfdcY/X0vVYt22YxjMKXqvIrzUBf
	 sJnCDUSsDf1CloVv+b1JPwMDQl4GNxrfKyf6farguRoGwNfn+x7LFuj6xzXTZNL2PkX/d
	 QXzotoJPtZBxSAWgmRL+E3+Tc7PGa5MLtkENcvfT8u5T36XMVBqWNQnV5acWlaiP4i1IM
	 4YZ9DNfvZN0uEsJkI4U12kU6Qsoxcif/6SSZyRqxLWzNmgTummKnofSe87fJ7mwKzPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797664779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=9uUfeOXv58T2iZn0e78AO8ybqxy5zMkTIWrPYA5n1/k=;
	b=QvKedQWbFtZcbGDx1eLnbfGB7BqvEuN/khC/9RhyROcvhruhDac59epnKDSHgPaUiLgO
	 GGlKaqMNb0OgbiPBbHCpTUv/8eUIFxYIY5OyGuBg2EiPeE8+DNPaXB/jmzexDV9hYod2P
	 pE7x5xCrXzFbi77UNsP1jWH9SXfT1z5LBDUHy/k8aLzxX6Km7WGOov9nGXguVZM+iFApJ
	 eVmJWsFrYReHNHNUdnwZDkkfivBI8SZLYVLgZWBL7pDM8WyDNZQztNJE2G4YXlmPTG03F
	 oLa7a9S55imMaYPZoGO/ersnlO39idyd0bshb4Th05/pKnDCu909W5Ld7bPDSELC9XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1ABD61F000DB;
	Sat, 19 Dec 2026 07:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797664779; bh=9uUfeOXv58T2iZn0e78AO8ybqxy5zMkTIWrPYA5n1/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YpRyG1m4r0k8ei4/nYTi8nMlHDm7C6T0IO5hL20wn73mV2TzUuwsZM3tMB7HOaCx3
	 b4O7aEMpamjlVDhWj7rPxVkE/UE9S5TIBNiu0cPHzB20uRarDbsB4E1ITXSUNC3AkE
	 RNbC23IYZxgSCqInKO1iOVKglV9AVrgVpM0jhUpc=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C9E05573F;
	Sat, 19 Dec 2026 07:19:37 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Sat, 19 Dec 2026 15:16:35 +0800
Subject: [PATCH 2/2] ALSA: usb-audio: Defer Feature Unit range diagnostics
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sound-v1-2-958a8bdf2fdd@linux.dev>
References: <20261219-sound-v1-0-958a8bdf2fdd@linux.dev>
In-Reply-To: <20261219-sound-v1-0-958a8bdf2fdd@linux.dev>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797664775; l=9903;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=B6cSMkVEyWQ7nwipoNx2X4yapzG93dQnUPnHifYXiKc=;
 b=+67BPrDZ6oMB82Wda3u8R6bpbcY32dWQuYYvpEec3rYEwajkUs0LXN6vl9m+55H75YgVN3Mgw
 DWGObiRdoWFBIOQoQ0eS4xiWdh6jBkGG+Jmf+kDNgtwBKU+Z5ndjxjX
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

get_feature_range() can report bogus dB values before a range quirk
corrects them. Feature Unit quirks can also announce changes to
controls that the driver subsequently discards.

Check the initial dB range silently. Report bogus values only for the
final range of a volume control that uses the standard dB scale.
Distinguish a missing initial scale from a TLV explicitly disabled
by a quirk so that a range correction cannot re-enable the latter.

Keep device-specific matches at debug level and report the resulting
TLV and minimum-mute settings only once the range is usable.

Fixes: d06999ca3187 ("ALSA: usb-audio: allow overriding mixer volume minima")
Link: https://lore.kernel.org/all/sashiko-outbox-267756@kernel.org/
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 sound/usb/mixer.c        | 60 +++++++++++++++++++++++++++++++-----------------
 sound/usb/mixer_quirks.c | 31 ++++++-------------------
 2 files changed, 46 insertions(+), 45 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 7d58793d468c..b4341ed027b8 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -1315,8 +1315,13 @@ static bool mixer_has_standard_tlv(struct snd_kcontrol *kctl)
 static void set_mixer_volume_tlv(struct usb_mixer_elem_info *cval,
 				 struct snd_kcontrol *kctl)
 {
+	/*
+	 * Keep the callback even if the initial dB range is bogus.
+	 * This lets us distinguish a missing dB scale from one
+	 * explicitly disabled by a quirk.
+	 */
+	kctl->tlv.c = snd_usb_mixer_vol_tlv;
 	if (cval->dBmin < cval->dBmax || !cval->initialized) {
-		kctl->tlv.c = snd_usb_mixer_vol_tlv;
 		kctl->vd[0].access |= SNDRV_CTL_ELEM_ACCESS_TLV_READ |
 				      SNDRV_CTL_ELEM_ACCESS_TLV_CALLBACK;
 	} else {
@@ -1491,7 +1496,7 @@ static int read_mixer_range(struct usb_mixer_elem_info *cval, int default_min)
 	return 0;
 }
 
-static int update_mixer_db_range(struct usb_mixer_elem_info *cval)
+static int update_mixer_db_range(struct usb_mixer_elem_info *cval, bool report)
 {
 	/* USB descriptions contain the dB scale in 1/256 dB unit
 	 * while ALSA TLV contains in 1/100 dB unit
@@ -1508,17 +1513,15 @@ static int update_mixer_db_range(struct usb_mixer_elem_info *cval)
 			/* totally crap, return an error */
 			return -EINVAL;
 		}
-	} else {
-		/* if the max volume is too low, it's likely a bogus range;
-		 * here we use -96dB as the threshold
-		 */
-		if (cval->dBmax <= -9600) {
+	} else if (cval->dBmax <= -9600) {
+		/* A maximum volume of -96 dB or less is likely bogus. */
+		if (report && cval->max > cval->min)
 			usb_audio_info(cval->head.mixer->chip,
 				       "%d:%d: bogus dB values (%d/%d), disabling dB reporting\n",
 				       cval->head.id, mixer_ctrl_intf(cval->head.mixer),
 				       cval->dBmin, cval->dBmax);
-			cval->dBmin = cval->dBmax = 0;
-		}
+		cval->dBmin = 0;
+		cval->dBmax = 0;
 	}
 
 	return 0;
@@ -1562,7 +1565,7 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
 		snd_usb_mixer_apply_special_range_quirks(cval, kctl);
 		apply_mixer_range_table(cval, kctl);
 	}
-	ret = update_mixer_db_range(cval);
+	ret = update_mixer_db_range(cval, kctl && mixer_has_standard_tlv(kctl));
 	if (ret < 0)
 		return ret;
 	init_mixer_values(cval);
@@ -1618,8 +1621,10 @@ static int get_feature_range(struct usb_mixer_elem_info *cval,
 			      const struct usbmix_name_map *map)
 {
 	struct usb_mixer_interface *mixer = cval->head.mixer;
+	bool volume = cval->control == UAC_FU_VOLUME;
+	bool mapped_db = volume && map && map->dB;
 	bool had_standard_tlv = false, special_tlv;
-	bool rule_applied;
+	bool rule_applied, report_db;
 	int ret, db_ret = 0;
 
 	ret = read_mixer_range(cval, 0);
@@ -1628,10 +1633,11 @@ static int get_feature_range(struct usb_mixer_elem_info *cval,
 
 	if (!ret) {
 		snd_usb_mixer_apply_special_range_quirks(cval, kctl);
-		db_ret = update_mixer_db_range(cval);
+		/* A range quirk may still fix an invalid dB scale. */
+		db_ret = update_mixer_db_range(cval, false);
 	}
 
-	if (cval->control == UAC_FU_VOLUME) {
+	if (volume) {
 		check_mapped_dB(map, cval);
 		set_mixer_volume_tlv(cval, kctl);
 		had_standard_tlv = mixer_has_standard_tlv(kctl);
@@ -1645,31 +1651,43 @@ static int get_feature_range(struct usb_mixer_elem_info *cval,
 		return ret;
 	}
 
-	/* Don't replace a device-specific TLV or re-enable one it disabled. */
-	special_tlv = !mixer_has_standard_tlv(kctl) &&
-		      (had_standard_tlv ||
-		       (kctl->vd[0].access & SNDRV_CTL_ELEM_ACCESS_TLV_READ));
+	if (had_standard_tlv)
+		special_tlv = !mixer_has_standard_tlv(kctl);
+	else
+		special_tlv = volume && kctl->tlv.c != snd_usb_mixer_vol_tlv;
 
 	/* A valid user override replaces the entire table entry. */
 	rule_applied = apply_mixer_range_override(cval, kctl, map, true);
 	if (!rule_applied)
 		rule_applied = apply_mixer_range_table(cval, kctl);
 
-	if (rule_applied) {
+	/* Recheck an initially missing dB scale with diagnostics enabled. */
+	report_db = volume && !mapped_db && !special_tlv;
+	if (rule_applied || (report_db && !had_standard_tlv)) {
 		int dbmin = cval->dBmin, dbmax = cval->dBmax;
 
-		db_ret = update_mixer_db_range(cval);
-		if (cval->control == UAC_FU_VOLUME && map && map->dB) {
+		db_ret = update_mixer_db_range(cval, report_db);
+		if (mapped_db) {
 			cval->dBmin = dbmin;
 			cval->dBmax = dbmax;
 		}
-		if (cval->control == UAC_FU_VOLUME && !special_tlv)
+		if (volume && !special_tlv)
 			set_mixer_volume_tlv(cval, kctl);
 	}
 
 	if (db_ret < 0)
 		return db_ret;
 
+	if (volume && cval->max > cval->min && (special_tlv || cval->min_mute)) {
+		const char *tlv = "disabled";
+
+		if (kctl->vd[0].access & SNDRV_CTL_ELEM_ACCESS_TLV_READ)
+			tlv = special_tlv ? "custom" : "standard";
+		usb_audio_dbg(mixer->chip, "%d:%d: %s: TLV %s, min_mute=%d\n",
+			      cval->head.id, mixer_ctrl_intf(mixer), kctl->id.name,
+			      tlv, mixer_has_standard_tlv(kctl) && cval->min_mute);
+	}
+
 	init_mixer_values(cval);
 	return 0;
 }
diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 6ab868182ff5..8d442fc66f34 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -5462,19 +5462,16 @@ static void snd_usb_apply_db_scale(struct usb_mixer_interface *mixer,
 				   struct usb_mixer_elem_info *cval, struct snd_kcontrol *kctl,
 				   const unsigned int *scale, const char *desc)
 {
-	if (!scale) {
-		usb_audio_info(mixer->chip, "clearing %s dB scale on [%s] (%d/%d/%d)\n",
-			       desc, kctl->id.name, cval->min, cval->max, cval->res);
+	usb_audio_dbg(mixer->chip, "[%s] matched %s dB scale quirk (%d/%d/%d)\n",
+		      kctl->id.name, desc, cval->min, cval->max, cval->res);
 
+	if (!scale) {
 		kctl->tlv.p = NULL;
 		kctl->vd[0].access &= ~(SNDRV_CTL_ELEM_ACCESS_TLV_READ |
 					SNDRV_CTL_ELEM_ACCESS_TLV_CALLBACK);
 		return;
 	}
 
-	usb_audio_info(mixer->chip, "applying %s dB scale quirk on [%s] (%d/%d/%d)\n",
-		       desc, kctl->id.name, cval->min, cval->max, cval->res);
-
 	if (kctl->vd[0].access & SNDRV_CTL_ELEM_ACCESS_TLV_READ &&
 	    !(kctl->vd[0].access & SNDRV_CTL_ELEM_ACCESS_TLV_CALLBACK)) {
 		usb_audio_warn(mixer->chip,
@@ -5501,10 +5498,6 @@ static void snd_usb_apply_db_scale_val(struct usb_mixer_interface *mixer,
 {
 	snd_usb_apply_db_scale(mixer, cval, kctl, scale, desc);
 
-	usb_audio_info(mixer->chip,
-		       "overriding [%s] val (%d/%d/%d => %d/%d/%d) to fit %s dB scale quirk\n",
-		       kctl->id.name, cval->min, cval->max, cval->res, min, max, res, desc);
-
 	/*
 	 * We are not fixing the cached values, as get_relative_value() will
 	 * ensure userspace always sees compliant ones.
@@ -5642,9 +5635,7 @@ static void snd_ab13x_quirks(struct usb_mixer_interface *mixer, struct usb_mixer
 		 */
 		snd_usb_apply_db_scale_val(mixer, cval, kctl, scale, "AB13X", -5500, -100, 300);
 	} else if (cval->min == 0 && cval->max == 8191 && cval->res == 1) {
-		/* The final effects will be printed later. */
-		usb_audio_info(mixer->chip, "applying AB13X Capture quirk (0/8191/1 variant)\n");
-
+		usb_audio_dbg(mixer->chip, "detected AB13X Capture variant (0/8191/1)\n");
 		if (deconflict_capture_tlv_quirks(mixer, kctl))
 			snd_usb_mixer_fu_quirk_linear_scale(mixer, cval, kctl);
 	} else {
@@ -5722,9 +5713,7 @@ static void snd_usb_mv_silicon_quirks(struct usb_mixer_interface *mixer,
 				      struct snd_kcontrol *kctl)
 {
 	if (cval->min == 0 && cval->max == 4096 && cval->res == 1) {
-		/* The final effects will be printed later. */
-		usb_audio_info(mixer->chip, "applying MV-SILICON quirks (0/4096/1 variant)\n");
-
+		usb_audio_dbg(mixer->chip, "detected MV-SILICON variant (0/4096/1)\n");
 		if (deconflict_playback_tlv_quirks(mixer, kctl) ||
 		    deconflict_capture_tlv_quirks(mixer, kctl))
 			snd_usb_mixer_fu_quirk_linear_scale(mixer, cval, kctl);
@@ -5804,19 +5793,13 @@ void snd_usb_mixer_fu_apply_quirk(struct usb_mixer_interface *mixer,
 
 	/* lowest playback value is muted on some devices */
 	if (mixer->chip->quirk_flags & QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE)
-		if (strstr(kctl->id.name, "Playback")) {
-			usb_audio_info(mixer->chip,
-				       "applying playback min mute quirk\n");
+		if (strstr(kctl->id.name, "Playback"))
 			cval->min_mute = 1;
-		}
 
 	/* lowest capture value is muted on some devices */
 	if (mixer->chip->quirk_flags & QUIRK_FLAG_MIXER_CAPTURE_MIN_MUTE)
-		if (strstr(kctl->id.name, "Capture")) {
-			usb_audio_info(mixer->chip,
-				       "applying capture min mute quirk\n");
+		if (strstr(kctl->id.name, "Capture"))
 			cval->min_mute = 1;
-		}
 
 	if (mixer->chip->quirk_flags & QUIRK_FLAG_MIXER_PLAYBACK_LINEAR_VOL)
 		if (cval->control == UAC_FU_VOLUME && strstr(kctl->id.name, "Playback"))

-- 
2.56.1


