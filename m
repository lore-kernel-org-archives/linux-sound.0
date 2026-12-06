Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563518;
	b=hgWpY9EZVMjvTZ6QhjxqsIvHGhIUUV2HM478DosaY6PzVv8C62TVVxf2awHNblSTpXDV
	 /p5V2qwyfkOZYpj64O+ezbbY/W9qliavXrv3sUtfOy+yHFQE7E+ukAz0wQi+qvHcyKHcS
	 bhOe2ZUYrPU4/BXQO53GDFkFhsndltXhuAYev/JIL5HmmUr1UVAv2Mqy82miQJp2rD1oI
	 /VE+8QKJ7bLBOyBSBuMcWnwAH+XJgcdcsygX57OcxeOg6N+BRhQ4Y05631IiXvVWUi7U1
	 H0p+kT0F6kkH/lTubmdlbsYFck97Ygh11oiJ04bakR8Y181ergdDG5OYjlQInJ/BP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563518;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=v6GFuMvQSS+ct1g85pYNy9rv3vMU8ylAHAucjDYnKKk=;
	b=erRq7fHS4doW+upF5tH6Y6x4Z59K36rb+AWiTF5NPc+1DoKJdMLs8pkREEAPBN9GFtwx
	 g1BFuMfELJOBwo3XxxZICFO1UGB5jACurP4XUycOtB3fLEnCM4W+w59Sb7fbRGOz+glJm
	 /T0zMrHVDlcLBmJQ5bImBZZRmkrwn3qQPX6PAocSeT9cRgXY+En6mqJpfCxMfefmI8Lw0
	 DfgIdZ+p14ZHaCoNC4hzCzHJ4dg/Y8cmQcM8SDd0MCoIsP4YtOblX/3gP4/+fXICeef+R
	 LJADtQvudIUwvWoMSywCDS9+lLk14BqM7Z4rgjHv1MlME8y8LsoL6sQSdCfAvgE/aCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0efV2haF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/qNb4gUu";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0efV2haF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/qNb4gUu";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C418606A32F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C418606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0efV2haF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/qNb4gUu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0efV2haF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/qNb4gUu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4CCBF34E5A;
	Sun,  6 Dec 2026 13:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v6GFuMvQSS+ct1g85pYNy9rv3vMU8ylAHAucjDYnKKk=;
	b=0efV2haF7RAUcZTDU1Vp6G2rHYg4fvNo3Jo9YkiG2+r12Pn0Qqxl6WU9tn08P0lPJJj9Pf
	gEKhx9UqiLJlL/10NtkOeYuVHBc/o15NurcdnNoJZTXJzxJhaxHKLNfbrjrvuzXIP2yeBB
	MP29Iq8Z56ut5Z8qd0QCzktbVCJd8kw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v6GFuMvQSS+ct1g85pYNy9rv3vMU8ylAHAucjDYnKKk=;
	b=/qNb4gUuI6iMbs0naiCIKlz5yu5ZziK2maGixNpBvRH1q3My+//cGlWdmQpE5oS1DDfwX7
	U8VBb5iftZJSZwCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=0efV2haF;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/qNb4gUu"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v6GFuMvQSS+ct1g85pYNy9rv3vMU8ylAHAucjDYnKKk=;
	b=0efV2haF7RAUcZTDU1Vp6G2rHYg4fvNo3Jo9YkiG2+r12Pn0Qqxl6WU9tn08P0lPJJj9Pf
	gEKhx9UqiLJlL/10NtkOeYuVHBc/o15NurcdnNoJZTXJzxJhaxHKLNfbrjrvuzXIP2yeBB
	MP29Iq8Z56ut5Z8qd0QCzktbVCJd8kw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v6GFuMvQSS+ct1g85pYNy9rv3vMU8ylAHAucjDYnKKk=;
	b=/qNb4gUuI6iMbs0naiCIKlz5yu5ZziK2maGixNpBvRH1q3My+//cGlWdmQpE5oS1DDfwX7
	U8VBb5iftZJSZwCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DF9BE137AC;
	Sun,  6 Dec 2026 13:25:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PGhYEjtiFWuXBQAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 13:25:15 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 3/5] ALSA: pcm: oss: Change runtime->access properly on mmapping
Date: Sun,  6 Dec 2026 14:25:06 +0100
Message-ID: <20261206132511.2045464-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206132511.2045464-1-tiwai@suse.de>
References: <20261206132511.2045464-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 4CCBF34E5A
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

In snd_pcm_oss_mmap(), runtime->access is forcibly rewritten to
SNDRV_PCM_ACCESS_MMAP_INTERLEAVED without locking, but this should
have been done more properly via snd_pcm_oss_change_params*() call,
since the driver could deal with buffers differently (in theory).

Now let's forcibly update parameters for the mmap;
snd_pcm_oss_change_params_lock() receives a new argument is_mmap, and
this flag is used through the function instead of spontaneous
atomic_read(&substream->mmap_count) checks.  The callers of this
function passes the is_mmap flag appropriately from mmap_count checks,
instead.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index f3c5812ef278..5cad835acc80 100644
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
@@ -2945,11 +2946,11 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		goto unlock;
 	}
 
-	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params_locked(substream);
-		if (err < 0)
-			goto unlock;
-	}
+	/* re-setup params: access is changed to MMAP */
+	runtime->oss.params = 1;
+	err = snd_pcm_oss_change_params_locked(substream, true);
+	if (err < 0)
+		goto unlock;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	if (runtime->oss.plugin_first != NULL) {
 		err = -EIO;
@@ -2975,6 +2976,8 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	runtime->stop_threshold = runtime->boundary;
 
  unlock:
+	if (err < 0)
+		runtime->oss.params = 1; /* force to re-setup */
 	mutex_unlock(&runtime->oss.params_lock);
 	return err;
 }
-- 
2.53.0

