Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657161;
	b=lvYac39XM2A+BfBZy6hQKdlAEHMyKA9YQ5lD05HCbKbo9sy2kQQWBH5mZrUZ7b84sOVN
	 F9tHHRSeByldYo5hI1FloEi107WmU7RO/25tZ1eoQBHxJIYUc/QMRZ7ifjJLyC7kxY9dL
	 AFTzOu2rOgXusK067UVpwV1G2dU0UJuKf5hfPO+qiSR/qthrbQ9iTk58f2Mge1YOuLOkS
	 U/FLq6QjBGHkU2SZm/HZ1BT6WjmCyUeYt8ahv9ok5aqd+5iQyo61fR1FwTiuSTf3/0Nqu
	 rpBsq21sNm9zUNYtAeBqn4l/q9s66bEeIn/lWaEUOv6IJ/NaC063rNX8cbH80Jb6c4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657161;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=4cEZBRllge/G2NP7Up7TSJGS4g3vvtj+ygGAFK036rA=;
	b=TEyRlZAiioTrTt2rlsp1OFSBOkgM+Ivi1l1fzR5DxlYn5eNBnieTAqLefVwdQsNGJ2+b
	 1obIR585nxRxE/HcYI8HxTQ5P/Rvokj+sWut+NA7NTRR35QOgxK5uuqWvrWJu6fm7jP7g
	 3ps0pwRI7gQqI9BRh7f3Q8y75fJMfT9fbn7XRsRDptJkHH3Mle9dwmB14SHOyJpug+Wlm
	 4MMtHwElK64tN5g9/zT7hMHzXzZVdAQvGwS8Xsy9FQRw0YJ2g5WTMAV8FGJmclcFOvAbM
	 0qsRUFDhBUG+M3/0OIRD4glf/vqoSk+osjWYDNDtZ40RbR2VC9lrylh7NEJfPJe0IsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WATtTpxd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ji6p+5oT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WATtTpxd;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ji6p+5oT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A22606A690
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A22606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WATtTpxd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ji6p+5oT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WATtTpxd;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ji6p+5oT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2E2C35D2ED;
	Mon,  7 Dec 2026 15:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cEZBRllge/G2NP7Up7TSJGS4g3vvtj+ygGAFK036rA=;
	b=WATtTpxdSNf6V4yVbYAate/55U62MwXjOulADjDAA7jXHBbBaMKRWttfdxVEF+cbn/YeL7
	23dhH3lNVmh8cfinuAzbNEfbKxVjsZUbXz6ueQ5O3I5DfbOJOVYGJ1KK3kEYHrHDL7F97L
	QxdbYLmjwMQ3CrpoxKRSMLUzvMBXmu0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cEZBRllge/G2NP7Up7TSJGS4g3vvtj+ygGAFK036rA=;
	b=ji6p+5oTFQDRh1I34cp7uzMutoH4QGB7l+IuBkpU/5mIIcVf/Q/6KsjpBVYNB032DUOo6t
	nbZX6QkVnIUhYtAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=WATtTpxd;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=ji6p+5oT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cEZBRllge/G2NP7Up7TSJGS4g3vvtj+ygGAFK036rA=;
	b=WATtTpxdSNf6V4yVbYAate/55U62MwXjOulADjDAA7jXHBbBaMKRWttfdxVEF+cbn/YeL7
	23dhH3lNVmh8cfinuAzbNEfbKxVjsZUbXz6ueQ5O3I5DfbOJOVYGJ1KK3kEYHrHDL7F97L
	QxdbYLmjwMQ3CrpoxKRSMLUzvMBXmu0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4cEZBRllge/G2NP7Up7TSJGS4g3vvtj+ygGAFK036rA=;
	b=ji6p+5oTFQDRh1I34cp7uzMutoH4QGB7l+IuBkpU/5mIIcVf/Q/6KsjpBVYNB032DUOo6t
	nbZX6QkVnIUhYtAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7F10213A25;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T11
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:49 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 10/12] ALSA: pcm: oss: Temporarily unlock during readv/writev calls
Date: Mon,  7 Dec 2026 16:25:38 +0100
Message-ID: <20261207152546.2367344-11-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 2E2C35D2ED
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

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
index 71f9473caea7..74babd3bb71e 100644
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

