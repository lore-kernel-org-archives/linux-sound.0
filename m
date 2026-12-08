Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=nREh5OjE5aN9XZxH6eFiufCUIFjX4Fmsw8JQK/3CaxarxV4QgxNUHpRajJWZydMaiE/E
	 9sSwOi69+Nvgp0T3LzsnP8rT+xnVk2g51zLMgh8U8VmZxdRbi0ekw8QKUsdZls2eK6LZK
	 SBMGuCKmV7/51/ajEJMhHl6JUMAO5kQoPTtzFTOB9UuQo+Yswzrw91ngWcbIiQf/8BtvS
	 1QGGDZydwwZYT6vCcterasHpIEC/oZBlio8sgjC0TGHFrE0kAYeotwdBOPU18SH96BCLR
	 U3oc1GEvTEO9y01FI7x+V7nk3bNEwddEoIPAG4EkDUHMUmnCq4HX9my+tm3GTSuUePg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=1ry9pLXQIIbI0q8hJdZGB4ko50q5igJOCyoA8z255IM=;
	b=Wtmh8FK9RqJcyym3ITZoMr/IN54OsX2DpXgVLi+AJNlto6AnQNZDwU2NDA0Pi6Pbnz/L
	 g4O7g3ReWPtkYwYTf6akF0S7Xt1FjoUeGBQ/edl7xnNOuw27yIO6rNBqibdh6cU0+x53A
	 6zZYME0EOzDtQgQNxSn+uJqvR6CRNYACL0XtR22gzgl8tJpNJc4DHxOKNxewVLTvzcS9a
	 tYppFBjbZ0+pJtRsPwXv4QE/McDj4/CxPn6stYXAX26M7zauMV6zP18XABBRu8yyZkkLb
	 b6Qm6Fifu/2ypUW7IGzWX2dh1D40SkAneD2re5jvU+u0QgTxHsBp4CAT8XVShvSCkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uGMPTqvI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Hxjkdnl";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=okMVINyQ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V6iI+obI;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7B7606A33F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7B7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uGMPTqvI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Hxjkdnl;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=okMVINyQ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V6iI+obI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8DFF833793;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1ry9pLXQIIbI0q8hJdZGB4ko50q5igJOCyoA8z255IM=;
	b=uGMPTqvIUxdHUz3Y95A4ERs+GzL1BTRll5pG2z/e1Ly6KzMidvzf6PkPW46TNsXieeOZsj
	4j26UUfHwP0rdsbn3Bl9/NA7/nW0BFh6SfNVdrBgeQzIwDVvxj77SbQ2fDXErI9+UyIbNo
	wx0VoeIIwqeG2LXqaicEAIwHazMx6F4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1ry9pLXQIIbI0q8hJdZGB4ko50q5igJOCyoA8z255IM=;
	b=/HxjkdnlJBCsHryPwUAKQLEf1JgWMSOrehIcPjC82hsGgcCDCXKhXpp6FBMcCbM2fdAtzJ
	ih+nzzx08D0R7eCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758585; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1ry9pLXQIIbI0q8hJdZGB4ko50q5igJOCyoA8z255IM=;
	b=okMVINyQUMUgyeRQyM/g/VM+iZMkL+LmMb2ZgEoLQ3pzu6aeXCJbHdfAaYkQ1e61JayT5a
	UuJsTrGDs1awgi/sbxFQTuJKoZbGAOawWdASm3U3iXUP2jPzldDKDf4lPSlwEgbGq7653j
	9H8ZWvbsKQIR8W6ixp0pzHf0/VZmISQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758585;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1ry9pLXQIIbI0q8hJdZGB4ko50q5igJOCyoA8z255IM=;
	b=V6iI+obIvu6J+z3xLqWAD5+PksiIRzzc/dfV7/9+X3l8MhoOSAqMIrQD2/seDyEJBZ65tj
	TMXlKqBrPoMmHFCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2D957136A9;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 01/12] ALSA: pcm: oss: Serialize concurrent reads/writes
Date: Tue,  8 Dec 2026 20:36:10 +0100
Message-ID: <20261208193623.58899-2-tiwai@suse.de>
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
X-Spam-Flag: NO
X-Spam-Level: 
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

