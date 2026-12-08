Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717390;
	b=cYiEHoSWl96cv8WcXcVlZuEoLrLv57eqQJN3beLqBqhiWSiX4KMahIBA87IaleZ0KPqz
	 xeWQ+C5HJEYCd7Mt0F/2OhsV+jY3sPaJFcZpzGq9ay4EfjUVNJN8u+rqx9M2UbobuYRHC
	 dDhWJKPJBrSoYfuhA/ENq4lPHIS+rFe7F1WhAM/i7gDCHMXD1pQgyJ601JNF1FOWinXIW
	 x4Z6wqExJ27gbiPAGWXVAOmD6zG5IJWyxXzKjhSCeNeMF8N8Ek5dNW+5aB9kkhGOvJAju
	 vsZshepLWOq9VKibN6FfrOWVUmEUm/JP77CIJW3OyPYnBrtUdsRYpC3uWa8s6i2zEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717390;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=r+Qi6QGY3MZclqC+cFyuQcrH7uRGMoU6su1x/x5A/AU=;
	b=2XYZNvCqQEi7tNhlDozpzQ2wA1XJ2UCdLA1Idd50xc8wPkxrQiVU3Sr6kyAGUEjeB+jo
	 i2sTXTD/3/GZFzLz7IJ9lY0Vo5ntV+ZnEKpZi5+yjvt62z5z+pu0gE5+CcuXG/VMhBola
	 b/2eVqSyc/kM61xikkU3mV9mpkpEthZqITgp4+nP0hkogqJ57Gb13Ex3Cwo6HUX8NVNlQ
	 mK09SyHQzgYoz3hBHD5HFqBN/uf5IKvN7geUCPfGYlX+/Cfij4JJfHsWgU4VM72gH5OXH
	 KAq8ViFkKcB9XmeGC+RzF7VLal1hTtgrilM0TcKSFKRgrQuOohBXlNhi+7rXPZhE7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0YKNO5FD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sVPavKm+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0YKNO5FD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sVPavKm+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FDA606A336
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FDA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0YKNO5FD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sVPavKm+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0YKNO5FD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sVPavKm+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 81019202D6;
	Tue,  8 Dec 2026 08:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r+Qi6QGY3MZclqC+cFyuQcrH7uRGMoU6su1x/x5A/AU=;
	b=0YKNO5FDbMcg/3Q5X3tHxJ9WblHesM17OWZNe+JZfz8UlTrUYVn9zkjT2h4qynXxUUPu2q
	W7U7es1r/EhuYlKkLa4G4ZfIldWlGOb7ci/wmz70Hd+DwJjszLaIinNXqosOBLrViHkIgt
	+H8apnRzlJSnaBVmaJIWFgMN23gJhHg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r+Qi6QGY3MZclqC+cFyuQcrH7uRGMoU6su1x/x5A/AU=;
	b=sVPavKm+dyr+KXFDkUD3dQHbT4CK/ajOhUkkp0cImmCTThb8uNyEge5e5DFix609ZuuWSm
	Q5tc+PHG4aG6qKDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r+Qi6QGY3MZclqC+cFyuQcrH7uRGMoU6su1x/x5A/AU=;
	b=0YKNO5FDbMcg/3Q5X3tHxJ9WblHesM17OWZNe+JZfz8UlTrUYVn9zkjT2h4qynXxUUPu2q
	W7U7es1r/EhuYlKkLa4G4ZfIldWlGOb7ci/wmz70Hd+DwJjszLaIinNXqosOBLrViHkIgt
	+H8apnRzlJSnaBVmaJIWFgMN23gJhHg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r+Qi6QGY3MZclqC+cFyuQcrH7uRGMoU6su1x/x5A/AU=;
	b=sVPavKm+dyr+KXFDkUD3dQHbT4CK/ajOhUkkp0cImmCTThb8uNyEge5e5DFix609ZuuWSm
	Q5tc+PHG4aG6qKDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E60C913A22;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T9
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 08/10] ALSA: pcm: oss: Fix races at preparing substreams
Date: Tue,  8 Dec 2026 09:09:35 +0100
Message-ID: <20261208080939.2483722-9-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208080939.2483722-1-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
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
 sound/core/oss/pcm_oss.c | 156 ++++++++++++++++-----------------------
 1 file changed, 65 insertions(+), 91 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 08d21ddf7fc4..4c0bf20df853 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1097,21 +1097,6 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream,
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
@@ -1123,8 +1108,10 @@ static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_fil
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
@@ -1163,28 +1150,6 @@ static int snd_pcm_oss_prepare(struct snd_pcm_substream *substream)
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
@@ -1582,13 +1547,12 @@ static int snd_pcm_oss_reset(struct snd_pcm_oss_file *pcm_oss_file)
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
@@ -1599,14 +1563,15 @@ static int snd_pcm_oss_post(struct snd_pcm_oss_file *pcm_oss_file)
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
 
@@ -1672,11 +1637,11 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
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
@@ -1719,37 +1684,38 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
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
-		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
 }
@@ -2077,7 +2043,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 {
 	struct snd_pcm_runtime *runtime;
 	struct snd_pcm_substream *psubstream = NULL, *csubstream = NULL;
-	int err, cmd;
+	int err = 0, cmd;
 
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: trigger = 0x%x\n", trigger);
@@ -2086,24 +2052,29 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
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
@@ -2112,48 +2083,47 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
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
@@ -2186,10 +2156,11 @@ static int snd_pcm_oss_get_odelay(struct snd_pcm_oss_file *pcm_oss_file)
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
@@ -2214,10 +2185,11 @@ static int snd_pcm_oss_get_ptr(struct snd_pcm_oss_file *pcm_oss_file, int stream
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
@@ -2286,8 +2258,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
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

