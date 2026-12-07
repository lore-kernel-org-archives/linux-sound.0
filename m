Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657152;
	b=pq0DDPSieYgJ+dAUPehIeo57JyL8fxKYKpaTfnAhzRQeygm+UI64cB0umQYWMYN1s3K/
	 qW7PfDVNB0kYTDnDAgzYb65HUqucnEFYGrAKhqQ1NQpSEJVuCV7+FXpbVjFyn1gq2BWOG
	 vwniBj/6S0CgXyH4OzQKIPKZkSikBAIz+ytHjoBfEmxk59NafaEaRmd7YqRxYSNzxR1H5
	 SmicXXVBHvUVBJ3Jw3wGuEFpnzHd4uiH9iaqInPmsPGVyvyOypaDf20w1vPi0yZEp8/tg
	 feZyxT9GOu328Liy/XGu4zwU+M/4shSjGaRzZ3OtYiishUil2eNSG0yjnRecqunC27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657152;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=EHSxdfAJaR/JWrj/2VDbDs5n7EIVN3rt6XSfNnuU1HM=;
	b=VaJco/manWLk6voq1p4HOa7FOdftfkeGH0rPjY8vSPKsvY6BRPPmj9WVYoYr+u4Wd0F7
	 KlgRkgW7SEF1uoC7Fov7H3woT9Ug28skGTUt8zCPELttlWFjh5Ac181S/7m6Ka2b51DaW
	 3LwP1MW39kZbPBXjqlbKCF2/QyIGLLvxeN9CDdbdBAadL/VYb3nVMrFcBa5koSm4NbPxJ
	 +v/GciFn0dpEhRisMhNgDyq43GouyNXKc+cZ14RLKpw3w57e1heOmx66v4kzqgqpg1N3r
	 d2xkUFLBeP+W4bCVfsssGyQZHTdtdtF0XGS6IZjbZ/p7g8TzSwvo98XlaA/NRdLLh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EDcQNkbn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4+Mrl209;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EDcQNkbn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4+Mrl209;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A42B606A68F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A42B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EDcQNkbn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4+Mrl209;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EDcQNkbn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4+Mrl209
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2A99038398;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHSxdfAJaR/JWrj/2VDbDs5n7EIVN3rt6XSfNnuU1HM=;
	b=EDcQNkbnjbAmYgdLoikxWBsi3rQ4KRrryy5ajMs4VihpmMKjnO93KZ5wJ9VLM2i/yuoyL/
	cvquOutYng3Ef6+mRL97MNkdxooLkRxu3DfcrIi1d9zieE8piJgYVnR0SOjTDiCJ4dMxee
	/TMnOPVnJz0vvqf4RE4YOYdjkI8gHd0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHSxdfAJaR/JWrj/2VDbDs5n7EIVN3rt6XSfNnuU1HM=;
	b=4+Mrl209u6HCJDZRjwvahdWw4MSRkTwsT8WsICeUSW7hOMVtkT9m+UePNSIvrGKxfKiA3p
	QiWbBL+bld5HJEDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHSxdfAJaR/JWrj/2VDbDs5n7EIVN3rt6XSfNnuU1HM=;
	b=EDcQNkbnjbAmYgdLoikxWBsi3rQ4KRrryy5ajMs4VihpmMKjnO93KZ5wJ9VLM2i/yuoyL/
	cvquOutYng3Ef6+mRL97MNkdxooLkRxu3DfcrIi1d9zieE8piJgYVnR0SOjTDiCJ4dMxee
	/TMnOPVnJz0vvqf4RE4YOYdjkI8gHd0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHSxdfAJaR/JWrj/2VDbDs5n7EIVN3rt6XSfNnuU1HM=;
	b=4+Mrl209u6HCJDZRjwvahdWw4MSRkTwsT8WsICeUSW7hOMVtkT9m+UePNSIvrGKxfKiA3p
	QiWbBL+bld5HJEDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A85A1388F;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 03/12] ALSA: pcm: oss: Disallow multiple mmaps
