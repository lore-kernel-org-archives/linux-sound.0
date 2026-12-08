Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717389;
	b=XeBM8YPi3LP12AczRjSO2tAjobCHwHE0E4cTFGhOIvK3j2XHl+igpZrMuJUjK3sOpd2t
	 5CU4jsjyXwUu2zBfvMTCvItyXktrpDWos1IW6CPCVeEQrB4SgQ4kgPHNbrX2SjpuqUCRF
	 kfkn1c/YtzxGeB3uaxY5O7UEwnBlR5Z6B1hWrUD5r3ArLsIy70eYk6l0vqFA35JJZVAqQ
	 9me8yQ+C7ETrZQh64Ez8B+O1zd1FWvcSNPk9xf8Im6EoE1NWI+6z6K4g+fpxAaxKz4JIb
	 Ls6Sb7mKbVold4VkR0Ip/lSdm0gtC3rZubpnHR5slOs7aO4pdn+8TFOfX2qI+cNkA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717389;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=pG6iITrZPNZ+nCAkU9QS+HoDgDXw/UlYQ7fNBxexuR0=;
	b=eSYB+qCmllM7FuXwQEx5G0raEt9yyjgkYMyiCUOLIOS/tSJzcm0AyY8VCzV7t2IcWXjo
	 BxP1VqAbqq3j1Zz8s7IO3ylaT+LR3dPlAk5L1m9KGE4DXMC2gtIzKonOLVjCHZbwlsVrN
	 hd8SgWtCOgLMgtBo4TncTlsCcxXHIuToMrxO2/rgqI1rQQvEbf3kXs1+e0XOFZY5uZOSw
	 OBmAfV9o3N0HHx0EIpdCCHeqTDGp+QpXo0XYosYi7WWai1e4umAtpafAbV8WQVNVCFP7s
	 GYUxFEIEGzOTTG8jfm5fWwqRVlqy7ThONFiMVF18KkHrZrXUTuaviRgfRGYsrpKRYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tRhDZYL+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xPEoUHgI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uHLfMBoU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hmsyv47C;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBFD606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tRhDZYL+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xPEoUHgI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uHLfMBoU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hmsyv47C
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 95C0C33A6B;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG6iITrZPNZ+nCAkU9QS+HoDgDXw/UlYQ7fNBxexuR0=;
	b=tRhDZYL+evh11zwVmaXBWjTVRkDhzQojEd6Kum41JSYBCzkPsU+DeAvwnLYqPO82qDzlf0
	9zJ4TwbBNeGemSd6m6VU+oNIa64jhXHTFmMqEjMpEjqV8YiUyDzbULL6BNkPVC2WFZzw+X
	LYDcOWHZdL6KlFekPxW6DYOsw1+ImNE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG6iITrZPNZ+nCAkU9QS+HoDgDXw/UlYQ7fNBxexuR0=;
	b=xPEoUHgIVPqIXkYDbvg5yGHIhWt7ljUP8DNu5s8BytULdBduHnw9nE35DgiOwIwoNiXlHD
	vZTzXk0K0guNiiCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717386; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG6iITrZPNZ+nCAkU9QS+HoDgDXw/UlYQ7fNBxexuR0=;
	b=uHLfMBoUNsoOLGvZwavKfPaVRuyXaRnYYdwaCAu1tOLKPLl8o8fvbXTsdJZLg3JK5zZpE9
	iNyQGaxkPgJnofFblof7u+JdbRzyDPElWGw6YFwzK2Jw2rTrEjmHmRT2ZALvhLF2aScspg
	vH/g3Q2Kd+sFDCoVLALWcLcKK4IJwes=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717386;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG6iITrZPNZ+nCAkU9QS+HoDgDXw/UlYQ7fNBxexuR0=;
	b=hmsyv47CZhcNNfZVxOu7puCksfP/tHRexI1TR5WtEEn3SuRNfJFHMTDwN8Ua5h8jMbBRsJ
	FAR9k/W/wTiKzIAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 33A53136E7;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 02/10] ALSA: pcm: oss: Disallow multiple mmaps
Date: Tue,  8 Dec 2026 09:09:29 +0100
Message-ID: <20261208080939.2483722-3-tiwai@suse.de>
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80

Currently PCM OSS emulation allows to mmap the same stream multiple
times, but this can lead to inconsistency as the mmapped size is kept
in runtime->oss.mmap_bytes.

Prohibit multiple mmaps for the same direction to avoid the potential
problem.  The mmap for different directions (i.e. once for each
playback and capture) is still permitted.

Since snd_pcm_oss_mmap() was the only user of
snd_pcm_oss_change_params() with the argument trylock=true, and we
moved the mutex lock into snd_pcm_oss_mmap(), the argument trylock
became superfluous.  So the argument was dropped and
mutex_lock_interruptible() is used always in
snd_pcm_oss_change_params(), instead.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 54 ++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 8389ab869f6f..87792d7060ea 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1097,16 +1097,12 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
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
@@ -1126,7 +1122,7 @@ static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_fil
 		if (asubstream == NULL)
 			asubstream = substream;
 		if (substream->runtime->oss.params) {
-			err = snd_pcm_oss_change_params(substream, false);
+			err = snd_pcm_oss_change_params(substream);
 			if (err < 0)
 				return err;
 		}
@@ -1172,7 +1168,7 @@ static int snd_pcm_oss_make_ready(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2281,7 +2277,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 	runtime = substream->runtime;
 
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2948,27 +2944,39 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
 	else
 		return -EIO;
-	
+
+	/* use mutex_trylock() for params_lock for avoiding a deadlock
+	 * between mmap_lock and params_lock taken by
+	 * copy_from/to_user() in snd_pcm_oss_write/read()
+	 */
+	if (!mutex_trylock(&runtime->oss.params_lock))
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
@@ -2979,7 +2987,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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

