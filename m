Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=wOSGvXwFEAV9tUO2MCgp36/DoUiu+L4V3E5whAHlpzVavVak0qxfoFtYdyUINHE0lqhu
	 BDyCtqCCIVmivwGnhAKIqRJfGr9AMwTVdBIT8fP1gDbEvB3ZmYekO+a3cAD4JkATHnR8V
	 6ueHO9SSzlVv+sVdHGCQM4m1vVjFdKlQ40zqt4qJ1A59SCrNcu6FfD88rt1SSi4YcjoDV
	 xuZBFel0M7NB61TZelfE9P1Wd+mIs/6jKquQQA6xAtomDTPTFfpXFCHsJHnHm2TpstZo7
	 zxk5UlNMCbMecUtk8YniW8uO26QHSjgIqBrGXZ9rIThhcguSFZs62TYSQzbuTIotslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=4cHBef7CMtPO57hhQDSnuS6Aq22PmLDID+i8fFtHmEo=;
	b=GEwao70C25xtTt7iIGk+GOn8vgRv/dGdUX6pAEKhT+TiIUuv5Tz8NYXuixHMnULylBVn
	 xMib8Ik0vABrdm0R1rMhTxzd+uOa6Oz6lv+Isz6OD3aiKQjyEy5E9SYL/iS5FJLZIv5MB
	 Lwm2h+3Uab7cwyxPVDTQkWG+1dXCIqKQhfNnxxgbd8rlOSoMdyxDLNAsubrwLbD5Aud8T
	 MHkVB0wfImdjJrGc8JfN37+LgfteUeIG2xCzj4+2F5S20ifbyLlrTai73fGKbRxVVAJ6D
	 9lAeDU0GCq/qakgEXR9XLbTwCw3Zuy7NWeCddeXnPB8kfLROVxm2EJ5U1G6kj3A1AJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4eKfyyB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jMgfAtSW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4eKfyyB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jMgfAtSW;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E7606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4eKfyyB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jMgfAtSW;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=J4eKfyyB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jMgfAtSW
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D706E386BB;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cHBef7CMtPO57hhQDSnuS6Aq22PmLDID+i8fFtHmEo=;
	b=J4eKfyyBvD3mAnODewliJVCPXbe7z8a1kB+TXGHzF9WgCaow1p7UXRMeC8QEMNtPrmrh4B
	Vt/d03pbvGCeal/pChZxIalaD7j2UWA/eFG2CdYeur6OiCMILTQhmsmbiuyD6/e1P6H+WC
	Y46eLizrPpEr9hobBiSeTx2o+QVXSk4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cHBef7CMtPO57hhQDSnuS6Aq22PmLDID+i8fFtHmEo=;
	b=jMgfAtSWdtia0dLtD2+Bc6ZYr/HGgGcMR/XShywfpkwm843KEMb4l9ysVTdAuVcDgm8/m/
	5y8SElio8UNqBsCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cHBef7CMtPO57hhQDSnuS6Aq22PmLDID+i8fFtHmEo=;
	b=J4eKfyyBvD3mAnODewliJVCPXbe7z8a1kB+TXGHzF9WgCaow1p7UXRMeC8QEMNtPrmrh4B
	Vt/d03pbvGCeal/pChZxIalaD7j2UWA/eFG2CdYeur6OiCMILTQhmsmbiuyD6/e1P6H+WC
	Y46eLizrPpEr9hobBiSeTx2o+QVXSk4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cHBef7CMtPO57hhQDSnuS6Aq22PmLDID+i8fFtHmEo=;
	b=jMgfAtSWdtia0dLtD2+Bc6ZYr/HGgGcMR/XShywfpkwm843KEMb4l9ysVTdAuVcDgm8/m/
	5y8SElio8UNqBsCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A55EA13532;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 5/7] ALSA: pcm: oss: Fix races at preparing substreams
Date: Sun,  6 Dec 2026 18:34:07 +0100
Message-ID: <20261206173412.2111488-6-tiwai@suse.de>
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

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 136 ++++++++++++++-------------------------
 1 file changed, 47 insertions(+), 89 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index ed1a62d025f7..bc801993eb82 100644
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
@@ -1162,28 +1149,6 @@ static int snd_pcm_oss_prepare(struct snd_pcm_substream *substream)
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
@@ -1585,13 +1550,12 @@ static int snd_pcm_oss_reset(struct snd_pcm_oss_file *pcm_oss_file)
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
-		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
 }