PCM OSS layer handles the data conversion and allows partial writes,
which implies basically the concurrent I/Os must be serialized.
Meanwhile, the former fix in commit 146f66975baf ("ALSA: pcm: oss:
Unlock mutex temporarily for sleeping at read/write") opened a door
for concurrent reads/writes, so we basically need to revert this.  But
a simple revert would lead to the same too-long hanging task again.

The problem of the former fix was that we use a single mutex
(runtime->oss.params_lock) for both the buffer access and the
parameter changes.  In this patch, instead of relying on a single
mutex, we introduce another mutex runtime->oss.buffer_lock for
serializing the concurrent reads and writes.  The read/write calls as
well as sync ioctl takes the buffer_lock on the top and keeps it
during the access, while the existing params_lock is short-lived and
applied only temporarily.

The refcount runtime->oss.rw_ref is dropped and its check is replaced
with the down_read_trylock() of the buffer_lock.  With read lock,
multiple calls of lock_params() can still work, only exclusively with
each other while it can get -EBUSY during buffer read/write.

Note that a slight behavior change by this change is that the
concurrent SNDCTL_DSP_SET* ioctls may get -EBUSY instead of waiting.
The concurrent calls have been never guaranteed to work (the order
isn't defined).  So, if this actually influence on any existing use
cases, we can reconsider to replace the buffer_lock mutex with
something else, but this isn't seen as a regression for now.

Fixes: 146f66975baf ("ALSA: pcm: oss: Unlock mutex temporarily for sleeping at read/write")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 include/sound/pcm_oss.h  |  2 +-
 sound/core/oss/pcm_oss.c | 66 +++++++++++++++++++++++++---------------
 2 files changed, 42 insertions(+), 26 deletions(-)

diff --git a/include/sound/pcm_oss.h b/include/sound/pcm_oss.h
index 43f765300031..6d6e12d45469 100644
--- a/include/sound/pcm_oss.h
+++ b/include/sound/pcm_oss.h
@@ -42,7 +42,7 @@ struct snd_pcm_oss_runtime {
 	char *buffer;				/* vmallocated period */
 	size_t buffer_used;			/* used length from period buffer */
 	struct mutex params_lock;
-	atomic_t rw_ref;		/* concurrent read/write accesses */
+	struct mutex buffer_lock;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	struct snd_pcm_plugin *plugin_first;
 	struct snd_pcm_plugin *plugin_last;
diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index fc1f7e1c0a56..f69cdf0bc5df 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -819,11 +819,11 @@ static int choose_rate(struct snd_pcm_substream *substream,
 /* parameter locking: returns immediately if tried during streaming */
 static int lock_params(struct snd_pcm_runtime *runtime)
 {
-	if (mutex_lock_interruptible(&runtime->oss.params_lock))
-		return -ERESTARTSYS;
-	if (atomic_read(&runtime->oss.rw_ref)) {
-		mutex_unlock(&runtime->oss.params_lock);
+	if (!mutex_trylock(&runtime->oss.buffer_lock))
 		return -EBUSY;
+	if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
+		mutex_unlock(&runtime->oss.buffer_lock);
+		return -ERESTARTSYS;
 	}
 	return 0;
 }
@@ -831,6 +831,7 @@ static int lock_params(struct snd_pcm_runtime *runtime)
 static void unlock_params(struct snd_pcm_runtime *runtime)
 {
 	mutex_unlock(&runtime->oss.params_lock);
+	mutex_unlock(&runtime->oss.buffer_lock);
 }
 
 static void snd_pcm_oss_release_buffers(struct snd_pcm_substream *substream)
@@ -1408,7 +1409,6 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 	if (atomic_read(&substream->mmap_count))
 		return -ENXIO;
 
-	atomic_inc(&runtime->oss.rw_ref);
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1472,7 +1472,6 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 		}
 		tmp = 0;
 	}
-	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
 
@@ -1518,7 +1517,6 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 	if (atomic_read(&substream->mmap_count))
 		return -ENXIO;
 
-	atomic_inc(&runtime->oss.rw_ref);
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1567,7 +1565,6 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 		}
 		tmp = 0;
 	}
-	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
 
@@ -1672,11 +1669,9 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		runtime = substream->runtime;
 		if (atomic_read(&substream->mmap_count))
 			goto __direct;
