Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=fdC9/+5QmS8BNg57PfNHi38Yedbx89dOnLYjfmxvis7RAz5Ra6cRY2btnOkQucQaHfn7
	 zH1H2I+jY5I9DG9N1UD5TGQ9HAuNJ2RpywFTmX01unw7MTwFNfo7TFd/uErTiSDKo4QGD
	 YS9Kzcqyf5ekl+mGE9XF3nfNu0yO/GFvmeuFaiRF7kSETJwIvmNU37H7AdqGrabCDLoLT
	 PVDT/aVOLJa0igS69AHmIdgPbnzidBo+QqwA2Z/XZedYh4EZw2UgGNUvbFuNJvayhUuXW
	 v8EurS6QWPy1D/OwgzMZ25qqJtc0KrN0BQ3JaDzj/TuIgME8lpQPwjoGqqPwMisvpPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=w5ooMdUxG6iXM1sZVF/SpheBA1di85RxIZkMUKfZfdM=;
	b=mc5Odl2xRY8odhx6C6JPO5Ig3P4gEu3ewEzcsiD+ssFIa0z/tKpgvJFAoODM0/g9CAgA
	 KJdX0hae4OnOiTndbb+dCqPOpQZZRIoQGjtmuAUQ+zKxKowwhAt5sl/Bf2uWfIZbzmyHy
	 kS8wx0AuDYDlof2ArKxnpY8J4o25D+ORcY23zehZprJWK/eMTBK9VQQ7bMQBFTUPGIas0
	 vrYvHUYyrxMoBuFImYBEUkdBuDNG2EUGWTa6SEOwMJRviDG/7xI4bhPqkGO2XiDhyc0yE
	 rskRxyn/LX816cBqPCsFfDqyB/Z7FkTnFXgT9QzmVW4CpVDL9awLRMYz90hF7ZlwX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="F2NAA11/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XNKHWtBQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="F2NAA11/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XNKHWtBQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C70E606A326
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C70E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F2NAA11/;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XNKHWtBQ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F2NAA11/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XNKHWtBQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C38A438682;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5ooMdUxG6iXM1sZVF/SpheBA1di85RxIZkMUKfZfdM=;
	b=F2NAA11/QCHvYU8qfyfwzAJxMIP4ZmQMEQNhzcYHidUsjyvVFJmf6viEC/TS+9QdmF6tw5
	hAI921nn5JDfcgCXn1Csk9k5yKo+kdFbw0Crgc/oX3Ad84OhT95c8z3Wtc0bGIfWrRvALz
	VFnRr+ycgbYgvHJaGlNZgmbfiZlmAD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5ooMdUxG6iXM1sZVF/SpheBA1di85RxIZkMUKfZfdM=;
	b=XNKHWtBQsTAXq4AqddyFFEiXFQHii+wkE83H22EVOEZpyTEO5ryxkMiKvSrtpAi/OX7X/p
	Iii7/sgUXKmAGcAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="F2NAA11/";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=XNKHWtBQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5ooMdUxG6iXM1sZVF/SpheBA1di85RxIZkMUKfZfdM=;
	b=F2NAA11/QCHvYU8qfyfwzAJxMIP4ZmQMEQNhzcYHidUsjyvVFJmf6viEC/TS+9QdmF6tw5
	hAI921nn5JDfcgCXn1Csk9k5yKo+kdFbw0Crgc/oX3Ad84OhT95c8z3Wtc0bGIfWrRvALz
	VFnRr+ycgbYgvHJaGlNZgmbfiZlmAD0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5ooMdUxG6iXM1sZVF/SpheBA1di85RxIZkMUKfZfdM=;
	b=XNKHWtBQsTAXq4AqddyFFEiXFQHii+wkE83H22EVOEZpyTEO5ryxkMiKvSrtpAi/OX7X/p
	Iii7/sgUXKmAGcAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 86BA6137AC;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 4/7] ALSA: pcm: oss: Change runtime->access properly on mmapping
Date: Sun,  6 Dec 2026 18:34:06 +0100
Message-ID: <20261206173412.2111488-5-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173412.2111488-1-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: C38A438682
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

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

The check of runtime->oss.plugin_first was dropped because
snd_pcm_oss_change_params_locked() treats as a direct access-only when
in_mmap=true is passed.

As a slight side-effect by this change, the parameters will be reset
if application tries to mmap even if the currently applied parameters
are incompatible for mmap, while it did retain in the past somehow.
But, this is basically a faulty operation, per se, so it's actually
more correct behavior.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 39 +++++++++++++++++++--------------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 8892e23b47aa..ed1a62d025f7 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -845,7 +845,8 @@ static void snd_pcm_oss_release_buffers(struct snd_pcm_substream *substream)
 }
 
 /* call with params_lock held */
-static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
+static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream,
+					    bool in_mmap)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct snd_pcm_hw_params *params, *sparams;
@@ -869,7 +870,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 		goto failure;
 	}
 
-	if (atomic_read(&substream->mmap_count))
+	if (in_mmap)
 		direct = 1;
 	else
 		direct = substream->oss.setup.direct;
@@ -878,7 +879,7 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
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
@@ -1190,7 +1192,8 @@ static int snd_pcm_oss_make_ready_locked(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
+		err = snd_pcm_oss_change_params_locked(substream,
+						       !!atomic_read(&substream->mmap_count));
 		if (err < 0)
 			return err;
 	}
@@ -2928,9 +2931,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	runtime = substream->runtime;
 	if (!(runtime->info & SNDRV_PCM_INFO_MMAP_VALID))
 		return -EIO;
-	if (runtime->info & SNDRV_PCM_INFO_INTERLEAVED)
-		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
-	else
+	if (!(runtime->info & SNDRV_PCM_INFO_INTERLEAVED))
 		return -EIO;
 
 	/* use mutex_trylock() for params_lock for avoiding a deadlock
@@ -2950,25 +2951,23 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		goto unlock;
 	}
 
-	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
-		if (err < 0)
-			goto unlock;
-	}
-#ifdef CONFIG_SND_PCM_OSS_PLUGINS
-	if (runtime->oss.plugin_first != NULL) {
-		err = -EIO;
+	/* re-setup params: access is changed to MMAP */
+	runtime->oss.params = 1;
+	err = snd_pcm_oss_change_params_locked(substream, true);
+	if (err < 0) {
+		runtime->oss.params = 1; /* force to re-setup */
 		goto unlock;
 	}
-#endif
 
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

