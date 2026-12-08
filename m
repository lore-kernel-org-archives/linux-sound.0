Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=xPJZZWHMwFBBcTSucitGn7SsDSyHNjXTVrGu7HzjrTlywiVauxD6mPL/5b0N27ef2w/L
	 NnFxTFRGbczU9yxyeZg1w3eBTu5fbfJldHoBpDMDoS/dS6KdDOwiYlUzn8BC1vj7K/HNM
	 erd/8nmmJsyTOPmOpkj04LXmfIvHta1VWiEdS+WnfCULMBN9rsNi3dBmbGD60w0bJ0XGK
	 tY3C1M9lzU/4Jhw2y2Utgk3DYwVcrwwtIHoHS1sXkel+AxLLF40rQsqDXbJ7eUb8jvZAX
	 wotknWxFKVgZ2FV39+FYpueXIZYu1Q7fsS6RrUjkxfUOqev+ej8BHj2QTSLF6BSbZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=T1Q2Dx0YwLN4+2pwsT6AnrlTLTwJqYSDdVrzrrPmnUc=;
	b=3gyHZFQXc1GVshiC8uyxAItaowyuf5X4h3tG0yoLaIPHthiGpvc1izMvlmL6uHHiIygM
	 Gq2MMCr224wHHW+KHzDyRG3oDFdXicho5mRTMXXuK/m7S7Bd+NUXwrQJkpO/DPQLuB09j
	 sfZK4Ai+IUkYULHOd9wFVEzN/GeWvlYks7vHxeVxk9AhAkH29hwM60XjH+N4gNhD+fGor
	 FgGTNcA9mLldFcQq1ekuVhhLO54tFHTIqMNbsNkD2eGQTy+6ZJbZAmLkLBuKGGnyIO6Ez
	 kjKAqEQ9qgwPP6cm/3RMj+G/FsXvBBrc1/6TT1L665Lf4umpkyRAYcthThFIX5NwA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWoDTFiG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vh2I1Bwb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWoDTFiG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vh2I1Bwb;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D3606A33B
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWoDTFiG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vh2I1Bwb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iWoDTFiG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vh2I1Bwb
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 158CD21E14;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T1Q2Dx0YwLN4+2pwsT6AnrlTLTwJqYSDdVrzrrPmnUc=;
	b=iWoDTFiGOx3hNzTiMFJ2aJV0IOD/9+4XtRQQyLtJKFQZrPPdA6lRIyhI+RzHDb7l4hXKIc
	+9S5hiWzsjHGhrWj9bSaxR9xcjJfXbDpe5m4ES5wMPf2niKNri+2nnbNYHHdvZfTJu5tzJ
	j1iv5pm+sAtEM5T1cWU9pUn2SnFZt9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T1Q2Dx0YwLN4+2pwsT6AnrlTLTwJqYSDdVrzrrPmnUc=;
	b=vh2I1BwbEBzSFIyX+FzaKPHsdeyukggh4iZELjMmhWKyK4tEI6fm9ic4WivOwxfvM3QjYv
	6DE5Ex3K/X3le1CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T1Q2Dx0YwLN4+2pwsT6AnrlTLTwJqYSDdVrzrrPmnUc=;
	b=iWoDTFiGOx3hNzTiMFJ2aJV0IOD/9+4XtRQQyLtJKFQZrPPdA6lRIyhI+RzHDb7l4hXKIc
	+9S5hiWzsjHGhrWj9bSaxR9xcjJfXbDpe5m4ES5wMPf2niKNri+2nnbNYHHdvZfTJu5tzJ
	j1iv5pm+sAtEM5T1cWU9pUn2SnFZt9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T1Q2Dx0YwLN4+2pwsT6AnrlTLTwJqYSDdVrzrrPmnUc=;
	b=vh2I1BwbEBzSFIyX+FzaKPHsdeyukggh4iZELjMmhWKyK4tEI6fm9ic4WivOwxfvM3QjYv
	6DE5Ex3K/X3le1CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DF69E136E7;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T8
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 07/11] ALSA: pcm: oss: Change runtime->access properly on mmapping
Date: Tue,  8 Dec 2026 15:21:48 +0100
Message-ID: <20261208142155.2730929-8-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208142155.2730929-1-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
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

In snd_pcm_oss_mmap(), runtime->access is forcibly rewritten to
SNDRV_PCM_ACCESS_MMAP_INTERLEAVED without locking, but this should
have been done more properly via snd_pcm_oss_change_params*() call,
since the driver could deal with buffers differently (in theory).

Now let's forcibly update parameters for the mmap;
snd_pcm_oss_change_params_locked() receives a new argument in_mmap,
and this flag is used through the function instead of spontaneous
atomic_read(&substream->mmap_count) checks.  The callers of this
function passes the in_mmap flag appropriately from mmap_count checks,
instead.

