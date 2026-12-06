Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=Y5Np/hXyzOI3TzEashL7IE9wvhMD6omHeSK18QBWhJER9Zn7jMWM36z7/uIo+OqHniP0
	 1zI8Wu4me7va+4MS+dJxjB82FhOIuLLUws5fxwOfJZuHLvEslg8kjdLijJW6j5WMqqXy2
	 gGjwkAVGeC5e/I+5gOrS8tXMXn7fQM/SuoIcMgS1r0nG5JDK2VSlmSw972ULfko8vUUW4
	 ol6oxhfoA+hyR/8pc4vUz3D01VUt18Cu/DX/hbCkPAQ+EjKyfQ2zEmxzLUe0Ow99zbO3G
	 i6GKy0j8hGg66AUBIWFALkCbSrYw2PCOz/Q3tWs2nkarweptyBfbjGd2KrWp77YgPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=KfBUjtDJxlVkazz4hJXNVkdwGc8Y6RpI0T0ZZ1JQsPU=;
	b=llQvMRkM9hmAJClxUV27Xpeb5T9fsrizQb6F6VL8Hvz29yQvfyDT1jftYQ7KpkozVsh1
	 5T3LaMH9w1OdqhDGcWEdGWS2gzEmqfRbHct++q+rKVHw+3tf3JUnrGY2DSm+Rbn9kazs2
	 uCPG2hcz9dgTkR50uTK3gFzoexK+/obQZoy4LwHX/4qYXLHbLu9n9FMn9Rf+xMzAHn7pd
	 U4BWB1JwXzSAeBYjnzByeMeB9G+Q16ejB2hWLXXDu2fupi1YcLN6Q9GCyDLd/YPtflmAb
	 ARDxmHwaPBGQUtKZIh0rjgQ5XtZGR9QCiFtEFZigzF+j9ohPo6uLW04FtTsNoFLying==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GK0GYAlh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCPfQ1oe;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GK0GYAlh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCPfQ1oe;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0038606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0038606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GK0GYAlh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCPfQ1oe;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GK0GYAlh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gCPfQ1oe
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1CC5C20C69;
	Sun,  6 Dec 2026 17:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578457; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfBUjtDJxlVkazz4hJXNVkdwGc8Y6RpI0T0ZZ1JQsPU=;
	b=GK0GYAlhIBe54WIYq4WNQ9G/rpoj0YTvg2B1Z8QkydI3nPqwImvQujNOI/qOBbLFu7JGbM
	KbDDuPR+LcqJLBopOBGhRz35+ZFZ4VPFZfOT7pM+q3uY0kPfST/lEfSAt2nc668hr1oHaZ
	lG5v9G3DnHPNMsa8OmKRk4EjbTiwCyg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578457;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfBUjtDJxlVkazz4hJXNVkdwGc8Y6RpI0T0ZZ1JQsPU=;
	b=gCPfQ1oehwHl2YXj0bJcpjvtsqOR6L+9syrsWbCm0HfTIX1HPegUpAmACycSbAdzHUVl1w
	xzLU8J3ugl6LxQCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=GK0GYAlh;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=gCPfQ1oe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578457; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfBUjtDJxlVkazz4hJXNVkdwGc8Y6RpI0T0ZZ1JQsPU=;
	b=GK0GYAlhIBe54WIYq4WNQ9G/rpoj0YTvg2B1Z8QkydI3nPqwImvQujNOI/qOBbLFu7JGbM
	KbDDuPR+LcqJLBopOBGhRz35+ZFZ4VPFZfOT7pM+q3uY0kPfST/lEfSAt2nc668hr1oHaZ
	lG5v9G3DnHPNMsa8OmKRk4EjbTiwCyg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578457;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KfBUjtDJxlVkazz4hJXNVkdwGc8Y6RpI0T0ZZ1JQsPU=;
	b=gCPfQ1oehwHl2YXj0bJcpjvtsqOR6L+9syrsWbCm0HfTIX1HPegUpAmACycSbAdzHUVl1w
	xzLU8J3ugl6LxQCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E28C7137AC;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T8
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 7/7] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
Date: Sun,  6 Dec 2026 18:34:09 +0100
Message-ID: <20261206173412.2111488-8-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173412.2111488-1-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1CC5C20C69

snd_pcm_oss_sync() performs snd_pcm_lib_write() and
snd_pcm_lib_writev() for writing out the pending data, and this could
lead to a potential deadlock like other writers.

Move those writes to outside the locking, too.

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 2b660afe8d16..9592af4552e8 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1639,7 +1639,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	struct snd_pcm_runtime *runtime;
 	snd_pcm_format_t format;
 	unsigned long width;
-	size_t size;
+	size_t size = 0;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
@@ -1681,17 +1681,20 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		 * Fill the remain portion of ALSA period with zeros.
 		 */
 		size = runtime->control->appl_ptr % runtime->period_size;
-		if (size > 0) {
+		if (size > 0)
 			size = runtime->period_size - size;
+unlock:
+		mutex_unlock(&runtime->oss.params_lock);
+		if (err < 0)
+			goto error;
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
-- 
2.53.0

