Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758593;
	b=ljfoFsHEW5DHKqbxNzWvyjn2uVYpkK/g6Zuo4Av2csIcpKz+ugQ5YytSGp9TKbWruE3O
	 0omDW7ZLCBrF/6czdDAVMJ5sDMuFniLLkZSwXQaAz76h08SCnmCvmEG1hQPkKF/+aE1fL
	 3fI7PZztIxOJsDMCwrIdMlmdVnstfuaO8THZayDO8DboVEGIMXnPSCP7HztV8gpBlBYgo
	 Gyri2H3zq2o4Zap/M1moO2yPWCWGqAfF/p5fiiMyc+MRG+yJUApm4e6mvccFiPmVYz+4B
	 fnmkjEaL73tOsC+1qjpWxLKryw1YTDbvhXcfs5fn3itxKkDwHgfnlhqsQB7m/p37VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758593;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=QNH3rbaY13X8eG1+zedYHNdOfbmNEPRT17yGOBgdcxI=;
	b=0QAAkQv5rDGkfuqDvxJ1doU+TIh88qQo+1w4n0NVseGkIP4hJnfF+qv1AKHNy70NpnK2
	 jF8q6wWgm4t8cBe3/8mZzO1zOtV3WtKuu89F+boJJcZ9ZKa/E719aZzdcFdq8MeoP70I3
	 jlDTPKVlqL2IPfFTtDgQfbnMDxGUIazKkg/HF8iFUknOBW8a/HKw86TTb2THPteHNOpcy
	 S0BTNPaHMNGTShYVK3taMAj0niFwNJ09b4PGZpgvGTf7oUjLmfuJcqfeufaBXndUsyH66
	 klGD1ulQXftodd9KTX+uiBz3HVa2fS53ZTHfsY1sz0fE6WZhvbck8+C70uI/VyCahHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ysFvi2eS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="qx6M/P4j";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2JZQaJ4p;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LoMG+U74;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE910606A339
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE910606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ysFvi2eS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qx6M/P4j;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2JZQaJ4p;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LoMG+U74
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EC4ED3379C;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNH3rbaY13X8eG1+zedYHNdOfbmNEPRT17yGOBgdcxI=;
	b=ysFvi2eSagERuHL93+9OCm9TW2S3c9NmPB4e0yCYiIxq6oAEVM9kN3TadLvR72+aIPWyz1
	+O57BmgU590io0mBVIYZ84+MNicN/D1GX5SD54LAs9ugC0fgP9xczUGeITiJAGMrjR76+N
	lQUZ933HsAQHbGeBXLcqnxQJBClg9fo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNH3rbaY13X8eG1+zedYHNdOfbmNEPRT17yGOBgdcxI=;
	b=qx6M/P4jSGG7Ek6UFgwxNuueDnCkxQVHTDXa/XL1+e2B+seelLRvIdz4Fz5wsnFAufde7Z
	ROODlvL4lW/VLNBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=2JZQaJ4p;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=LoMG+U74
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNH3rbaY13X8eG1+zedYHNdOfbmNEPRT17yGOBgdcxI=;
	b=2JZQaJ4ppB+8PnDqW6rop42zLX/QApi/U+TkHAt+cp6DrvXqh2lhVQ49v29hnbnDNJVuT1
	7BsqLP3bs1L323P6p7T6qppAC8Ec/vqccnHtUnDcwmZZ2bU+e+nQ25xoNXAsLDkInIfr+D
	N/XwX4GZVm0VfH4Vc1R2L9ckRC3aDhg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QNH3rbaY13X8eG1+zedYHNdOfbmNEPRT17yGOBgdcxI=;
	b=LoMG+U743cpF5Ewh034TAER+ZPbcvBDBqTNa0NfQvBC/MLI8tm/KbOnLOHHZ7ZQewBT1qb
	/MUFoNivwjU4+RBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6AB8113A25;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T11
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 10/12] ALSA: pcm: oss: Fix races at preparing substreams
Date: Tue,  8 Dec 2026 20:36:19 +0100
Message-ID: <20261208193623.58899-11-tiwai@suse.de>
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
X-Rspamd-Queue-Id: EC4ED3379C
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
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

snd_pcm_oss_make_ready() still has a small race window between
snd_pcm_oss_change_params() and snd_pcm_oss_prepare() calls, as the
runtime->oss.params_lock is taken separately at each place.  So it's
still possible that an unexpected state change is sneaked in between
those calls.

