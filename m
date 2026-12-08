Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=deUypmkiBGiBPnuD+s6UIs+e2W1jaeHA/HcVS0VQFH3xQZ/kiN/0itIfv7YPRlt4rVzd
	 SrsQw1nPhyQFpTNOywXh5a1JCEnkx/4+PGYAtFVn23mEBal74bO+LlgsVMM/WzK+fQrJo
	 J44QKNe/T6izqnXDKg3DKr9V8/CjXYUSz0YvnIRL0vjx9it+a6ZvkZQ8qTUNjKVd75EJh
	 JbzdsRbROfJgoPSLkpKyOUyGTeWVlfmQx2Jn4wRiN9ZEiBc5jiHuxA9xSrTNGPUIPMzN3
	 jrc+NAHSAVgjmLzkZnHUlMdlrH8gjnVGCWMMBy+y6x253P8JaUKFh/g/5nB2BfiM+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=I5PxCaEl7cw2bY2JTY4+dZT1jtvP1HcypeZvN8sFNSQ=;
	b=D8dvX7i+Vge8/puzIBXxIBWhvZPhTDKj+FojJCNE94qdbHmiGp1Xt05qGd08WhCwxi3G
	 /10NgsBaqkCTBX9e9dx3pS1wYa5LUhCYXc4GpcDEaGJ4YhSaDhp9b8zvI/2KPKXhK9cPQ
	 ThENzndi8xoP5TgiU0Nv/1E7fBIvsor0X1ZZ1r+Y6RPMLzC1A7J0LwAk+wyrGS3ZFpj/c
	 VFUS0EfuMWp4Xl7Uas96ByAAfKVrZs1YFiQJkv2oQKOhErn9MSwqSOHGdVo8ALFwPiLQv
	 TL1QSg1X7Jgs9Zimv2Ehdklyx6vBd25Nf77xWmdlTmTEQYWF2hFx36PWGhxVmS2X3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6OdoJkB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N6vCAPEj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6OdoJkB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N6vCAPEj;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91C2606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6OdoJkB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N6vCAPEj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=c6OdoJkB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N6vCAPEj
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 566F120057;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I5PxCaEl7cw2bY2JTY4+dZT1jtvP1HcypeZvN8sFNSQ=;
	b=c6OdoJkBcaXUyvxLTV4H9bJ5bPbBj543ScMVfGQWN9KbqcKdQeUQnhSZApnKuiAnZ0ZFAh
	ZkbkvJ5QWXmuTbh6XGxbwgC7Qb70yiiU44gOmtfl15THKcP3DpFxwniErRRrIRVSkcioEt
	yuInTDmP8YIOki3sqjv8QhM2yi7wL10=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I5PxCaEl7cw2bY2JTY4+dZT1jtvP1HcypeZvN8sFNSQ=;
	b=N6vCAPEjVXphy8jL0uijtOpp5pma4ZvGKSVew9xJsfsxpvVrbZ3dxfw2quDzgbEN16IT2I
	RxU+5RygUE2P5SCA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=c6OdoJkB;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=N6vCAPEj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I5PxCaEl7cw2bY2JTY4+dZT1jtvP1HcypeZvN8sFNSQ=;
	b=c6OdoJkBcaXUyvxLTV4H9bJ5bPbBj543ScMVfGQWN9KbqcKdQeUQnhSZApnKuiAnZ0ZFAh
	ZkbkvJ5QWXmuTbh6XGxbwgC7Qb70yiiU44gOmtfl15THKcP3DpFxwniErRRrIRVSkcioEt
	yuInTDmP8YIOki3sqjv8QhM2yi7wL10=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I5PxCaEl7cw2bY2JTY4+dZT1jtvP1HcypeZvN8sFNSQ=;
	b=N6vCAPEjVXphy8jL0uijtOpp5pma4ZvGKSVew9xJsfsxpvVrbZ3dxfw2quDzgbEN16IT2I
	RxU+5RygUE2P5SCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 29DF9136E7;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T12
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:01 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 11/11] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
Date: Tue,  8 Dec 2026 15:21:52 +0100
Message-ID: <20261208142155.2730929-12-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 566F120057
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
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

snd_pcm_oss_sync() performs snd_pcm_lib_write() and
snd_pcm_lib_writev() for writing out the pending data, and this could
lead to a potential deadlock like other writers.

Protect the buffer access while the whole sync operation for playback,
and unlock before the snd_pcm_lib_write*() calls properly.

Move those writes to outside the locking, too.

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 22d292f2c474..7cbc1010918e 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1644,7 +1644,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	struct snd_pcm_runtime *runtime;
 	snd_pcm_format_t format;
 	unsigned long width;
-	size_t size;
+	size_t size = 0;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
@@ -1687,30 +1687,33 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		 * Fill the remain portion of ALSA period with zeros.
 		 */
 		size = runtime->control->appl_ptr % runtime->period_size;
-		if (size > 0) {
+		if (size > 0)
 			size = runtime->period_size - size;
+		mutex_unlock(&runtime->oss.params_lock);
+
+		if (size > 0) {
 			if (runtime->access == SNDRV_PCM_ACCESS_RW_INTERLEAVED)
 				snd_pcm_lib_write(substream, NULL, size);
 			else if (runtime->access == SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
 				snd_pcm_lib_writev(substream, NULL, size);
 		}
-unlock:
-		mutex_unlock(&runtime->oss.params_lock);
-		if (err < 0)
-			goto error;
+
 		/*
 		 * finish sync: drain the buffer
 		 */
+		mutex_lock(&runtime->oss.params_lock);
 		saved_f_flags = substream->f_flags;
 		substream->f_flags &= ~O_NONBLOCK;
+		mutex_unlock(&runtime->oss.params_lock);
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
+		mutex_lock(&runtime->oss.params_lock);
 		substream->f_flags = saved_f_flags;
 		if (err < 0)
-			goto error;
-		mutex_lock(&runtime->oss.params_lock);
+			goto unlock;
 		runtime->oss.prepare = 1;
+
+unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-error:
 		mutex_unlock(&runtime->oss.buffer_lock);
 		if (err < 0)
 			return err;
-- 
2.53.0

