Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657161;
	b=MZohv0zTdsRBBd8uHH1t+PbM1NhtoE3NoONPT/TcaPk4v+iKqZ6nyJzdswp6ob8MBaJp
	 V9yk5mwSsObR677u6zmCJG9yFXt/mS1hUC2o0d2GELklmN+x0FXeOuQQrI2EGaI+/pW3G
	 RSoQ942yJVw6vrwJWilZN8Lv8WPgC600b/Hi1OS2IgglFKAmGCLP671JeDQiFz3h+Ddsu
	 +OCRDO4cnUtiwisERQHiCNwIH/wHhGMvdgPTnurM6Frn+bc2xiTEmQYCDAD3qOqqaapAw
	 oU8hsvu3BbqNprCId4bG+lEeYcNGdYBHpGbzLxrY8Gtpt6B95U3e0H8B36V9rVBPHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657161;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=sYHZJgUl67dH6mYZgWS2yGVIl6j59o9QVKnhR/a6qC4=;
	b=sNr8wNtq1hYmiyAS3VIFZQyotHZfOeySJOJIduBOU2rzBk3KNwy+m8ZByTxwfOnPRG7N
	 7SRYWVLTrVqI5FWD0GkIxsvM5hjO2PU6nXst78ctIPQnvNX1uksJZGutJzsdWNgb7iCes
	 9Y54FnC/e31FGyg6k5pUYMOuQFcPznrQ/rxUcKwrL3L26ZmVNcoDZw/pjO/ROtEHfjbND
	 gbKiJpbMHNDHuRaAlg4dFPCeco/9GI9jotNxeXLiw8tq6RdPYzP3ZOdNlHcXrU+P8pm4t
	 6/d2eoI7q0sr7JRNvzYHXVEfEhJ8gpRF6ITkyxoeXn0SPzpQf3bqGY2AcALAl33hFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PJwjtDwA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N++CSKfq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PJwjtDwA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N++CSKfq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3C9606A68C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3C9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PJwjtDwA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N++CSKfq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PJwjtDwA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N++CSKfq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2418238394;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sYHZJgUl67dH6mYZgWS2yGVIl6j59o9QVKnhR/a6qC4=;
	b=PJwjtDwAvk7LFAixRDPCq/ExIPmpp+Jnvtzy/ZNiF2LEmR/hZ4iyXoyoSywm5HPLb6aZi6
	tPIVQwcSsor4DBZ+ts/0foXkYBqSWR1Eyb7/bVquT6DXHVW9IHttRRCv84tIH63bygHYtL
	dSTAdCs/pSc4cHw5RmrDCmVUnO3ubOc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sYHZJgUl67dH6mYZgWS2yGVIl6j59o9QVKnhR/a6qC4=;
	b=N++CSKfqDxxxkQ2wDZZVEswG1Miamg58PjIaRiRuxAive12Ho6PI51p8Bsjne4ceQM0ohi
	nyUv0JO32LvHE6Aw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=PJwjtDwA;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=N++CSKfq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sYHZJgUl67dH6mYZgWS2yGVIl6j59o9QVKnhR/a6qC4=;
	b=PJwjtDwAvk7LFAixRDPCq/ExIPmpp+Jnvtzy/ZNiF2LEmR/hZ4iyXoyoSywm5HPLb6aZi6
	tPIVQwcSsor4DBZ+ts/0foXkYBqSWR1Eyb7/bVquT6DXHVW9IHttRRCv84tIH63bygHYtL
	dSTAdCs/pSc4cHw5RmrDCmVUnO3ubOc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sYHZJgUl67dH6mYZgWS2yGVIl6j59o9QVKnhR/a6qC4=;
	b=N++CSKfqDxxxkQ2wDZZVEswG1Miamg58PjIaRiRuxAive12Ho6PI51p8Bsjne4ceQM0ohi
	nyUv0JO32LvHE6Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9933813996;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 04/12] ALSA: pcm: oss: Prevent mmap while reading/writing
Date: Mon,  7 Dec 2026 16:25:32 +0100
Message-ID: <20261207152546.2367344-5-tiwai@suse.de>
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
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 2418238394

A concurrent call of snd_pcm_oss_mmap() during reading/writing may
lead to a free of the currently-used OSS buffers.

For preventing it, just add another sanity check of
runtime->oss.rw_ref (under runtime->oss.params_lock) in
snd_pcm_oss_mmap().

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index a7f80e9f8f67..f5de0a283cb4 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2987,6 +2987,11 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	if (!(mutex_trylock(&runtime->oss.params_lock)))
 		return -EAGAIN;
 
+	if (atomic_read(&runtime->oss.rw_ref)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	if (atomic_read(&substream->mmap_count)) {
 		err = -EBUSY;
 		goto unlock;
-- 
2.53.0

