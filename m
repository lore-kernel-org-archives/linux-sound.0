Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717392;
	b=grdnJW2mhLKUaaHBiPXx7CRXyyEz7A0EPA/EFbTSuSmAWTWE+l/a4HFL3Z2RG2RQwhDS
	 UY8WAXtCWZ+ndplJBT8DQxPMho+xtv1Y2SlqXtuH/It+/T1ZZMV6kty0J50qUuK4BblSJ
	 yD2d898jHhoxQcNo3orKUNElg6s+Ez53lLIFNqT6Rz1p81ejMZjVwi7otTT7HRyGLGMR7
	 hw26CjkctKvQNjEZyI1ySgECQlf1htRSIIUDJtDPnVLKr+kY3UKeHQFgz8VhnAWn3lUSb
	 yCGvjaBom83bcTv447ZqYzqaPiLyeILhmNIHIOeuhRBFb48KaRWExXaf7WJ95z9g6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717392;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=8Hkn1LxtCwhwMj8FLAxE3ul5SudgtsDV5QMGsaPYFx8=;
	b=UtESKuhdE1ZSoWeh8e0VynWqXsxhF4LOksjmZYswE9CQ2AqFCfyUS29CbizvarIxs/r/
	 ayF2Ta2S+dWbhxfB+Jd0Kqk5wSsbkO3j3RSz287oZFYPGLrr5wUPkBGYGOt+/HjDaRrq7
	 oBBce86WPztWCWZ1Oi0XVk5ApnlATbPEoNGPac0yjAgVSQedqkRb7PliyG5HUa++/YAOe
	 bzIGVotWtxomDpBvfexlRWMYY/iOuZvtkidWagEcvoYnekyd+2cYrP++iZJQNjverFoSO
	 7ImwXXC+dTloLaSoe7K0DzpJSOppA+9CZbBCCN33ZHDp6P5MT+UGPI4+tWoYAla3GIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t4q+1T3G;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WR3dR8XH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t4q+1T3G;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WR3dR8XH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB38606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t4q+1T3G;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WR3dR8XH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t4q+1T3G;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WR3dR8XH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 90E9C202E7;
	Tue,  8 Dec 2026 08:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8Hkn1LxtCwhwMj8FLAxE3ul5SudgtsDV5QMGsaPYFx8=;
	b=t4q+1T3Gz5NGezosgUTJg0//k0Q5FFuuNBpaJ8pkEfIkkYKx2wZSZLRG6DCGmFQv/bvl2N
	BpSnkDuf7cD2CeFLi3lrKUhXZDE0RuN7ii0xXmLmZcMorZ48KE/Qr8tVxVRjCpMEMwra2P
	4ncSM/R8c801YgD90/mo1sdMR58EASk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8Hkn1LxtCwhwMj8FLAxE3ul5SudgtsDV5QMGsaPYFx8=;
	b=WR3dR8XHvVR0KG9zkcZ8Jua4njXybFwPKoEjB0CHjBqKRw4HPjsQCtG/X1NuR1hsT4xNus
	muq0RmpTi/NA7JAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=t4q+1T3G;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=WR3dR8XH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8Hkn1LxtCwhwMj8FLAxE3ul5SudgtsDV5QMGsaPYFx8=;
	b=t4q+1T3Gz5NGezosgUTJg0//k0Q5FFuuNBpaJ8pkEfIkkYKx2wZSZLRG6DCGmFQv/bvl2N
	BpSnkDuf7cD2CeFLi3lrKUhXZDE0RuN7ii0xXmLmZcMorZ48KE/Qr8tVxVRjCpMEMwra2P
	4ncSM/R8c801YgD90/mo1sdMR58EASk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8Hkn1LxtCwhwMj8FLAxE3ul5SudgtsDV5QMGsaPYFx8=;
	b=WR3dR8XHvVR0KG9zkcZ8Jua4njXybFwPKoEjB0CHjBqKRw4HPjsQCtG/X1NuR1hsT4xNus
	muq0RmpTi/NA7JAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2E74513A29;
	Tue,  8 Dec 2026 08:09:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T11
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:47 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 10/10] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
Date: Tue,  8 Dec 2026 09:09:37 +0100
Message-ID: <20261208080939.2483722-11-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 90E9C202E7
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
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
index 7ba4ca124187..5fa0d3e6748b 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1638,7 +1638,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	struct snd_pcm_runtime *runtime;
 	snd_pcm_format_t format;
 	unsigned long width;
-	size_t size;
+	size_t size = 0;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
@@ -1681,30 +1681,33 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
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