-		atomic_inc(&runtime->oss.rw_ref);
-		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
-			atomic_dec(&runtime->oss.rw_ref);
+		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
 			return -ERESTARTSYS;
-		}
+		mutex_lock(&runtime->oss.params_lock);
 		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
 			goto unlock;
@@ -1719,7 +1714,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		}
 unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-		atomic_dec(&runtime->oss.rw_ref);
+		mutex_unlock(&runtime->oss.buffer_lock);
 		if (err < 0)
 			return err;
 		/*
@@ -2387,6 +2382,7 @@ static void snd_pcm_oss_init_substream(struct snd_pcm_substream *substream,
 	runtime->oss.trigger = 1;
 	runtime->oss.rate = 8000;
 	mutex_init(&runtime->oss.params_lock);
+	mutex_init(&runtime->oss.buffer_lock);
 	switch (SNDRV_MINOR_OSS_DEVICE(minor)) {
 	case SNDRV_MINOR_OSS_PCM_8:
 		runtime->oss.format = AFMT_U8;
@@ -2402,7 +2398,6 @@ static void snd_pcm_oss_init_substream(struct snd_pcm_substream *substream,
 	runtime->oss.maxfrags = 0;
 	runtime->oss.subdivision = 0;
 	substream->pcm_release = snd_pcm_oss_release_substream;
-	atomic_set(&runtime->oss.rw_ref, 0);
 }
 
 static int snd_pcm_oss_release_file(struct snd_pcm_oss_file *pcm_oss_file)
@@ -2772,37 +2767,58 @@ static ssize_t snd_pcm_oss_read(struct file *file, char __user *buf, size_t coun
 {
 	struct snd_pcm_oss_file *pcm_oss_file;
 	struct snd_pcm_substream *substream;
+	struct snd_pcm_runtime *runtime;
+	unsigned int f_flags;
+	ssize_t result;
 
 	pcm_oss_file = file->private_data;
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
 	if (substream == NULL)
 		return -ENXIO;
-	substream->f_flags = file->f_flags & O_NONBLOCK;
-#ifndef OSS_DEBUG
-	return snd_pcm_oss_read1(substream, buf, count);
-#else
-	{
-		ssize_t res = snd_pcm_oss_read1(substream, buf, count);
-		pcm_dbg(substream->pcm,
-			"pcm_oss: read %li bytes (returned %li bytes)\n",
-			(long)count, (long)res);
-		return res;
+	runtime = substream->runtime;
+	f_flags = file->f_flags & O_NONBLOCK;
+	if (f_flags) {
+		if (!mutex_trylock(&runtime->oss.buffer_lock))
+			return -EAGAIN;
+	} else {
+		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
+			return -ERESTARTSYS;
 	}
+	substream->f_flags = f_flags;
+	result = snd_pcm_oss_read1(substream, buf, count);
+	mutex_unlock(&runtime->oss.buffer_lock);
+#ifdef OSS_DEBUG
+	pcm_dbg(substream->pcm,
+		"pcm_oss: read %li bytes (returned %li bytes)\n",
+		(long)count, (long)result);
 #endif
+	return result;
 }
 
 static ssize_t snd_pcm_oss_write(struct file *file, const char __user *buf, size_t count, loff_t *offset)
 {
 	struct snd_pcm_oss_file *pcm_oss_file;
 	struct snd_pcm_substream *substream;
+	struct snd_pcm_runtime *runtime;
+	unsigned int f_flags;
 	long result;
 
 	pcm_oss_file = file->private_data;
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream == NULL)
 		return -ENXIO;
-	substream->f_flags = file->f_flags & O_NONBLOCK;
+	runtime = substream->runtime;
+	f_flags = file->f_flags & O_NONBLOCK;
+	if (f_flags) {
+		if (!mutex_trylock(&runtime->oss.buffer_lock))
+			return -EAGAIN;
+	} else {
+		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
+			return -ERESTARTSYS;
+	}
+	substream->f_flags = f_flags;
 	result = snd_pcm_oss_write1(substream, buf, count);
+	mutex_unlock(&runtime->oss.buffer_lock);
 #ifdef OSS_DEBUG
 	pcm_dbg(substream->pcm, "pcm_oss: write %li bytes (wrote %li bytes)\n",
 	       (long)count, (long)result);
-- 
2.53.1

