Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657156;
	b=XnWGjAPUOekmZ3FIXi/sZKzmO1oy39LD3wBaWpg4wMYwqhUmg4Xqw3R3X/BWT8wozJYA
	 /Ew4sWT1r6DHSoK+xl0UMzAe+a/PIHYes28fg3MUMU8v8IEBOw+rzSGx7HWfB6/rk4Soz
	 eef/aH4Czj7B2yUwagVxPUEf9Bx0FUTYKsyT30uwLuZAowON764n0F8uicNhb3EGyGiVC
	 U+9jmmADxRtR9or1ATgKNnknsSLznJ72qIzimcbAHvFyXCu9j60MVQ4Yz8i9ya7NmdHOZ
	 +NG3qr6DJmmK9u0G7oLzGojulu+15ekvPWnbBpx04mQ0Nh4iHzisxofwT4dGH16R/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657156;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=WOnIS4pFrwc6Fq9zP0AyLt7WVX9YxJQcEBZQoDo0SPM=;
	b=C1mvMrv9GMNL7Wzi/H7WF4xkUGhUSexq4/wBBXAA8JU/CeEeuQF8sA6tF5h5ZCHlE8BD
	 yCm2xoXeyxZpqte08xb3DdbfHY+Z+Qdb9oqTvqYDDmywAsz3E2RweMlMZ1F4bMV1Ryqt5
	 QAUsXExzh4NcIrF06J69Of5P0rjowyMUPNT3eGABS0rx23IV203WuAlpkIrqVYQlvJe5V
	 GB0bCoILsEPQm6iAfy1vflxAjkYyn1a4RZ0Fh0OKiK6+EVtk+3Swe6nM87vURPoBwEo7l
	 S1sx0z7cmhW7bE02ktpu/pXbNQYtyf9I4fU9k6Ch4G7B5z6UZOH4iqf7d8A8FyZRLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z+FPW6yj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1sKF0D8S;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KT3ofRTA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="6L6so/tz";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489E8606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489E8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z+FPW6yj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1sKF0D8S;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KT3ofRTA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6L6so/tz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BA6921FE6F;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOnIS4pFrwc6Fq9zP0AyLt7WVX9YxJQcEBZQoDo0SPM=;
	b=z+FPW6yjOP+FKE/hLK8VuZ8YHdhQijCylxrPxeBor5eAOsmS+p72UmRdRId4yIhWdUYzsZ
	nIYED78TIvahoej0K08kRhVoD1yKxefMzUS/VhERnbmLd3CmuiMdcqCt+xfoSaWv5s07zB
	57ByLtkVL91fkNvNhdwUG4ZpIIRyqWE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOnIS4pFrwc6Fq9zP0AyLt7WVX9YxJQcEBZQoDo0SPM=;
	b=1sKF0D8Ssb/c0hVOIN/YWOdJEUNo9Dfj7T+5GLjaZnKqXg3AeFliqnX489scV/y1lLJPjA
	B4RaKhpF8iwCdxBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657148; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOnIS4pFrwc6Fq9zP0AyLt7WVX9YxJQcEBZQoDo0SPM=;
	b=KT3ofRTAQyo7+UFYOMfpwnQs9tD9w7zgdcV7egadproaOVViR0QvF9wjXBE6DEjE95U0QX
	ouIIiiQ6NUDZOWA58ryCxXOvBvHOTLK8bhEv+ukncE2M9H7TTEXS9jIhRhyByJw1L7PLcM
	D2JiDAmCKHMYVTHJJYfqwZNnhNpSupw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657148;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOnIS4pFrwc6Fq9zP0AyLt7WVX9YxJQcEBZQoDo0SPM=;
	b=6L6so/tzt/uz2ekBlH/bAv6vd8xJHhgwzB8Q4/ejn2Jbpe0J/fhPKVLAZGk69q0T9fqiBa
	kKfpOoUIQq8jO+Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5ADCA13887;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 02/12] ALSA: pcm: oss: Serialize concurrent reads/writes
