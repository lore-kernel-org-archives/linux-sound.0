Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563518;
	b=yl9whyxd85066VpRaPAmnjB1tHlPtp9wm79orjuB8KP+9VunIksdDrRXBxhbTx4sJtz5
	 RvPuN2c/U+5RgS/xR+ysXh/PHkBOVhfYwey1FKiz2G5PdouQOzFgXQqf6VY4KMr5zqBcL
	 Tz2MY9LgWlbtaNiOBPvBfXzyaKW/4dmv0rKEiupQq0Ys5+dlTTwFI9wTgmqQXb5W0lN5N
	 tna5uSGNWD1w4TrEvt3ZiJV0kvYVIRQ6KCLy2DkRFAMmiO7ZNHEiAskwGApJtsPfdPO28
	 NHd50lFQXz4psHTssHRi1LSY24kRIfob4i0By/OJyNGAuBO4xViVcreaB47wcqVZE9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563518;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=Ct5U+EJRUfG7I79HlHwoZPvuAZDwgusFs2H9IiCxV3g=;
	b=WwYl6kodQJWawu5SYhl77nipGf0wrJ4M+bWMvJQA+stslM2OOwj+CcUUC/BaT9jmAKXe
	 pB/OwuvjwclLC4GTvh9kICYbayNyZVEiyeKAgLcyjzBkM9fZNLbnMIP66aKBLi8VjSWgk
	 DpzYBODFCakb6J//qPz30XokTPCuLNBKY3GPp8rwy1vfMK9fwtnQQGu/NC3juKgZUVogc
	 Cs8Mv4jizSp2BUlLyqB0WnwVNf0ha4gE1p17whWBTeikqkpx0FkJUUYzBzuFci0sZiWIP
	 8oTVVV7HmMq4zDqX2vLCSZbFoWRgjsRajVDktUID/Ln+kB2iO27XO2cnL2bGxJxOZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qNBGVgl1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G0e+JPcb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qNBGVgl1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G0e+JPcb;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BCA606A326
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BCA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qNBGVgl1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G0e+JPcb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qNBGVgl1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G0e+JPcb
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 75889204B0;
	Sun,  6 Dec 2026 13:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ct5U+EJRUfG7I79HlHwoZPvuAZDwgusFs2H9IiCxV3g=;
	b=qNBGVgl1GS0+6TP4HYIYUnMxhbEaP+iIiqnCBB+MW8Z9JJSBQYVJtOz/OifCwC85g8HJBn
	dxYW9D3m06EPe9fN3fkE2071r5i5SVNa78DnkvvynaxS6P6xM+8ccZIjX216Gbnv945iFE
	vu4hu428ddK1PEx5MXdUrc0uVIwCWiQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ct5U+EJRUfG7I79HlHwoZPvuAZDwgusFs2H9IiCxV3g=;
	b=G0e+JPcbm560scFTFibWzKOihAtm6kmFoQnQWR4U7X8gIdR0BhIoxzq0FRYnN0BM1e0Odm
	95Dk+B2175fG6RCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ct5U+EJRUfG7I79HlHwoZPvuAZDwgusFs2H9IiCxV3g=;
	b=qNBGVgl1GS0+6TP4HYIYUnMxhbEaP+iIiqnCBB+MW8Z9JJSBQYVJtOz/OifCwC85g8HJBn
	dxYW9D3m06EPe9fN3fkE2071r5i5SVNa78DnkvvynaxS6P6xM+8ccZIjX216Gbnv945iFE
	vu4hu428ddK1PEx5MXdUrc0uVIwCWiQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ct5U+EJRUfG7I79HlHwoZPvuAZDwgusFs2H9IiCxV3g=;
	b=G0e+JPcbm560scFTFibWzKOihAtm6kmFoQnQWR4U7X8gIdR0BhIoxzq0FRYnN0BM1e0Odm
	95Dk+B2175fG6RCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 274F3137CF;
	Sun,  6 Dec 2026 13:25:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PGhYEjtiFWuXBQAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 13:25:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 5/5] ALSA: pcm: oss: Temporarily unlock during readv/writev calls
Date: Sun,  6 Dec 2026 14:25:08 +0100
Message-ID: <20261206132511.2045464-6-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

snd_pcm_oss_readv3() and *_writev3() invoke snd_pcm_kernel_readv() and
*_writev() functions, respectively, but they don't do unlock
oss.params_lock unlike snd_pcm_oss_read3() and *_write3().  This might
lead to potential deadlocks.

Do unlock temporarily around the calls of snd_pcm_kernel_readv() and
*_writev().

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 165fde387fdd..55fb12a8e8e6 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1276,6 +1276,7 @@ snd_pcm_sframes_t snd_pcm_oss_read3(struct snd_pcm_substream *substream, char *p
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1292,7 +1293,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_writev(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 
@@ -1306,6 +1309,7 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 	
 snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1326,7 +1330,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void *
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_readv(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 	}
-- 
2.53.0