@@ -1602,14 +1566,15 @@ static int snd_pcm_oss_post(struct snd_pcm_oss_file *pcm_oss_file)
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
 
@@ -1673,13 +1638,10 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
 		runtime = substream->runtime;
-		if (atomic_read(&substream->mmap_count))
-			goto __direct;
 		atomic_inc(&runtime->oss.rw_ref);
-		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
-			atomic_dec(&runtime->oss.rw_ref);
-			return -ERESTARTSYS;
-		}
+		mutex_lock(&runtime->oss.params_lock);
+		if (atomic_read(&substream->mmap_count))
+			goto unlock;
 		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
 			goto unlock;
@@ -1722,37 +1684,37 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		}
 unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-		atomic_dec(&runtime->oss.rw_ref);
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
 		mutex_unlock(&runtime->oss.params_lock);
+error:
+		atomic_dec(&runtime->oss.rw_ref);
+		return err;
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
-		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
 }
@@ -2084,21 +2046,13 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 	psubstream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	csubstream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
 
-	if (psubstream) {
-		err = snd_pcm_oss_make_ready(psubstream);
-		if (err < 0)
-			return err;
-	}
-	if (csubstream) {
-		err = snd_pcm_oss_make_ready(csubstream);
-		if (err < 0)
-			return err;
-	}
       	if (psubstream) {
       		runtime = psubstream->runtime;
 		cmd = 0;
-		if (mutex_lock_interruptible(&runtime->oss.params_lock))
-			return -ERESTARTSYS;
+		mutex_lock(&runtime->oss.params_lock);
+		err = snd_pcm_oss_make_ready_locked(psubstream);
+		if (err < 0)
+			goto _skip1;
 		if (trigger & PCM_ENABLE_OUTPUT) {
 			if (runtime->oss.trigger)
 				goto _skip1;
@@ -2116,19 +2070,20 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
 		}
+
+		err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
  _skip1:
 		mutex_unlock(&runtime->oss.params_lock);
-		if (cmd) {
-			err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
-			if (err < 0)
-				return err;
-		}
+		if (err < 0)
+			return err;
 	}
 	if (csubstream) {
       		runtime = csubstream->runtime;
 		cmd = 0;
-		if (mutex_lock_interruptible(&runtime->oss.params_lock))
-			return -ERESTARTSYS;
+		mutex_lock(&runtime->oss.params_lock);
+		err = snd_pcm_oss_make_ready_locked(csubstream);
+		if (err < 0)
+			goto _skip2;
 		if (trigger & PCM_ENABLE_INPUT) {
 			if (runtime->oss.trigger)
 				goto _skip2;
@@ -2143,13 +2098,12 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
 		}
+
+		err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);
  _skip2:
 		mutex_unlock(&runtime->oss.params_lock);
-		if (cmd) {
-			err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);
-			if (err < 0)
-				return err;
-		}
+		if (err < 0)
+			return err;
 	}
 	return 0;
 }
@@ -2184,10 +2138,11 @@ static int snd_pcm_oss_get_odelay(struct snd_pcm_oss_file *pcm_oss_file)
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
@@ -2212,10 +2167,11 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss_file *pcm_oss_file, int stream
 	substream = pcm_oss_file->streams[stream];
 	if (substream == NULL)
 		return -EINVAL;
-	err = snd_pcm_oss_make_ready(substream);
+	runtime = substream->runtime;
+	guard(mutex)(&runtime->oss.params_lock);
+	err = snd_pcm_oss_make_ready_locked(substream);
 	if (err < 0)
 		return err;
-	runtime = substream->runtime;
 	if (runtime->oss.params || runtime->oss.prepare) {
 		memset(&info, 0, sizeof(info));
 		if (copy_to_user(_info, &info, sizeof(info)))
@@ -2284,8 +2240,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 		return -EINVAL;
 	runtime = substream->runtime;
 
+	guard(mutex)(&runtime->oss.params_lock);
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream);
+		err = snd_pcm_oss_change_params_locked(substream,
+						       !!atomic_read(&substream->mmap_count));
 		if (err < 0)
 			return err;
 	}
-- 
2.53.0