Date: Mon,  7 Dec 2026 16:25:30 +0100
Message-ID: <20261207152546.2367344-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207152546.2367344-1-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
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

Since PCM OSS layer handles the internal plugin buffers, hence
basically the concurrent I/Os must be serialized.  Implement a simple
queue for both read and write for serialization.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 include/sound/pcm_oss.h  |  3 +++
 sound/core/oss/pcm_oss.c | 43 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/include/sound/pcm_oss.h b/include/sound/pcm_oss.h
index 43f765300031..db5113a02002 100644
--- a/include/sound/pcm_oss.h
+++ b/include/sound/pcm_oss.h
@@ -43,6 +43,9 @@ struct snd_pcm_oss_runtime {
 	size_t buffer_used;			/* used length from period buffer */
 	struct mutex params_lock;
 	atomic_t rw_ref;		/* concurrent read/write accesses */
+	bool buffer_busy;
+	wait_queue_head_t buffer_wait;
+	spinlock_t buffer_lock;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	struct snd_pcm_plugin *plugin_first;
 	struct snd_pcm_plugin *plugin_last;
diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 21c6a7dbccc6..26999140b1a5 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1403,6 +1403,29 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_substream *substream, const cha
 	return bytes;
 }
 
+/* wait for and take the exclusive access for the read/write */
+static int take_exclusive_buffer_access(struct snd_pcm_oss_runtime *rt,
+					bool nonblock)
+{
+	guard(spinlock_irq)(&rt->buffer_lock);
+	if (rt->buffer_busy && nonblock)
+		return -EAGAIN;
+	if (wait_event_interruptible_lock_irq(rt->buffer_wait,
+					      !rt->buffer_busy,
+					      rt->buffer_lock))
+		return -ERESTARTSYS;
+
+	rt->buffer_busy = true;
+	return 0;
+}
+
+static void release_exclusive_buffer_access(struct snd_pcm_oss_runtime *rt)
+{
+	guard(spinlock_irq)(&rt->buffer_lock);
+	rt->buffer_busy = false;
+	wake_up(&rt->buffer_wait);
+}
+
 static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const char __user *buf, size_t bytes)
 {
 	size_t xfer = 0;
@@ -1415,6 +1438,11 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 		return -ENXIO;
 	}
 
+	tmp = take_exclusive_buffer_access(&runtime->oss,
+					   !!(substream->f_flags & O_NONBLOCK));
+	if (tmp < 0)
+		goto out;
+
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1478,6 +1506,10 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 		}
 		tmp = 0;
 	}
+
+	release_exclusive_buffer_access(&runtime->oss);
+
+ out:
 	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
@@ -1527,6 +1559,11 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 		return -ENXIO;
 	}
 
+	tmp = take_exclusive_buffer_access(&runtime->oss,
+					   !!(substream->f_flags & O_NONBLOCK));
+	if (tmp < 0)
+		goto out;
+
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1575,6 +1612,10 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 		}
 		tmp = 0;
 	}
+
+	release_exclusive_buffer_access(&runtime->oss);
+
+ out:
 	atomic_dec(&runtime->oss.rw_ref);
 	return xfer > 0 ? (snd_pcm_sframes_t)xfer : tmp;
 }
@@ -2395,6 +2436,8 @@ static void snd_pcm_oss_init_substream(struct snd_pcm_substream *substream,
 	runtime->oss.trigger = 1;
 	runtime->oss.rate = 8000;
 	mutex_init(&runtime->oss.params_lock);
+	init_waitqueue_head(&runtime->oss.buffer_wait);
+	spin_lock_init(&runtime->oss.buffer_lock);
 	switch (SNDRV_MINOR_OSS_DEVICE(minor)) {
 	case SNDRV_MINOR_OSS_PCM_8:
 		runtime->oss.format = AFMT_U8;
-- 
2.53.0