The parameters are set up at first as a preliminary, then check
whether a plugin is required.  If yes, this is incompatible with mmap.
After that point, re-setup the parameters in a direct access mode.

As a slight side-effect by this change, the parameters will be reset
if application tries to mmap even if the currently applied parameters
are incompatible for mmap, while it did retain in the past somehow.
But, this is basically a faulty operation, per se, so it's actually
more correct behavior.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 39 +++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index dd1442c66417..2186fdd9c59a 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -846,7 +846,8 @@ static void snd_pcm_oss_release_buffers(struct snd_pcm_substream *substream)
 }
 
 /* call with params_lock held */
-static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
+static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream,
+					    bool in_mmap)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct snd_pcm_hw_params *params, *sparams;
@@ -870,7 +871,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 		goto failure;
 	}
 
-	if (atomic_read(&substream->mmap_count))
+	if (in_mmap)
 		direct = 1;
 	else
 		direct = substream->oss.setup.direct;
@@ -879,7 +880,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 	_snd_pcm_hw_param_setinteger(sparams, SNDRV_PCM_HW_PARAM_PERIODS);
 	_snd_pcm_hw_param_min(sparams, SNDRV_PCM_HW_PARAM_PERIODS, 2, 0);
 	snd_mask_none(&mask);
-	if (atomic_read(&substream->mmap_count))
+	if (in_mmap)
 		snd_mask_set(&mask, SNDRV_PCM_ACCESS_MMAP_INTERLEAVED);
 	else {
 		snd_mask_set(&mask, SNDRV_PCM_ACCESS_RW_INTERLEAVED);
@@ -1006,7 +1007,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 	} else {
 		sw_params->start_threshold = runtime->boundary;
 	}
-	if (atomic_read(&substream->mmap_count) ||
+	if (in_mmap ||
 	    substream->stream == SNDRV_PCM_STREAM_CAPTURE)
 		sw_params->stop_threshold = runtime->boundary;
 	else
@@ -1015,7 +1016,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 	sw_params->period_step = 1;
 	sw_params->avail_min = substream->stream == SNDRV_PCM_STREAM_PLAYBACK ?
 		1 : runtime->period_size;
-	if (atomic_read(&substream->mmap_count) ||
+	if (in_mmap ||
 	    substream->oss.setup.nosilence) {
 		sw_params->silence_threshold = 0;
 		sw_params->silence_size = 0;
@@ -1105,7 +1106,8 @@ static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream)
 	if (mutex_lock_interruptible(&runtime->oss.params_lock))
 		return -ERESTARTSYS;
 
-	err = snd_pcm_oss_change_params_locked(substream);
+	err = snd_pcm_oss_change_params_locked(substream,
+					       !!atomic_read(&substream->mmap_count));
 	mutex_unlock(&runtime->oss.params_lock);
 	return err;
 }
@@ -1191,7 +1193,8 @@ static int snd_pcm_oss_make_ready_locked(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
+		err = snd_pcm_oss_change_params_locked(substream,
+						       !!atomic_read(&substream->mmap_count));
 		if (err < 0)
 			return err;
 	}
@@ -2957,9 +2960,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	if (!(runtime->info & SNDRV_PCM_INFO_MMAP) ||
 	    !(runtime->info & SNDRV_PCM_INFO_MMAP_VALID))
 		return -EIO;
-	if (runtime->info & SNDRV_PCM_INFO_INTERLEAVED)
-		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
-	else
+	if (!(runtime->info & SNDRV_PCM_INFO_INTERLEAVED))
 		return -EIO;
 
 	if (!mutex_trylock(&runtime->oss.buffer_lock))
@@ -2979,11 +2980,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		goto unlock;
 	}
 
-	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
-		if (err < 0)
-			goto unlock;
-	}
+	err = snd_pcm_oss_change_params_locked(substream, false);
+	if (err < 0)
+		goto unlock;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	if (runtime->oss.plugin_first != NULL) {
 		err = -EIO;
@@ -2991,13 +2990,21 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	}
 #endif
 
+	/* re-setup params: access is changed to MMAP */
+	runtime->oss.params = 1;
+	err = snd_pcm_oss_change_params_locked(substream, true);
+	if (err < 0)
+		goto unlock;
+
 	/* set VM_READ access as well to fix memset() routines that do
 	   reads before writes (to improve performance) */
 	vm_flags_set(area, VM_READ);
 
 	err = snd_pcm_mmap_data(substream, file, area);
-	if (err < 0)
+	if (err < 0) {
+		runtime->oss.params = 1; /* force to re-setup */
 		goto unlock;
+	}
 	runtime->oss.mmap_bytes = area->vm_end - area->vm_start;
 	runtime->silence_threshold = 0;
 	runtime->silence_size = 0;
-- 
2.53.0