Also, some ioctls manipulate or refer to runtime->oss.* attributes
without locking and/or calling the PCM trigger outside the lock, which
might lead to unexpected state changes, too.

For covering those, in this patch, we apply runtime->oss.params_lock
more widely; namely,

- The calls of snd_pcm_oss_make_ready() are changed to
  snd_pcm_oss_make_ready_locked() in the params_lock, as done for each
  ioctl handlers like snd_pcm_oss_post(), snd_pcm_oss_sync(), etc.
- SNDRV_PCM_IOCTL_START and SNDRV_PCM_IOCTL_DROP ioctl calls and
  parameter are done in a single lock.
- Reduce the unnecessary uses of mutex_lock_interruptible() and use
  more guard(), instead.

Fixes: 02a5d6925cd3 ("ALSA: pcm: Avoid potential races between OSS ioctls and read/write")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 178 +++++++++++++++++----------------------
 1 file changed, 79 insertions(+), 99 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index a973ce5c754f..fafff5ef489a 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1096,21 +1096,6 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream,
 	return err;
 }
 
-/* this one takes the lock by itself */
-static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream)
-{
-	struct snd_pcm_runtime *runtime = substream->runtime;
-	int err;
-
-	if (mutex_lock_interruptible(&runtime->oss.params_lock))
-		return -ERESTARTSYS;
-
-	err = snd_pcm_oss_change_params_locked(substream,
-					       !!atomic_read(&substream->mmap_count));
-	mutex_unlock(&runtime->oss.params_lock);
-	return err;
-}
-
 static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_file, struct snd_pcm_substream **r_substream)
 {
 	int idx, err;
@@ -1122,8 +1107,10 @@ static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_fil
 			continue;
 		if (asubstream == NULL)
 			asubstream = substream;
+		guard(mutex)(&substream->runtime->oss.params_lock);
 		if (substream->runtime->oss.params) {
-			err = snd_pcm_oss_change_params(substream);
+			err = snd_pcm_oss_change_params_locked(substream,
+							       !!atomic_read(&substream->mmap_count));
 			if (err < 0)
 				return err;
 		}
@@ -1158,28 +1145,6 @@ static int snd_pcm_oss_prepare(struct snd_pcm_substream *substream)
 	return 0;
 }
 
-static int snd_pcm_oss_make_ready(struct snd_pcm_substream *substream)
-{
-	struct snd_pcm_runtime *runtime;
-	int err;
-
-	runtime = substream->runtime;
-	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream);
-		if (err < 0)
-			return err;
-	}
-	if (runtime->oss.prepare) {
-		if (mutex_lock_interruptible(&runtime->oss.params_lock))
-			return -ERESTARTSYS;
-		err = snd_pcm_oss_prepare(substream);
-		mutex_unlock(&runtime->oss.params_lock);
-		if (err < 0)
-			return err;
-	}
-	return 0;
-}
-
 /* call with params_lock held */
 static int snd_pcm_oss_make_ready_locked(struct snd_pcm_substream *substream)
 {
@@ -1588,14 +1553,13 @@ static int snd_pcm_oss_reset(struct snd_pcm_oss_file *pcm_oss_file)
 		if (!substream)
 			continue;
 		runtime = substream->runtime;
+		guard(mutex)(&runtime->oss.params_lock);
 		snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DROP, NULL);
-		mutex_lock(&runtime->oss.params_lock);
 		runtime->oss.prepare = 1;
 		runtime->oss.buffer_used = 0;
 		runtime->oss.prev_hw_ptr_period = 0;
 		runtime->oss.period_ptr = 0;
 		runtime->oss.reset_count++;
-		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
 }
@@ -1606,14 +1570,15 @@ static int snd_pcm_oss_post(struct snd_pcm_oss_file *pcm_oss_file)
 	int err;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
-	if (substream != NULL) {
-		err = snd_pcm_oss_make_ready(substream);
-		if (err < 0)
-			return err;
-		snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_START, NULL);
-	}
+	if (!substream)
+		return 0;
+	guard(mutex)(&substream->runtime->oss.params_lock);
+	err = snd_pcm_oss_make_ready_locked(substream);
+	if (err < 0)
+		return err;
 	/* note: all errors from the start action are ignored */
 	/* OSS apps do not know, how to handle them */
+	snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_START, NULL);
 	return 0;
 }
 
@@ -1679,11 +1644,11 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
 		runtime = substream->runtime;
