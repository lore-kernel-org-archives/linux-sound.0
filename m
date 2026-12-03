Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287247;
	b=qaS5WWzELmvUYSXH9WBNAnWDOcIOlslV5BF1FA971Tr6JJrEeAvbjB5JvbTm6kyfb7aZ
	 73U68bi0bkU9I1mcoKeiVH8u/pejmxsSuaX1rDHH6WOPDFbygf2sKd1Zgd4MDFHl+7qx5
	 Y/eyh3a1Yb5A1/Oy3g/Kr7Wld9WYZMyI7VvRGcYtpdQclKhNAUfZvmlor3pVXN2R8zw1a
	 dU7gKeVub+uzm2Nyhhs2+yfaCXWwF9vYqz4aLZ0eKhqL16mRcsgiwCAt72cHa6xQDTCJX
	 jtPi3mveDyA8dh4m1C6aJASNK2rG+s/5Ow6Y8sU0j6iTC7CeKX7vjay3tq6SC3cnNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287247;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=PGM7A6Dr6rjF1lajyZ+yxUBHJ7tFXHPwBXtLKaVved8=;
	b=5hnca9nM5CYYgtEXhxiCGQoLjccmGtJtBaCM2LqUh5sCPsKWbJiC0eOUgB2wlDV2cdKt
	 /tX/EtvbVvzS45Y0lOb6BIHcjjXNllY2L/goBLtyTrcYxC8pPgChznmcZcwz5LASHp1a+
	 bzNgxBySyQRONHkvoRvef2gB4ssSfxy6V93xzGeEKSVJ/skhp1jzmiHVAM4c12S/sjfha
	 rPQsB0cD+kKgi7nCcMntPpVlFTOc/odOdRSSUVZU6iYZjW0GhdVrsnD36rC9ufDQCqZnN
	 ippwYnUkUXTcORkoMG3X2OEgC4yI5MtIwStL9c0+IuDhFS44TY8p1JEAu8Tl7Zo3ZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YRst4p5k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvFLF3Ww;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YRst4p5k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvFLF3Ww;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86884606A32F
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86884606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YRst4p5k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvFLF3Ww;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YRst4p5k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pvFLF3Ww
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 888A634DE8;
	Thu,  3 Dec 2026 08:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PGM7A6Dr6rjF1lajyZ+yxUBHJ7tFXHPwBXtLKaVved8=;
	b=YRst4p5kyxNpvh28/2lyI5ECs7O94s2RTIcDOy/Xu+y3YGJtQx+owHdKfaIZQfEG2GLo3j
	SFnhUKC0Mrxvs958pco5y3qjHiQp5JT12c+mdWLV4ZOmZS4h9x2bHKHjgZ0iOLyceRSdpa
	Txjmed4byl3KV08xYT74s5KaJk2VItw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PGM7A6Dr6rjF1lajyZ+yxUBHJ7tFXHPwBXtLKaVved8=;
	b=pvFLF3WwCV7DgVleJDNLEAqEh/wXrfKmaSC7jtnRmA/ekmBrYsQwIUFuwvp3RDpvRcgIz9
	pOO4r4fLcXLphpDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PGM7A6Dr6rjF1lajyZ+yxUBHJ7tFXHPwBXtLKaVved8=;
	b=YRst4p5kyxNpvh28/2lyI5ECs7O94s2RTIcDOy/Xu+y3YGJtQx+owHdKfaIZQfEG2GLo3j
	SFnhUKC0Mrxvs958pco5y3qjHiQp5JT12c+mdWLV4ZOmZS4h9x2bHKHjgZ0iOLyceRSdpa
	Txjmed4byl3KV08xYT74s5KaJk2VItw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PGM7A6Dr6rjF1lajyZ+yxUBHJ7tFXHPwBXtLKaVved8=;
	b=pvFLF3WwCV7DgVleJDNLEAqEh/wXrfKmaSC7jtnRmA/ekmBrYsQwIUFuwvp3RDpvRcgIz9
	pOO4r4fLcXLphpDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 93CDB1352B;
	Thu,  3 Dec 2026 08:40:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2Q7qCwsrEWv0LgAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 08:40:43 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v2 1/4] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
Date: Thu,  3 Dec 2026 09:40:36 +0100
Message-ID: <20261203084041.914026-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203084041.914026-1-tiwai@suse.de>
References: <20261203084041.914026-1-tiwai@suse.de>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

When an error happens at snd_pcm_hw_params() call, it tried to degrade
to SNDRV_PCM_STATE_OPEN, forcibly call hw_free and release memories.
This, however, shouldn't be done when the buffer is mmapped (happening
only in OSS); otherwise it may point to stray pages.

Add a check of the mmap at the error path and skips the state change
and the buffer release when mmap is used.  It'll be released at a
later point (at latest at releasing the file) in anyway.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: <stable@vger.kernel.org>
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

