Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227077;
	b=gVcfRDD6b+VXatrqcnkqEOmxewQHpAKDYSl/MTAmFSzR4dFJ49GKkCyurmsfC/wnG6Lk
	 7ERq9dwRqBBIyhJms24AJkrVUFCIeZ0kFvOHUd4Zs1Ayqv1ZGTiwdajDwYd306AYpvpC/
	 nAkr+CywPLrdBgVgzVozUR0DQsI5GrEMgB+++JdTiPQj0HRYuZEYvKAbTeLb48izlm8Es
	 82Wp6oBPboliaDZ/pB0ZWldpLB0yBQ/VU1nM8/xIfB4iDc5G8wkjb+kiG6gGHXVJr7Mrh
	 r9uK0UjnvwvQmdtrlub/GFhPQX78k+Ri4WMW+bAsZOG/ZhdB7W5W3QjLQREfCBUFs7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227077;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=+u0EgiOWYRe8G5+QksC96jPVTTqMvXeRwDqQTrNhTzk=;
	b=GkHMUZDSlpaGonFkiLqPEbfFjr42MwXZGlAOp9r3rLrkC6hTV/0xBeWX1nCWa9U0jCFs
	 x+aGbSbryfdUe3h8hvmMtV62zuVDCRuIEtv/gSsU2i7oI5eFwBotyXwcPX9pOdwQkAc7I
	 pMsumgwu+4gBv1wvmM1JeEucS6J1CF8mY2ZWGWvhV+zvnaROvf8Qme5MRVT/ESmjr1RKz
	 am1U2XlbEoRUFcMf/nO85igGtkHQYI8Ga4ubgUjRvzy9ANZxjrOqTVAmgTTr3V4uA/A72
	 yJG+Klea4ubbLiC1JMrUKO2GzUIPIWTETE6HLY8ONWL1Cti6e1dPtg5worYdz3qugyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZcDxYnPI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hB30tI6f;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="lcDOu1l/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zOpyCu7k;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD60606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZcDxYnPI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hB30tI6f;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lcDOu1l/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zOpyCu7k
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E37D31FF86;
	Wed,  2 Dec 2026 15:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227075; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+u0EgiOWYRe8G5+QksC96jPVTTqMvXeRwDqQTrNhTzk=;
	b=ZcDxYnPIWbgBpiq9kBZTY8kpPqHE3I6FvJCimliB8T0LLZ5Zaz9sJnJ7qTY+9quMG6cDLu
	wgO+ORHSK0sx8XNjDkCO+Gsc3G55K2xeTRmN/wUWnRdfrkbeWiUc8+L+Ww43X0S+Dt6VWQ
	Hd9aa5QfyeHvZr+GUDVi6Fk2+RHqAHo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227075;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+u0EgiOWYRe8G5+QksC96jPVTTqMvXeRwDqQTrNhTzk=;
	b=hB30tI6faQmsen3bDEpDO3hRtpz18Rq/pBgwTGcjUMsrrCMlOe1morPz4OdY7Txjif1Mm8
	mfEdyNC0a6jC3kBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227074; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+u0EgiOWYRe8G5+QksC96jPVTTqMvXeRwDqQTrNhTzk=;
	b=lcDOu1l/cKLWyaeuWKGbAqbbPCff07YollS3W/j2qTi7wUo6YBKf/k9gl907e8nmLChOWV
	LnoVrwDuXGkXXdk9MKwgpF8LVCBa75hNoqtTh40MJY2AwNnztYTJsALuyyL6OIcemFP/i9
	KYsC94wxyBklmQoYcm/mXqb7rk/SU5Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227074;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+u0EgiOWYRe8G5+QksC96jPVTTqMvXeRwDqQTrNhTzk=;
	b=zOpyCu7kquzyJl0hQsdPbDn3AWbEUQVaHRojZjoz/dgavrlr9GYexs7ZkpU96osRcL78wS
	0V+5dCaP5Bwji9AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC81C1348F;
	Wed,  2 Dec 2026 15:57:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hNG0IAJAEGuoPwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:57:54 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
Date: Wed,  2 Dec 2026 16:57:52 +0100
Message-ID: <20261202155753.722075-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

The previous fix to support up to 64 channels on mixer misses a few
places and some remain still as 32bit int, which would lead to
misbehavior like unexpected writable elements.

Cover the missing conversion to 64bit.

While we're at it, change usb_mixer_elem_info.master_readonly to bool
for clarity, too.

