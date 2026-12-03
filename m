Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287246;
	b=A3SHzu/8md64kjhqEjOJV/wtu6lt0yNvafI1Q+Yxk/BX6nEt2mIbN4WBu9PS8dzZqw+T
	 bqAd7FJnwfn4dOWyaQo2CEcgkb1vmGkvpRJqJh8apMIhimEjH09KlkTmIWDKqEKxA7kyE
	 mqDrna6uJW47bqdIO09q24uTC9AzpbX08gfPqFvxL6+75tqq5K+eQR5Hpy/iorDNUOfFd
	 LrGB7p2Q1Ysla1berkgNuW2y5KuZ53ZGcGQcs6JNsNP/L3MMZ0sPqufSDJTjZa1mvYYS1
	 Dw1bZX3XvaGBdChzfW8qREjMzrGuJ0/MQXnXMywwN1TQjQ2IW3yXePqLpSv5m5y1Gjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287246;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=klWmSW6maRibIUBgpeMYKfdOG95z1kY/dULCk3oUt8Q=;
	b=s6E+8TyrJZ9dtj3sRTtHGgg2yO9+eR7Ij639NMqEpy4Nl6Py7zykmjweM3NIt3GN7y+3
	 J/zmcQYeHNM2iK/ZZWmNDyxnPDEqhQ+/ahIC/xbY/PJePbfAo5kIV9athc2Ao0opOeuUn
	 sn4WNZ3+0cAnQLB+y8/i647ED7SLZr5eOHRU25+9F4ohD9Q/SVXfvkv5JjqSeOfgttjOj
	 QU507rcMu9iRTScESsJ6n0CpOlbn/7YGXCL4pPUovKuAJ1oC4lk7izji6PwEm5TVIYfQK
	 ytuu8GLt464hYumL8rlegi93NdLPDxxr1MyjgfmSA/bV/GzUkHARPCG7ZJ9sAHO9gmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TtpLx7lK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tr0lvcKT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TtpLx7lK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tr0lvcKT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F722606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F722606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TtpLx7lK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tr0lvcKT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TtpLx7lK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tr0lvcKT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3B77A5C8B1;
	Thu,  3 Dec 2026 08:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=klWmSW6maRibIUBgpeMYKfdOG95z1kY/dULCk3oUt8Q=;
	b=TtpLx7lKSWNM5wRDBZmpO9mCX5NQ5c9ZIp2vhXT3UyWw6UDZitGuWWpUECJgbiHhaB+n8r
	wYgrBMgvrK7QoJ74qoAluFw86l5PHg4G3rxrl6hp5/VWIyxDlUkZFp4FHCAfrTPidfWTnV
	cY4sCqn/NWcvzd/zsWuM8qkWmIlbuNM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=klWmSW6maRibIUBgpeMYKfdOG95z1kY/dULCk3oUt8Q=;
	b=Tr0lvcKTIeePv2TvECojivSkZlQPy0ZrILKRpxcfFpv/RxqjcCRZtNUyJrRFyZmsTj44Xw
	MBaqAxfkUL7w1uBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=klWmSW6maRibIUBgpeMYKfdOG95z1kY/dULCk3oUt8Q=;
	b=TtpLx7lKSWNM5wRDBZmpO9mCX5NQ5c9ZIp2vhXT3UyWw6UDZitGuWWpUECJgbiHhaB+n8r
	wYgrBMgvrK7QoJ74qoAluFw86l5PHg4G3rxrl6hp5/VWIyxDlUkZFp4FHCAfrTPidfWTnV
	cY4sCqn/NWcvzd/zsWuM8qkWmIlbuNM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=klWmSW6maRibIUBgpeMYKfdOG95z1kY/dULCk3oUt8Q=;
	b=Tr0lvcKTIeePv2TvECojivSkZlQPy0ZrILKRpxcfFpv/RxqjcCRZtNUyJrRFyZmsTj44Xw
	MBaqAxfkUL7w1uBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6A092134F6;
	Thu,  3 Dec 2026 08:40:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2Q7qCwsrEWv0LgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 08:40:43 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v2 0/4] ALSA: pcm: Workarounds for OSS mmap issues
Date: Thu,  3 Dec 2026 09:40:35 +0100
Message-ID: <20261203084041.914026-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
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
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

This is a revised series of fixes for attemping to paper over the
issues with OSS mmap.  I put the link to Ahmed's patch set in Link tag
for pointing to the actual issues, as well as his Reported-by tag.

v2 addressed a couple of issues reported by Sashiko, too.


Takashi


v1->v2: tag updates
	fix stale runtime->buffer_changed at hw_params
	check runtime->dma_area for a shortcut in snd_pcm_lib_malloc_pages()
===

Takashi Iwai (4):
  ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
  ALSA: pcm: Reject hw_params with buffer size changes while mmapped
  ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
  ALSA: pcm: Don't reallocate for the same sized buffers

 sound/core/pcm_memory.c |  8 ++++++++
 sound/core/pcm_native.c | 18 ++++++++++++++----
 2 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 9b7d2f4e334e15ed0b854bff18b7e6bcbe89f847
-- 
2.53.0