-		if (atomic_read(&substream->mmap_count))
-			goto __direct;
 		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
 			return -ERESTARTSYS;
 		mutex_lock(&runtime->oss.params_lock);
+		if (atomic_read(&substream->mmap_count))
+			goto unlock;
 		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
 			goto unlock;
@@ -1726,39 +1691,40 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		}
 unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-		mutex_unlock(&runtime->oss.buffer_lock);
 		if (err < 0)
-			return err;
+			goto error;
 		/*
 		 * finish sync: drain the buffer
 		 */
-	      __direct:
 		saved_f_flags = substream->f_flags;
 		substream->f_flags &= ~O_NONBLOCK;
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
 		substream->f_flags = saved_f_flags;
 		if (err < 0)
-			return err;
+			goto error;
 		mutex_lock(&runtime->oss.params_lock);
 		runtime->oss.prepare = 1;
 		runtime->oss.reset_count++;
 		mutex_unlock(&runtime->oss.params_lock);
+error:
+		mutex_unlock(&runtime->oss.buffer_lock);
+		if (err < 0)
+			return err;
 	}
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
 	if (substream != NULL) {
-		err = snd_pcm_oss_make_ready(substream);
+		runtime = substream->runtime;
+		guard(mutex)(&runtime->oss.params_lock);
+		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
 			return err;
-		runtime = substream->runtime;
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DROP, NULL);
 		if (err < 0)
 			return err;
-		mutex_lock(&runtime->oss.params_lock);
 		runtime->oss.buffer_used = 0;
 		runtime->oss.prepare = 1;
 		runtime->oss.reset_count++;
-		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
 }
@@ -2087,7 +2053,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 {
 	struct snd_pcm_runtime *runtime;
 	struct snd_pcm_substream *psubstream = NULL, *csubstream = NULL;
-	int err, cmd;
+	int err = 0, cmd;
 
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: trigger = 0x%x\n", trigger);
@@ -2096,24 +2062,29 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 	psubstream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	csubstream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
 
+	if (psubstream)
+		mutex_lock(&psubstream->runtime->oss.params_lock);
+	if (csubstream)
+		mutex_lock_nested(&csubstream->runtime->oss.params_lock,
+				  SINGLE_DEPTH_NESTING);
+
 	if (psubstream) {
-		err = snd_pcm_oss_make_ready(psubstream);
+		err = snd_pcm_oss_make_ready_locked(psubstream);
 		if (err < 0)
-			return err;
+			goto error;
 	}
 	if (csubstream) {
-		err = snd_pcm_oss_make_ready(csubstream);
+		err = snd_pcm_oss_make_ready_locked(csubstream);
 		if (err < 0)
-			return err;
+			goto error;
 	}
-      	if (psubstream) {
-      		runtime = psubstream->runtime;
+
+	if (psubstream) {
+		runtime = psubstream->runtime;
 		cmd = 0;
-		if (mutex_lock_interruptible(&runtime->oss.params_lock))
-			return -ERESTARTSYS;
 		if (trigger & PCM_ENABLE_OUTPUT) {
 			if (runtime->oss.trigger)
-				goto _skip1;
+				goto skip_p;
 			if (atomic_read(&psubstream->mmap_count))
 				snd_pcm_oss_simulate_fill(psubstream,
 						get_hw_ptr_period(runtime));
@@ -2122,48 +2093,47 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			cmd = SNDRV_PCM_IOCTL_START;
 		} else {
 			if (!runtime->oss.trigger)
-				goto _skip1;
+				goto skip_p;
 			runtime->oss.trigger = 0;
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
 		}
- _skip1:
-		mutex_unlock(&runtime->oss.params_lock);
-		if (cmd) {
-			err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
-			if (err < 0)
-				return err;
-		}
+
+		err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
+		if (err < 0)
+			goto error;
 	}
+
+ skip_p:
 	if (csubstream) {
       		runtime = csubstream->runtime;
 		cmd = 0;
-		if (mutex_lock_interruptible(&runtime->oss.params_lock))
-			return -ERESTARTSYS;
 		if (trigger & PCM_ENABLE_INPUT) {
 			if (runtime->oss.trigger)
-				goto _skip2;
+				goto error;
 			runtime->oss.trigger = 1;
 			runtime->start_threshold = 1;
 			cmd = SNDRV_PCM_IOCTL_START;
 		} else {
 			if (!runtime->oss.trigger)
-				goto _skip2;
+				goto error;
 			runtime->oss.trigger = 0;
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
 		}
- _skip2:
-		mutex_unlock(&runtime->oss.params_lock);
-		if (cmd) {
-			err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);
-			if (err < 0)
-				return err;
-		}
+
+		err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);
 	}
