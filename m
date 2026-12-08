Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717390;
	b=vT4sKf/LxEioY1XAZKO6DzBJB33g92ybfaVcIPKkJ6ashRiDXZgBosUB+zkx4EJTHPa0
	 atzN7Cbi70rjQVBcEBtF86fDYtP7Wfx/UMHlCNLhEW1jSQtDXo8fl6cZWy0hX3+vhJ5XL
	 0Bfr/B5nnQ9uSHtqLV4OphUnED9Du12sNPk5wWDrfzBt96BYMJ7RkFCcu9NlvDCu7SRra
	 H+Zn8GOtAzYM/iwb+Iyxji5NSfXu1xneGtfXQ1KtldKsnUm+H9IKbBkbw77EnFM55wEOa
	 yCHaoytvtaIFjnx9zLg3h8W79TK2QRYURTCFbMbJDv5wViSpzZIWBseKm9/JnwsG46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717390;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=fb5rpTZ9z2ksr9vFewH7P1QKe6QmsiHTYr+MAB+A2Xg=;
	b=OL5x9BQ5FOUKEVSbZZ8BpjAtq1mRK6oOPBkiaI8lbhKycjuTQRzdJjKQ0QeBkJbOf0MW
	 23T3qSUK+a06ohqRLUlXGOg5R8ypT8YyIxKOreRYXWiIlV4g7DrG4qIxzih3fp5ozEpRU
	 eb81w4gyB2M8Lu0w7PuHOh4hdyMhx/FWytlVjDIKK5UPWdQyxzz2WUh0LYY2fiU7X/1R/
	 ntc1LAiqOmsdHOdLO+hCecMLWYtvgfZD7u23TDzLrl5jColavJR3/tDy8PHtFdsfWVJTm
	 Z9Ob5K/J8Oe3jA5E7swVtEPxuSZcHFZVQaJEN273TjeHgtmaGpMAv9UrGVEKOCtwkag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p8DTVGFg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Vz4CZIc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CoW6zO1p;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="ggcZi9/9";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B5B606A338
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B5B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=p8DTVGFg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2Vz4CZIc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CoW6zO1p;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ggcZi9/9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4BC9720069;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fb5rpTZ9z2ksr9vFewH7P1QKe6QmsiHTYr+MAB+A2Xg=;
	b=p8DTVGFgkDJSs+GnGRdPdxtnmzE4UpAVSZ4vf1MBh5X5yzhNp5Fzal5NZzXsElC9vuvqJ0
	h9qJgOB6YN6WhktlvpTC27dT6ynCFEqWZNNzaZuEXNCL2pCzpPKiGB0VtMN7+EUyklEaiP
	J2997UBS/p/9fCc9b1oL0XJSENejjoc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fb5rpTZ9z2ksr9vFewH7P1QKe6QmsiHTYr+MAB+A2Xg=;
	b=2Vz4CZIcnaU+mVtQadmA03ZcjBp/ByW0N6ihgUgrr9SHe5sQbisqY9FEeDbVcqzl4GnR4S
	YMu3q0fZuTWeoYCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=CoW6zO1p;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="ggcZi9/9"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fb5rpTZ9z2ksr9vFewH7P1QKe6QmsiHTYr+MAB+A2Xg=;
	b=CoW6zO1pwFu/Q4m+nmh6Q21DbEX4u/VkqiLSD6Ga73bLPGL9SUWj6hg2PBFS4256iWRo56
	IngJLME03zLnps5hggejjmLbTfxFOX3yrhhSpCxA3yJkqqE0nhHTQ/5rFy/09AdBMapgyh
	/aGoorNAXobvt9VL7fhxGmSIS41Z9ME=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fb5rpTZ9z2ksr9vFewH7P1QKe6QmsiHTYr+MAB+A2Xg=;
	b=ggcZi9/95OhDQb5pwiCzVgCrfOnlSpSAZFwzpA9lN2K50reJBRYC1FKMpIWXOBPxn8hh3j
	3zix19pcZj7lcQAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 14516136A9;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 01/10] ALSA: pcm: oss: Serialize concurrent reads/writes
Date: Tue,  8 Dec 2026 09:09:28 +0100
Message-ID: <20261208080939.2483722-2-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 4BC9720069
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
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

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
with the mutex_trylock() of the buffer_lock.

