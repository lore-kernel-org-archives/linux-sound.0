Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=yzjQ+xU/va5WMrRzjR3uyOk6n1M9zV2NU/1E2PHMrNdwFXmPWu5ndz/Mg8nhQxi1d1/H
	 GPwqZ6PQaLO5Z1xWm8iahp8JMmS9Rg3IWaweNT8rUtMMHZR8wUDQTV/5edcSYXEn9nqTU
	 Hmx4xEoOo/1zjP0T3JLJcXFCrwAdKVuTjB5qFMTJ+0BUTywEK+tFp38t5bc0VJgfi1R6g
	 FBe839Fnj1qjznsj6D20a7w/7+Y8mG/x6079GaQnm4FUdlHJfkgotFmO/RRM0jDaiiQQr
	 UxXbOcI9DOgZuDBpp1KZxGwCAtBw8q1khFNeF7xwL/GdNy68SNvFI7ELrObFrMGGhYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=phcouSby4phq5zIesQe0vxTgRFE7QAvxKy7NO/Cmw1M=;
	b=EuoZCyVQqPhDBtXQazX5GDFbdiMBG2R2veIrioQZnmNWWh9wcP5mIVFsv2Anap/SzJnK
	 kEwVZECeQgv5iFhf4bzsN9ySt+koiWLDz+B93M/pzDRmIijnQWrticRzomlMPktVeKvPD
	 d+z/YseezJFq9yGpcLUcc5yhOmuRsbX9P4OOe9tNtIBVurC/7Zx+AkTXqL9exA+nyiCVx
	 VTh6hnj+r1ARgevjsYzgzK5GJH0sXQdESRUWmEzm8x4+100BBa5hLHe3dq75OqHPGpjSk
	 ne7bneM5qtiH/2r1Ukh8SsoZ+jSPo2IINb+WtHA4envgeddC53POLUcSZbGmRwgjiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GP7Gtz2F;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WAmoGvyO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GP7Gtz2F;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WAmoGvyO;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9CD606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9CD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GP7Gtz2F;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WAmoGvyO;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GP7Gtz2F;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WAmoGvyO
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B197E21D8B;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phcouSby4phq5zIesQe0vxTgRFE7QAvxKy7NO/Cmw1M=;
	b=GP7Gtz2FA5ORvcOq4dvPZRfFZus2uh0S4K2LCeR9D0s8zaBIEvO7rLvHLh2hYwn+TOwTHf
	YcioLOSvXYS+OClKuEHfPAy+2Rv/2i8KIqdEBcL2HV6okXOrarhHMbkHlG3hfSLcs+UMM0
	1DcPVlhG8MOZFB7/mDgGpmaJSb5TyZU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phcouSby4phq5zIesQe0vxTgRFE7QAvxKy7NO/Cmw1M=;
	b=WAmoGvyO/fB9ejo8+268+6n3xV7TtvNxSgGRmW3Xw4tI6jt2v2M8wamH8xSTzlEDuZtR08
	iqCN/K672fvoZ2BA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=GP7Gtz2F;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=WAmoGvyO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phcouSby4phq5zIesQe0vxTgRFE7QAvxKy7NO/Cmw1M=;
	b=GP7Gtz2FA5ORvcOq4dvPZRfFZus2uh0S4K2LCeR9D0s8zaBIEvO7rLvHLh2hYwn+TOwTHf
	YcioLOSvXYS+OClKuEHfPAy+2Rv/2i8KIqdEBcL2HV6okXOrarhHMbkHlG3hfSLcs+UMM0
	1DcPVlhG8MOZFB7/mDgGpmaJSb5TyZU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phcouSby4phq5zIesQe0vxTgRFE7QAvxKy7NO/Cmw1M=;
	b=WAmoGvyO/fB9ejo8+268+6n3xV7TtvNxSgGRmW3Xw4tI6jt2v2M8wamH8xSTzlEDuZtR08
	iqCN/K672fvoZ2BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 852BF136A9;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 01/11] ALSA: pcm: oss: Serialize concurrent reads/writes
Date: Tue,  8 Dec 2026 15:21:42 +0100
Message-ID: <20261208142155.2730929-2-tiwai@suse.de>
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
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: B197E21D8B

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
index 35a5fa67d6f9..8ff09dd18960 100644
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
@@ -2783,37 +2778,58 @@ static ssize_t snd_pcm_oss_read(struct file *file, char __user *buf, size_t coun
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
2.53.0