-	return 0;
+
+ error:
+	if (csubstream)
+		mutex_unlock(&csubstream->runtime->oss.params_lock);
+	if (psubstream)
+		mutex_unlock(&psubstream->runtime->oss.params_lock);
+
+	return err;
 }
 
 static int snd_pcm_oss_get_trigger(struct snd_pcm_oss_file *pcm_oss_file)
@@ -2196,10 +2166,11 @@ static int snd_pcm_oss_get_odelay(struct snd_pcm_oss_file *pcm_oss_file)
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream == NULL)
 		return -EINVAL;
-	err = snd_pcm_oss_make_ready(substream);
+	runtime = substream->runtime;
+	guard(mutex)(&runtime->oss.params_lock);
+	err = snd_pcm_oss_make_ready_locked(substream);
 	if (err < 0)
 		return err;
-	runtime = substream->runtime;
 	if (runtime->oss.params || runtime->oss.prepare)
 		return 0;
 	err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DELAY, &delay);
@@ -2224,15 +2195,14 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss_file *pcm_oss_file, int stream
 	substream = pcm_oss_file->streams[stream];
 	if (substream == NULL)
 		return -EINVAL;
-	err = snd_pcm_oss_make_ready(substream);
-	if (err < 0)
-		return err;
 	runtime = substream->runtime;
+	mutex_lock(&runtime->oss.params_lock);
+	err = snd_pcm_oss_make_ready_locked(substream);
+	if (err < 0)
+		goto unlock;
 	if (runtime->oss.params || runtime->oss.prepare) {
 		memset(&info, 0, sizeof(info));
-		if (copy_to_user(_info, &info, sizeof(info)))
-			return -EFAULT;
-		return 0;
+		goto unlock;
 	}
 	if (stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DELAY, &delay);
@@ -2248,7 +2218,7 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss_file *pcm_oss_file, int stream
 		fixup = -runtime->oss.buffer_used;
 	}
 	if (err < 0)
-		return err;
+		goto unlock;
 	info.ptr = snd_pcm_oss_bytes(substream, runtime->status->hw_ptr % runtime->buffer_size);
 	if (atomic_read(&substream->mmap_count)) {
 		snd_pcm_sframes_t n;
@@ -2275,6 +2245,10 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss_file *pcm_oss_file, int stream
 			info.bytes = (runtime->oss.bytes + delay) & INT_MAX;
 		}
 	}
+ unlock:
+	mutex_unlock(&runtime->oss.params_lock);
+	if (err < 0)
+		return err;
 	if (copy_to_user(_info, &info, sizeof(info)))
 		return -EFAULT;
 	return 0;
@@ -2287,7 +2261,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 	snd_pcm_sframes_t avail;
 	int fixup;
 	struct audio_buf_info info;
-	int err;
+	int err = 0;
 
 	if (_info == NULL)
 		return -EFAULT;
@@ -2296,10 +2270,12 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 		return -EINVAL;
 	runtime = substream->runtime;
 
+	mutex_lock(&runtime->oss.params_lock);
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream);
+		err = snd_pcm_oss_change_params_locked(substream,
+						       !!atomic_read(&substream->mmap_count));
 		if (err < 0)
-			return err;
+			goto unlock;
 	}
 
 	info.fragsize = runtime->oss.period_bytes;
@@ -2328,7 +2304,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 			fixup = runtime->oss.buffer_used;
 		}
 		if (err < 0)
-			return err;
+			goto unlock;
 		info.bytes = snd_pcm_oss_bytes(substream, avail) + fixup;
 		info.fragments = info.bytes / runtime->oss.period_bytes;
 	}
@@ -2338,6 +2314,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 		"pcm_oss: space: bytes = %i, fragments = %i, fragstotal = %i, fragsize = %i\n",
 		info.bytes, info.fragments, info.fragstotal, info.fragsize);
 #endif
+ unlock:
+	mutex_unlock(&runtime->oss.params_lock);
+	if (err < 0)
+		return err;
 	if (copy_to_user(_info, &info, sizeof(info)))
 		return -EFAULT;
 	return 0;
-- 
2.53.1