Fixes: 146f66975baf ("ALSA: pcm: oss: Unlock mutex temporarily for sleeping at read/write")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 include/sound/pcm_oss.h  |  2 +-
 sound/core/oss/pcm_oss.c | 58 ++++++++++++++++++++++++----------------
 2 files changed, 36 insertions(+), 24 deletions(-)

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
index 35a5fa67d6f9..8389ab869f6f 100644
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
@@ -1412,7 +1413,6 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 	if (atomic_read(&substream->mmap_count))
 		return -ENXIO;
 
-	atomic_inc(&runtime->oss.rw_ref);
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1476,7 +1476,6 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 		}
 		tmp = 0;
 	}
-	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
 
@@ -1522,7 +1521,6 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 	if (atomic_read(&substream->mmap_count))
 		return -ENXIO;
 
-	atomic_inc(&runtime->oss.rw_ref);
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1571,7 +1569,6 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 		}
 		tmp = 0;
 	}
-	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
 
@@ -1676,11 +1673,9 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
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
@@ -1723,7 +1718,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		}
 unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-		atomic_dec(&runtime->oss.rw_ref);
+		mutex_unlock(&runtime->oss.buffer_lock);
 		if (err < 0)
 			return err;
 		/*
@@ -2391,6 +2386,7 @@ static void snd_pcm_oss_init_substream(struct snd_pcm_substream *substream,
 	runtime->oss.trigger = 1;
 	runtime->oss.rate = 8000;
 	mutex_init(&runtime->oss.params_lock);
+	mutex_init(&runtime->oss.buffer_lock);
 	switch (SNDRV_MINOR_OSS_DEVICE(minor)) {
 	case SNDRV_MINOR_OSS_PCM_8:
 		runtime->oss.format = AFMT_U8;
@@ -2406,7 +2402,6 @@ static void snd_pcm_oss_init_substream(struct snd_pcm_substream *substream,
 	runtime->oss.maxfrags = 0;
 	runtime->oss.subdivision = 0;
 	substream->pcm_release = snd_pcm_oss_release_substream;
-	atomic_set(&runtime->oss.rw_ref, 0);
 }
 
 static int snd_pcm_oss_release_file(struct snd_pcm_oss_file *pcm_oss_file)
@@ -2783,37 +2778,54 @@ static ssize_t snd_pcm_oss_read(struct file *file, char __user *buf, size_t coun
 {
 	struct snd_pcm_oss_file *pcm_oss_file;
 	struct snd_pcm_substream *substream;
+	struct snd_pcm_runtime *runtime;
+	ssize_t result;
 
 	pcm_oss_file = file->private_data;
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
 	if (substream == NULL)
 		return -ENXIO;
+	runtime = substream->runtime;
 	substream->f_flags = file->f_flags & O_NONBLOCK;
-#ifndef OSS_DEBUG
-	return snd_pcm_oss_read1(substream, buf, count);
-#else
-	{
-		ssize_t res = snd_pcm_oss_read1(substream, buf, count);
-		pcm_dbg(substream->pcm,
-			"pcm_oss: read %li bytes (returned %li bytes)\n",
-			(long)count, (long)res);
-		return res;
+	if (substream->f_flags) {
+		if (!mutex_trylock(&runtime->oss.buffer_lock))
+			return -EAGAIN;
+	} else {
+		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
+			return -ERESTARTSYS;
 	}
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
 	long result;
 
 	pcm_oss_file = file->private_data;
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream == NULL)
 		return -ENXIO;
+	runtime = substream->runtime;
 	substream->f_flags = file->f_flags & O_NONBLOCK;
+	if (substream->f_flags) {
+		if (!mutex_trylock(&runtime->oss.buffer_lock))
+			return -EAGAIN;
+	} else {
+		if (mutex_lock_interruptible(&runtime->oss.buffer_lock))
+			return -ERESTARTSYS;
+	}
 	result = snd_pcm_oss_write1(substream, buf, count);
+	mutex_unlock(&runtime->oss.buffer_lock);
 #ifdef OSS_DEBUG
 	pcm_dbg(substream->pcm, "pcm_oss: write %li bytes (wrote %li bytes)\n",
 	       (long)count, (long)result);
-- 
2.53.0

