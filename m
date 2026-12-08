Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758591;
	b=Uxp5GBIl3RYiLUXWCHB/3LXK3VJTHihMqwzGj6nd8w/5VnYb3teQDaX7hZtMGs/Ro7fk
	 McsO5k/GBRLDmCzXTbScEDvDtSEJ0lfF+M43c9QEFqooGgS0PiAhcURRMJQFZWMI+RiCl
	 vp4tdMeVaDQohw3JGDNd776UTIHdwhyeBV+4Vifdtt3x982FBz9fCkd33XfKENrhwknUL
	 Wtv1r5utxY3NmXJkavh5Kqv0dI8AV5+HLloTQQwYSTLU0mgp2gazqKyqwlImZZEEFtcWz
	 2uZNKxkbm1nfpgZMckX/yMy4M9P/VjkSLtYOIA2kyCs6Lak9VmZaTsd11sYrSMSAaWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758591;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=73gu5mVudta183GkkHNviebCx9ygNdjvmIoSTQG7TFc=;
	b=Jp7uBRiNGKZdFgvJFAS7kB6MfDp/RG2LvpZPyrfIZHlaM9EvjhzZ4fk2/qc7p4IBx6rI
	 t1EZkvOfGx1ceYHXeYekp+an6M7IqUd6EoMKydwusxQ9eoIiqlS5Dp6vNwGfEVCVALVv5
	 AVuBM1MDV1x6ig7TKqBWcO5NnWCDUOTMZh8TlB4gUtrZ4oqAThVSegyiXCISTIYkgjqaf
	 CYLcJ3kNzVOXpffihArqWiSJG8pXtd2/oT8BtmVE2IQUDWrlXEd9HxTZ7IamdQcMLI6G5
	 GV7dVldzeYE/bUXMhsTuTrELsrJyxsGuM2BtkBgZP+DJcb4ajzzPfjy5AOYXgCzqzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dT5tbDo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=McSQbUdc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dT5tbDo;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=McSQbUdc;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E774B606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E774B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dT5tbDo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=McSQbUdc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dT5tbDo;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=McSQbUdc
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D333C3379A;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=73gu5mVudta183GkkHNviebCx9ygNdjvmIoSTQG7TFc=;
	b=0dT5tbDoDWbqEcKz57+NwTcoPIlZXehy38KIxywHtGaENBsMbzwsHA8Mp2/Sd8kQ4Ywc8p
	CwbNHLsArvxH33swZEwzCTy66iHsi55i/d/YZcQGRUKxsoEETXm3E/wSaEI2DMGB7QTfmV
	8NxA87P22IMFyQwP2eNYlkUuyyax9rI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=73gu5mVudta183GkkHNviebCx9ygNdjvmIoSTQG7TFc=;
	b=McSQbUdcpIvA/LcP0I5zAuu3VOPR8IfFHlYvPaXUQ38J8McSlgdzefK8YGwf6M2VVfe4dV
	OYqYhi8xN20B2UCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=0dT5tbDo;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=McSQbUdc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=73gu5mVudta183GkkHNviebCx9ygNdjvmIoSTQG7TFc=;
	b=0dT5tbDoDWbqEcKz57+NwTcoPIlZXehy38KIxywHtGaENBsMbzwsHA8Mp2/Sd8kQ4Ywc8p
	CwbNHLsArvxH33swZEwzCTy66iHsi55i/d/YZcQGRUKxsoEETXm3E/wSaEI2DMGB7QTfmV
	8NxA87P22IMFyQwP2eNYlkUuyyax9rI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=73gu5mVudta183GkkHNviebCx9ygNdjvmIoSTQG7TFc=;
	b=McSQbUdcpIvA/LcP0I5zAuu3VOPR8IfFHlYvPaXUQ38J8McSlgdzefK8YGwf6M2VVfe4dV
	OYqYhi8xN20B2UCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 084A013A1D;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T8
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 07/12] ALSA: pcm: oss: Change runtime->access properly on mmapping
Date: Tue,  8 Dec 2026 20:36:16 +0100
Message-ID: <20261208193623.58899-8-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208193623.58899-1-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D333C3379A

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
index a04425f0e0d9..2f476e3f771d 100644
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
@@ -1005,7 +1006,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 	} else {
 		sw_params->start_threshold = runtime->boundary;
 	}
-	if (atomic_read(&substream->mmap_count) ||
+	if (in_mmap ||
 	    substream->stream == SNDRV_PCM_STREAM_CAPTURE)
 		sw_params->stop_threshold = runtime->boundary;
 	else
@@ -1014,7 +1015,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 	sw_params->period_step = 1;
 	sw_params->avail_min = substream->stream == SNDRV_PCM_STREAM_PLAYBACK ?
 		1 : runtime->period_size;
-	if (atomic_read(&substream->mmap_count) ||
+	if (in_mmap ||
 	    substream->oss.setup.nosilence) {
 		sw_params->silence_threshold = 0;
 		sw_params->silence_size = 0;
@@ -1104,7 +1105,8 @@ static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream)
 	if (mutex_lock_interruptible(&runtime->oss.params_lock))
 		return -ERESTARTSYS;
 
-	err = snd_pcm_oss_change_params_locked(substream);
+	err = snd_pcm_oss_change_params_locked(substream,
+					       !!atomic_read(&substream->mmap_count));
 	mutex_unlock(&runtime->oss.params_lock);
 	return err;
 }
@@ -1186,7 +1188,8 @@ static int snd_pcm_oss_make_ready_locked(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
+		err = snd_pcm_oss_change_params_locked(substream,
+						       !!atomic_read(&substream->mmap_count));
 		if (err < 0)
 			return err;
 	}
@@ -2953,9 +2956,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	if (!(runtime->info & SNDRV_PCM_INFO_MMAP) ||
 	    !(runtime->info & SNDRV_PCM_INFO_MMAP_VALID))
 		return -EIO;
-	if (runtime->info & SNDRV_PCM_INFO_INTERLEAVED)
-		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
-	else
+	if (!(runtime->info & SNDRV_PCM_INFO_INTERLEAVED))
 		return -EIO;
 
 	if (!mutex_trylock(&runtime->oss.buffer_lock))
@@ -2975,11 +2976,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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
@@ -2987,13 +2986,21 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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
2.53.1

