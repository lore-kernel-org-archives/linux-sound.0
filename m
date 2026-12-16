Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409000;
	b=d5Jy6E5A0zPIfPecSaf/tuG7RTld55peo2ZRss75lGPe527QqCisdTaoxQ+vtQdpiLTV
	 0T785JtL419gjwJpFzoZpdk2Ue9SIvw62AJGGMUCYLMXMEnrrmVQLCUfLeZpo66Mu5oBL
	 j3B6B8oFLibc+Tdxgb5QpoXcSBw8JT5T1PY0nE3dqPVFuGmFQ85sHc8x9z8irjXROwvCM
	 zgc647JWYT5tIe8jMdEC5zrmqoQla827VpmBtqvNuU5WeDOVh/vEKo/4g9ShCSXubT6Qe
	 B+fyvcdHiivmoNlpLFEtO3oZPSHjQ91aQa/1Cz2IfrAo3hgqZVoZKvBcU4GgtQ/csbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409000;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=wKdCUvFWIJ0bDgg/9YjTEoVisC7LL6rzXrNM3rRJtoo=;
	b=rNrVs+xXjeE1zT+sTlupCGrwN1lR7p5kQcitkM4fblRycrY6mFZv0V5h2JgZjwHx0ozV
	 p1uxnpdfXe340gMUajw3Wh7mHmTf7PZpEi10FuuUYUzxGtwBX9BTr7uohMqyAIxFHHlBV
	 klOcfYKCaPj/I+MJuYWVMGDUp+MsyQZFPRQvuZ0CJUJZ1dnR1/Ls+K2zDW5QNDAbKT8qR
	 8wdTMIYaVJOhSCR5tkYGEIhOyBgb0t5vLCA9sK1sOwRDa3LLPuEw8HGsEtxr4n/EFENaD
	 nY1uilUX/Wokr8EeqMRTP5NoaMl5cN2a7ekQOF7EeOzzspag5QQFaLwLWyqiqCyutjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U9UFNhxX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ek78nDOb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U9UFNhxX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ek78nDOb;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2018606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2018606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U9UFNhxX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ek78nDOb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U9UFNhxX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ek78nDOb
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AB99B1F7E2;
	Wed, 16 Dec 2026 08:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797408997; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wKdCUvFWIJ0bDgg/9YjTEoVisC7LL6rzXrNM3rRJtoo=;
	b=U9UFNhxXKCp8w0CEbHrXDJfOqrFF7ZhlxUBaaUeKZAL5ASq/l82b5cNH00NtqvRxNeckjB
	x+16CfN00kisPrsfWJQjikTwZ3wgCUJb5vEWi7djlayCQDt4J9CBJuzgTsfGwQnOi8grrx
	oaL+y4ChdFMWKWaAYgZRQAuTWQE2uqE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797408997;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wKdCUvFWIJ0bDgg/9YjTEoVisC7LL6rzXrNM3rRJtoo=;
	b=Ek78nDObg/3BszHzm0/CRRp3IN9/Kj0gxiW1veuaaU8nhOZ9Ky6m2p9mUBvLh/lbGo7ges
	ddJoV3KBy0YN7xDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797408997; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wKdCUvFWIJ0bDgg/9YjTEoVisC7LL6rzXrNM3rRJtoo=;
	b=U9UFNhxXKCp8w0CEbHrXDJfOqrFF7ZhlxUBaaUeKZAL5ASq/l82b5cNH00NtqvRxNeckjB
	x+16CfN00kisPrsfWJQjikTwZ3wgCUJb5vEWi7djlayCQDt4J9CBJuzgTsfGwQnOi8grrx
	oaL+y4ChdFMWKWaAYgZRQAuTWQE2uqE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797408997;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wKdCUvFWIJ0bDgg/9YjTEoVisC7LL6rzXrNM3rRJtoo=;
	b=Ek78nDObg/3BszHzm0/CRRp3IN9/Kj0gxiW1veuaaU8nhOZ9Ky6m2p9mUBvLh/lbGo7ges
	ddJoV3KBy0YN7xDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7015113505;
	Wed, 16 Dec 2026 08:16:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xZOpF+VIImtRIQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 08:16:37 +0000
Date: Wed, 16 Dec 2026 09:16:37 +0100
Message-ID: <871p7h3aje.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Kevin Cuperus <cuperus.kevin@hotmail.com>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: max98390: Record the global disable time after the write
In-Reply-To: <20261216031009.613875-1-linux@slensky.com>
References: <20261216031009.613875-1-linux@slensky.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[hotmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,hotmail.com,kernel.org];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Wed, 16 Dec 2026 04:10:09 +0100,
Stephan Lensky wrote:
> 
> max98390_hda_set_global_enable() records global_disable_time before it
> clears GLOBAL_EN. The I2C write can take a while, and that time is
> subtracted from the 50 ms that max98390_hda_set_speaker_enable() waits
> before it clears AMP_EN, so AMP_EN can clear too early.
> 
> Record the time after the write. Keep recording it when the write fails,
> since the amplifier may have turned off anyway, and waiting the full
> delay is the safe choice.
> 
> Fixes: b5c234bbfa23 ("ALSA: hda: Add MAX98390 side codec driver")
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/sashiko-outbox-259858@kernel.org
> Signed-off-by: Stephan Lensky <linux@slensky.com>

Applied to for-next branch.  Thanks.


Takashi