Date: Mon,  7 Dec 2026 16:25:31 +0100
Message-ID: <20261207152546.2367344-4-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Currently PCM OSS emulation allows to mmap the same stream multiple
times, but this can lead to inconsistency as the mmapped size is kept
in runtime->oss.mmap_bytes.

Prohibit multiple mmaps for the same direction to avoid the potential
problem.  The mmap for different directions (i.e. once for each
playback and capture) is still permitted.

snd_pcm_oss_mmap() was the only user of snd_pcm_oss_change_params()
with the argument trylock=true, and we moved the mutex lock into
snd_pcm_oss_mmap(), the argument trylock became superfluous.  So the
argument was dropped and mutex_lock_interruptible() is used always in
snd_pcm_oss_change_params(), instead.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 54 ++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 26999140b1a5..a7f80e9f8f67 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1096,16 +1096,12 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 }
 
 /* this one takes the lock by itself */
-static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream,
-				     bool trylock)
+static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	int err;
 
-	if (trylock) {
-		if (!(mutex_trylock(&runtime->oss.params_lock)))
-			return -EAGAIN;
-	} else if (mutex_lock_interruptible(&runtime->oss.params_lock))
+	if (mutex_lock_interruptible(&runtime->oss.params_lock))
 		return -ERESTARTSYS;
 
 	err = snd_pcm_oss_change_params_locked(substream);
@@ -1125,7 +1121,7 @@ static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_fil
 		if (asubstream == NULL)
 			asubstream = substream;
 		if (substream->runtime->oss.params) {
-			err = snd_pcm_oss_change_params(substream, false);
+			err = snd_pcm_oss_change_params(substream);
 			if (err < 0)
 				return err;
 		}
@@ -1171,7 +1167,7 @@ static int snd_pcm_oss_make_ready(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2331,7 +2327,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 	runtime = substream->runtime;
 
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2983,27 +2979,39 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
 	else
 		return -EIO;
-	
+
+	/* use mutex_trylock() for params_lock for avoiding a deadlock
+	 * between mmap_lock and params_lock taken by
+	 * copy_from/to_user() in snd_pcm_oss_write/read()
+	 */
+	if (!(mutex_trylock(&runtime->oss.params_lock)))
+		return -EAGAIN;
+
+	if (atomic_read(&substream->mmap_count)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	if (runtime->oss.params) {
-		/* use mutex_trylock() for params_lock for avoiding a deadlock
-		 * between mmap_lock and params_lock taken by
-		 * copy_from/to_user() in snd_pcm_oss_write/read()
-		 */
-		err = snd_pcm_oss_change_params(substream, true);
+		err = snd_pcm_oss_change_params_locked(substream);
 		if (err < 0)
-			return err;
+			goto unlock;
 	}
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
-	if (runtime->oss.plugin_first != NULL)
-		return -EIO;
+	if (runtime->oss.plugin_first != NULL) {
+		err = -EIO;
+		goto unlock;
+	}
 #endif
 
-	if (area->vm_pgoff != 0)
-		return -EINVAL;
+	if (area->vm_pgoff != 0) {
+		err = -EINVAL;
+		goto unlock;
+	}
 
 	err = snd_pcm_mmap_data(substream, file, area);
 	if (err < 0)
-		return err;
+		goto unlock;
 	runtime->oss.mmap_bytes = area->vm_end - area->vm_start;
 	runtime->silence_threshold = 0;
 	runtime->silence_size = 0;
@@ -3014,7 +3022,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	/* In mmap mode we never stop */
 	runtime->stop_threshold = runtime->boundary;
 
-	return 0;
+ unlock:
+	mutex_unlock(&runtime->oss.params_lock);
+	return err;
 }
 
 #ifdef CONFIG_SND_VERBOSE_PROCFS
-- 
2.53.0

