Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226881;
	b=Me+UKob3UPOHbsC73s/2ZGwruJ1R2h/hAHNgXFun8e2oZu/l3DcX9ngVejIsue24wuqT
	 wIzewf7rZfNdYFqgS/4Mh1qhOEHppAD1PGEPngBj0hv/JohMqpr46wK9aj92jOqDe6tPB
	 VgIobWDMQVxnpXJw4uPG6DcNxioqqyMWgOrAFr9kscpmu65EEbLkPo0PzE/68FEDld7oB
	 Pp7HbKTicINQekFqRmDyRRk/kWZzLjS7/X9h6qznRuSuiFPPDgJzrf8gB6dGC9J1qhv8t
	 HB1AnLz0Akr6NyciuLQFM8SV+rB2Dv3i+I422NlZdnE0c/LXLAWLXZ69INdNQfCGRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=C54VarhcnwmyRZ+4lh7+LzNleCn4U+X/9LjIa+artDU=;
	b=S6k8tBNwgSZ5C1jD8v5ZMPoOLF+lQ+Bs2tW5YIsdlMzFz+IBNiDQxPfD9kiwlFwrp28d
	 il9P7ivdG8OQs+HSNQ4cHLhLGW01cD+D+2QfxYZFpGYl2kFXi92PTWJt1j0+/7q0WzvpF
	 1KHCRicCZnCtrGxeLQx69Je2Xc2sjTyZHpW86/yFYQpnXJ/ies8DU5HAH+oK/j8ByZsrN
	 XPYZ4pKoIXq7tHCHyyikLuUOgEIh10QnhWqicmpJmL6cIfF9iDY3e4PlHe9nTo2cbdF8G
	 TNTQLzreRYcA1QHfKXDIPnZ2kihYZvIvydHY/1YjxDpkZ0vcy1FuHe8h/PJW/ldJONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1VhYPtYw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GMBMwINc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qFdX1qn1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZExWZVT9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC993606A32D
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC993606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1VhYPtYw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GMBMwINc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qFdX1qn1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZExWZVT9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E499B22597;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C54VarhcnwmyRZ+4lh7+LzNleCn4U+X/9LjIa+artDU=;
	b=1VhYPtYwxSz7P93JmYzus7qRGlea59MTH50xQlcJmocEhneo77IoSTcsCOkqP+mRLPOHXD
	u0gQLq2yatwhgTbE28Mai1kJz7V+AcR9dxsJQMivYfbmBN2rF4NlNxavja/sGkrDxXhmMk
	hcVLAp8n1rMJ9+6uiNLC5OBCb9tq3jA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226879;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C54VarhcnwmyRZ+4lh7+LzNleCn4U+X/9LjIa+artDU=;
	b=GMBMwINcDSnkhNg9BU+9pI/VYLz1rqJirpRwLmojoE/s3MWV76ZljcEWUi+wvKZLcmSw3x
	GRWbkfPA330bEKDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=qFdX1qn1;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=ZExWZVT9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C54VarhcnwmyRZ+4lh7+LzNleCn4U+X/9LjIa+artDU=;
	b=qFdX1qn1ge3ta44XRBqU/MvRgupFCHVyqRO4fj9OXbuDvdbHdfiueD4dWFBuFRD+BiOyiR
	Cegngb/xyo86Qw44VxUQ9D+D7rDtbYYx/m7PAeaVqiabFkgAAn7y6IkzAsknV+sbq8R/vC
	9FYgqOgguaN1ytSN97wCp1KAh+4kVas=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C54VarhcnwmyRZ+4lh7+LzNleCn4U+X/9LjIa+artDU=;
	b=ZExWZVT9Nd7+ngTHL2lta7mQWZZG98I4FP1K9OY9QefCcXEtNvE6YRt5IB/bNJEMNR9g2C
	H4U70urm5ib2cWAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A15E1348F;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LYgoMT0/EGvqOwAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:54:38 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 4/4] ALSA: pcm: Don't reallocate for the same sized buffers
Date: Wed,  2 Dec 2026 16:54:29 +0100
Message-ID: <20261202155431.720872-5-tiwai@suse.de>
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
X-Rspamd-Queue-Id: E499B22597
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01

When snd_pcm_lib_malloc_pages() is called with the same buffer size as
the current one, we don't have to reallocate.  Go for a short cut.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/core/pcm_memory.c b/sound/core/pcm_memory.c
index 7aaa45f3bac1..7418da669409 100644
--- a/sound/core/pcm_memory.c
+++ b/sound/core/pcm_memory.c
@@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_pcm_substream *substream, size_t size)
 	runtime = substream->runtime;
 	card = substream->pcm->card;
 
+	if (runtime->dma_bytes == size)
+		return 0; /* no need to change */
+
 	if (atomic_read(&substream->mmap_count))
 		return -EBADFD;
 
-- 
2.53.0

