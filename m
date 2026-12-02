Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226881;
	b=Ar2/KQHj8R+iAf+k/iVUpggnZItx+p3SE3E7IA++1dhw2XUKlvORMLo2Pv4dVATaQylI
	 4rIHnlzZ6TTSpuMQ12l79/sGuRNHNa+EOSbDk3v/oW/0xThPk1n6vQ0SmuCPUtI5EBozM
	 mwKA8iMv0bhMaFvMA2LKDWGy+PuHu+BWDajEaRk6/wk8DqUI53lB71BakOgiJwTANd/kO
	 K0NuJCuTcGc3oFKnMyJOKqxRtsT08jDyWjiQ/pcT7X+kmlA7TIWNiMekAKXcQoCyysx8J
	 nN+IpWs3zE5VYm/e3EMYv8X7bHeluC0MS+Mq88mu/RxXPxkc8EMZAFNpxJd8G6Zhg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=waVW/cUOMZP8jXmfn0rfuziNncN33VNWt+AJJpVvzyk=;
	b=eToKA+7oi9dAccN0zVRlIyt/nUkJjNHHbHd+AyzCxLFuCuEk0u5msCeO78qhxqKS7vFM
	 18f5/hhwVjXeewiLPE5WbcBorU05bFxkted7FFEk+RYlULmjvQ1vi3LDnqs/Vs1Xpu/g8
	 SXFPTZPgpQ8Mbap5C+BTmRO64pni95KkHrnL1wHMU8boJ2z+XNL38rUmZHMtuTTjuPmP8
	 VDihpxuY1BHV3dhMmCRuhinJgNRVch+4UEBMNNFEXoaIPKg/o07jnRfqknW5W53plewZ1
	 zfbxuM3mLN3IeFzOIp+3GnzoQ/zdisDLvD9j/amBfLlpERKeJ6YjEcb6uD03Br8CIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wrxDdzva;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+xBk8Csu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wrxDdzva;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+xBk8Csu;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8C6606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wrxDdzva;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+xBk8Csu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wrxDdzva;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+xBk8Csu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id ABCC52258E;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=waVW/cUOMZP8jXmfn0rfuziNncN33VNWt+AJJpVvzyk=;
	b=wrxDdzva43W6cJimOX+umH0k36KvJyZW4JrjEhaUvoIsNCtpPbM8X9zYLK/jqHAeLz8Cr8
	ASkKb7dbzedY5Uss0YoTKR6Vta4VElI15pSg8scYLTrx5/0MLamiVnRLFn/nMWA2KNTzVJ
	NOvTjZfMTG472+GTJdSmL7On0VKwmC8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=waVW/cUOMZP8jXmfn0rfuziNncN33VNWt+AJJpVvzyk=;
	b=+xBk8CsupR8QUiZQxghVmESTV9Pi3RiKLul3mB8yqR/BojHUGOs/qKOlbE4mJRbZK7Z1X6
	m/TFCpZ62UpYxTAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=wrxDdzva;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+xBk8Csu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=waVW/cUOMZP8jXmfn0rfuziNncN33VNWt+AJJpVvzyk=;
	b=wrxDdzva43W6cJimOX+umH0k36KvJyZW4JrjEhaUvoIsNCtpPbM8X9zYLK/jqHAeLz8Cr8
	ASkKb7dbzedY5Uss0YoTKR6Vta4VElI15pSg8scYLTrx5/0MLamiVnRLFn/nMWA2KNTzVJ
	NOvTjZfMTG472+GTJdSmL7On0VKwmC8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=waVW/cUOMZP8jXmfn0rfuziNncN33VNWt+AJJpVvzyk=;
	b=+xBk8CsupR8QUiZQxghVmESTV9Pi3RiKLul3mB8yqR/BojHUGOs/qKOlbE4mJRbZK7Z1X6
	m/TFCpZ62UpYxTAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 30F0E1352B;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LYgoMT0/EGvqOwAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:54:38 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 1/4] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
Date: Wed,  2 Dec 2026 16:54:26 +0100
Message-ID: <20261202155431.720872-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202155431.720872-1-tiwai@suse.de>
References: <20261202155431.720872-1-tiwai@suse.de>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: ABCC52258E

When an error happens at snd_pcm_hw_params() call, it tried to degrade
to SNDRV_PCM_STATE_OPEN, forcibly call hw_free and release memories.
This, however, shouldn't be done when the buffer is mmapped (happening
only in OSS); otherwise it may point to stray pages.

Add a check of the mmap at the error path and skips the state change
and the buffer release when mmap is used.  It'll be released at a
later point (at latest at releasing the file) in anyway.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 897975e43a9b..6d17be7f9beb 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -893,7 +893,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 
 	err = 0;
  _error:
-	if (err) {
+	if (err && !atomic_read(&substream->mmap_count)) {
 		/* hardware might be unusable from this time,
 		 * so we force application to retry to set
 		 * the correct hardware parameter settings
-- 
2.53.0

