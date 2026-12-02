Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221003;
	b=BVPgbQsmf/WR2brMVeo48czm+KYhbCP70hRAj+U2kSdnEXuxRdPSBQaX1nLFJnOmyUhf
	 dtd85+TGN55/pAM58Tv1R6FC0omqcb85EjAH9gb9riL5jVkcjR5FHgPxfvLW3lrCtnYgI
	 H17wydiq6wOjkwp+k7h26n1s0dmfXPFMcV221jJeqZlEQ8IJAQjiksEnKQQSTblgj7dDE
	 SlbDRU3K16frZmwTj0hm/oRc1mit/rmngxJJhpf0pGvdvYbQLEEn2YdW/k23KiL7A1unJ
	 +KsieG7je5dhjN/anK2uQnE7LsAPCp2RSx/dXxyJYSwi13qmXLuRUDiyk/YnA7efypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221003;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=apCB7Q6imP4ml4Q/lRYn45X5bUOCtASpPst1hdaMAzo=;
	b=nc0HPf+Q7NzzhB1zRJ4pvLlzcv0xXf89k7/HZ2zwOgzsvUK9ieMNAQvNQpnSrhQVQmYF
	 +mHyv+IaoFnbkNmDtrpgSwdghtbHTnnQ/pc8Oi7mijw6XPzLPCOZ/7aLsh11Bmkud3JPq
	 4o5gyivs6+u7n15OvbAsEbNXhd4idU+B6bjnrZHzLbh/laxnTkPDVyvilaKHnkLD9+mrw
	 17UIh/kHoPh0JFkLihn7HhMKrJCwlmB+DOq8f+1wTPVUPWqreSnt2Q7XcexxBE/srPeGg
	 R83lLxRfQwRHUkAhGxsMhXka2fTodj6Bn3WoClOJLuNffhcdLs9ffio4VAmnzTw6jSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KUQ9+JnV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jNTEAx6x;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KUQ9+JnV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jNTEAx6x;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667D0606A338
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 14:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667D0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KUQ9+JnV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jNTEAx6x;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KUQ9+JnV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jNTEAx6x
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7BAE82257F;
	Wed,  2 Dec 2026 14:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796220994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=apCB7Q6imP4ml4Q/lRYn45X5bUOCtASpPst1hdaMAzo=;
	b=KUQ9+JnVK96P49+gtX4qJCajZuh7vM2QKtB1qzadkbKqFOeXviRZso0hIJUOMADt2jqa+a
	w1WQUpdRM4jYeeYEpcMV3HyKodtXbRTjjwat9qmJOpWqsdNnXe5RO4KxympgmBvTpFySZ+
	C0sfyS4OKSmaV5+EJje116msWuCUl14=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796220994;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=apCB7Q6imP4ml4Q/lRYn45X5bUOCtASpPst1hdaMAzo=;
	b=jNTEAx6xbCyl9rRTp4NNAuZ3+vvF3p2ChLYS10KxoBHSbyybtpSNhQpSOQJ0WBE/4SudKl
	NOLDZnA4y0AdaYAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796220994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=apCB7Q6imP4ml4Q/lRYn45X5bUOCtASpPst1hdaMAzo=;
	b=KUQ9+JnVK96P49+gtX4qJCajZuh7vM2QKtB1qzadkbKqFOeXviRZso0hIJUOMADt2jqa+a
	w1WQUpdRM4jYeeYEpcMV3HyKodtXbRTjjwat9qmJOpWqsdNnXe5RO4KxympgmBvTpFySZ+
	C0sfyS4OKSmaV5+EJje116msWuCUl14=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796220994;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=apCB7Q6imP4ml4Q/lRYn45X5bUOCtASpPst1hdaMAzo=;
	b=jNTEAx6xbCyl9rRTp4NNAuZ3+vvF3p2ChLYS10KxoBHSbyybtpSNhQpSOQJ0WBE/4SudKl
	NOLDZnA4y0AdaYAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 439B11348F;
	Wed,  2 Dec 2026 14:16:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GUzuBkIoEGt8VAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 14:16:34 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
Date: Wed,  2 Dec 2026 15:16:30 +0100
Message-ID: <20261202141631.688337-1-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email];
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
 sound/usb/mixer.c | 30 +++++++++++++++---------------
 sound/usb/mixer.h |  4 ++--
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 95209ec006b3..7371c8babe3a 100644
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