Fixes: 16ee07bfa935 ("ALSA: usb-audio: Extend max number of channels to 64")
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
v1->v2: use BIT_U64() for UAC1 just for consistency

 sound/usb/mixer.c | 32 ++++++++++++++++----------------
 sound/usb/mixer.h |  4 ++--
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 95209ec006b3..7512df1c964b 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -588,9 +588,9 @@ int snd_usb_set_cur_mix_value(struct usb_mixer_elem_info *cval, int channel,
 			     int index, int value)
 {
 	int err;
-	unsigned int read_only = (channel == 0) ?
+	bool read_only = (channel == 0) ?
 		cval->master_readonly :
-		cval->ch_readonly & BIT(channel - 1);
+		!!(cval->ch_readonly & BIT_U64(channel - 1));
 
 	if (read_only) {
 		usb_audio_dbg(cval->head.mixer->chip,
@@ -1416,7 +1416,7 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
 		int minchn = 0;
 		if (cval->cmask) {
 			for (i = 0; i < MAX_CHANNELS; i++)
-				if (cval->cmask & BIT(i)) {
+				if (cval->cmask & BIT_U64(i)) {
 					minchn = i + 1;
 					break;
 				}
@@ -1496,7 +1496,7 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
 	} else {
 		idx = 0;
 		for (i = 0; i < MAX_CHANNELS; i++) {
-			if (cval->cmask & BIT(i)) {
+			if (cval->cmask & BIT_U64(i)) {
 				init_cur_mix_raw(cval, i + 1, idx);
 				idx++;
 			}
@@ -1576,7 +1576,7 @@ static int mixer_ctl_feature_get(struct snd_kcontrol *kcontrol,
 	if (cval->cmask) {
 		cnt = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			err = snd_usb_get_cur_mix_value(cval, c + 1, cnt, &val);
 			if (err < 0)
@@ -1611,7 +1611,7 @@ static int mixer_ctl_feature_put(struct snd_kcontrol *kcontrol,
 	if (cval->cmask) {
 		cnt = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			err = snd_usb_get_cur_mix_value(cval, c + 1, cnt, &oval);
 			if (err < 0)
@@ -1895,7 +1895,7 @@ static void __build_feature_ctl(struct usb_mixer_interface *mixer,
 				u64 ctl_mask, int control,
 				struct usb_audio_term *iterm,
 				struct usb_audio_term *oterm,
-				int unitid, int nameid, int readonly_mask)
+				int unitid, int nameid, u64 readonly_mask)
 {
 	const struct usb_feature_control_info *ctl_info;
 	unsigned int len = 0;
@@ -1934,11 +1934,11 @@ static void __build_feature_ctl(struct usb_mixer_interface *mixer,
 
 	if (ctl_mask == 0) {
 		cval->channels = 1;	/* master channel */
-		cval->master_readonly = readonly_mask;
+		cval->master_readonly = !!readonly_mask;
 	} else {
 		int i, c = 0;
 		for (i = 0; i < MAX_CHANNELS; i++)
-			if (ctl_mask & BIT(i))
+			if (ctl_mask & BIT_U64(i))
 				c++;
 		cval->channels = c;
 		cval->ch_readonly = readonly_mask;
@@ -2057,7 +2057,7 @@ static void __build_feature_ctl(struct usb_mixer_interface *mixer,
 static void build_feature_ctl(struct mixer_build *state, void *raw_desc,
 			      u64 ctl_mask, int control,
 			      struct usb_audio_term *iterm, int unitid,
-			      int readonly_mask)
+			      u64 readonly_mask)
 {
 	struct uac_feature_unit_descriptor *desc = raw_desc;
 	int nameid = uac_feature_unit_iFeature(desc);
@@ -2292,7 +2292,7 @@ static int parse_audio_feature_unit(struct mixer_build *state, int unitid,
 				mask = snd_usb_combine_bytes(bmaControls +
 							     csize * (j+1), csize);
 				if (mask & BIT(i))
-					ch_bits |= BIT(j);
+					ch_bits |= BIT_U64(j);
 			}
 			/* audio class v1 controls are never read-only */
 
@@ -2310,7 +2310,7 @@ static int parse_audio_feature_unit(struct mixer_build *state, int unitid,
 	} else { /* UAC_VERSION_2/3 */
 		for (i = 0; i < ARRAY_SIZE(audio_feature_info); i++) {
 			u64 ch_bits = 0;
-			unsigned int ch_read_only = 0;
+			u64 ch_read_only = 0;
 			int control = audio_feature_info[i].control;
 
 			for (j = 0; j < channels; j++) {
@@ -2319,9 +2319,9 @@ static int parse_audio_feature_unit(struct mixer_build *state, int unitid,
 				mask = snd_usb_combine_bytes(bmaControls +
 							     csize * (j+1), csize);
 				if (uac_v2v3_control_is_readable(mask, control)) {
-					ch_bits |= BIT(j);
+					ch_bits |= BIT_U64(j);
 					if (!uac_v2v3_control_is_writeable(mask, control))
-						ch_read_only |= BIT(j);
+						ch_read_only |= BIT_U64(j);
 				}
 			}
 
@@ -2417,7 +2417,7 @@ static void build_mixer_unit_ctl(struct mixer_build *state,
 		__u8 *c = uac_mixer_unit_bmControls(desc, state->mixer->protocol);
 
 		if (check_matrix_bitmap(c, in_ch, i, num_outs)) {
-			cval->cmask |= BIT(i);
+			cval->cmask |= BIT_U64(i);
 			cval->channels++;
 		}
 	}
@@ -4013,7 +4013,7 @@ static int restore_mixer_value(struct usb_mixer_elem_list *list)
 	if (cval->cmask) {
 		idx = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			if (test_bit(c + 1, cval->cached)) {
 				err = snd_usb_set_cur_mix_value(cval, c + 1, idx,
diff --git a/sound/usb/mixer.h b/sound/usb/mixer.h
index c40f832852be..559e3a48267b 100644
--- a/sound/usb/mixer.h
+++ b/sound/usb/mixer.h
@@ -86,8 +86,8 @@ struct usb_mixer_elem_info {
 	unsigned int control;	/* CS or ICN (high byte) */
 	u64 cmask; /* channel mask bitmap: 0 = master */
 	unsigned int idx_off; /* Control index offset */
-	unsigned int ch_readonly;
-	unsigned int master_readonly;
+	u64 ch_readonly;
+	bool master_readonly;
 	int channels;
 	int val_type;
 	int min, max, res;
-- 
2.53.0

