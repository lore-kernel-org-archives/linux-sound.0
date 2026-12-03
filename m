Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294852;
	b=O3dBLU1pF8i2ol0ojdS/6atWBAC4Cq9W6pYcW3CJ5tIwE084kOQIa1MDvLPyH2XpEKNj
	 DAKMNE8wShbfryRgpQI6umicXvFREm7Z0LrSitFyyXlaQnfD2/8Cu2Muda247RZYoO+W1
	 uSu4CqVR6nynKzCz/yDmvieF2mvcw16i0N7SvSU39eJ/CDOUp16rT3OOavt1lnlmWWLPs
	 1XZajDEme+lLFnHy6iptO8/yzvkUmgQE77KEyCIT4VDImkQbYorHdZhX3FxlRdCbO/+5E
	 9ZfgInUtrSKJB+fiLEsivt6cXv9GgaN4WVeG07soJMYPiMhPM8V9Bnltt9X12x3Dh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294852;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=k9NbCAGwpIk7zmFJXCWC+GSkGuV5B71fkrzivTVxHAI=;
	b=kdXSlVo6xicaQXcPKT8HRXM9t8Q9K4+U/ubqcPuLYqahR7fxK0JwF2CnuFAlOl/DBc1p
	 gdBNNHXC/8xZ7ztCaa1bPMafA5FxlzCAE+O4Tq+dMv+c2gtYCWJqMvLMeiZ5FBA8hp0Ot
	 /0oHEu8NHOREE8PeOMBEiSfrty4DxKY3xuqbBZSp3yySM9Tbp2YoWx8fLBTUD4agvbRVV
	 2UL3M2s0UkctOR4siBkr8jYW8VmAYvquPV1lkUMMwT7ZQWGqaMai4WgVIxCCRTxQSKQAL
	 3h1FmEf9L/CflO9Vwm1yAv1ctuPJqSev9fpG2adN8cEQMBPspxXC8sNxGFz6+yV9D4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2CVecRYp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XB161mTw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2CVecRYp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XB161mTw;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E09606A338
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E09606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2CVecRYp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XB161mTw;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2CVecRYp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XB161mTw
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A91EE21EBD
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796294849; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=k9NbCAGwpIk7zmFJXCWC+GSkGuV5B71fkrzivTVxHAI=;
	b=2CVecRYpVEvVdCqjiu2eChYK9mAuuCs0dUB8AJgVlEb3uatNW4AaBNeHQ6o4JPzsERBadv
	qW81QwXeICV6v0txjTVpWBswb1ipQFk9PCKm/ch2RVNC2aVZvekIy2DcxkDhtSf/bh6dWl
	rZI6S2etgWNcWaMa8STSdNMMCUCwUZg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796294849;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=k9NbCAGwpIk7zmFJXCWC+GSkGuV5B71fkrzivTVxHAI=;
	b=XB161mTwPuAj5ErcW/OdCyKftToKXHhcUGTMgFTj5bWXRgO6Bgq6Lszi4pbjzr9I+g1ji9
	Pxb6c2An36BjK1Dg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796294849; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=k9NbCAGwpIk7zmFJXCWC+GSkGuV5B71fkrzivTVxHAI=;
	b=2CVecRYpVEvVdCqjiu2eChYK9mAuuCs0dUB8AJgVlEb3uatNW4AaBNeHQ6o4JPzsERBadv
	qW81QwXeICV6v0txjTVpWBswb1ipQFk9PCKm/ch2RVNC2aVZvekIy2DcxkDhtSf/bh6dWl
	rZI6S2etgWNcWaMa8STSdNMMCUCwUZg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796294849;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=k9NbCAGwpIk7zmFJXCWC+GSkGuV5B71fkrzivTVxHAI=;
	b=XB161mTwPuAj5ErcW/OdCyKftToKXHhcUGTMgFTj5bWXRgO6Bgq6Lszi4pbjzr9I+g1ji9
	Pxb6c2An36BjK1Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7B0B5134F6
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:47:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XApjFsFIEWspNAAAD6G6ig
	(envelope-from <tiwai@suse.de>)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:47:29 +0000
Date: Thu, 03 Dec 2026 11:47:29 +0100
Message-ID: <87ld66vdxa.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 4/4] ALSA: pcm: Don't reallocate for the same sized buffers
In-Reply-To: <sashiko-outbox-247428@kernel.org>
References: <20261203084041.914026-1-tiwai@suse.de>
	<20261203084041.914026-5-tiwai@suse.de>
	<sashiko-outbox-247428@kernel.org>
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
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-sound@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Thu, 03 Dec 2026 10:09:29 +0100,
sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] ALSA: pcm: same-size shortcut misses emu10k1 iommu_workaround
>   on OSS mmap
> - [Low] ALSA: pcm: commit message omits mmap_count ordering rationale
>   for shortcut
> --
> 
> commit 8fdd2c067f9f35e5db5a5b50be431e9113e37a29
> Author: Takashi Iwai <tiwai@suse.de>
> 
> > ALSA: pcm: Don't reallocate for the same sized buffers
> >
> > When snd_pcm_lib_malloc_pages() is called with the same buffer size as
> > the current one, we don't have to reallocate.  Go for a short cut.
> >
> > Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
> > Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: Takashi Iwai <tiwai@suse.de>
> 
> [Severity: Low]
> Could the commit message mention the interaction with substream->mmap_count?
> 
> snd_pcm_lib_malloc_pages() already skips reallocation when
> runtime->dma_buffer_p->bytes >= size.  Placing this check first is needed to
> bypass the mmap_count check from commit "ALSA: pcm: Prohibit buffer
> (re-)allocation/free during mmap" and preserve that ordering in backports.
> 
> > diff --git a/sound/core/pcm_memory.c b/sound/core/pcm_memory.c
> > index 7aaa45f3bac14..2c610dc83044d 100644
> > --- a/sound/core/pcm_memory.c
> > +++ b/sound/core/pcm_memory.c
> > @@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_pcm_substream *substream, size_t size)
> >  	runtime = substream->runtime;
> >  	card = substream->pcm->card;
> >  
> > +	if (runtime->dma_area && runtime->dma_bytes == size)
> > +		return 0; /* no need to change */
> > +
> >  	if (atomic_read(&substream->mmap_count))
> >  		return -EBADFD;
> 
> [Severity: High]
> Does the exact runtime->dma_bytes == size check miss
> snd_emu10k1_playback_hw_params() when emu->iommu_workaround is enabled?
> 
> When the device is behind a non-passthrough IOMMU, emu10k1 pads the
> allocation size by EMUPAGESIZE and trims runtime->dma_bytes afterwards:
> 
> sound/pci/emu10k1/emupcm.c:snd_emu10k1_playback_hw_params() {
>     ...
> 	err = snd_emu10k1_pcm_channel_alloc(epcm, type, count, channels);
> 	if (err < 0)
> 		return err;
> 
> 	alloc_size = params_buffer_bytes(hw_params);
> 	if (emu->iommu_workaround)
> 		alloc_size += EMUPAGESIZE;
> 	err = snd_pcm_lib_malloc_pages(substream, alloc_size);
> 	if (err < 0)
> 		return err;
> 	if (emu->iommu_workaround && runtime->dma_bytes >= EMUPAGESIZE)
> 		runtime->dma_bytes -= EMUPAGESIZE;
>     ...
> }
> 
> On a repeat OSS mmapped hw_params call with the same buffer size (for
> example via SNDCTL_DSP_CHANNELS), runtime->dma_bytes is EMUPAGESIZE smaller
> than size.  The shortcut misses and falls through to -EBADFD.
> 
> Because snd_emu10k1_pcm_channel_alloc() already replaced epcm->voices and
> snd_pcm_hw_params() skips hw_free and state rollback while mmapped,
> reducing channels from stereo to mono leaves runtime->channels stale at 2.
> 
> A later snd_emu10k1_playback_prepare() then initializes evoice + 1, causing
> a NULL pointer dereference on (evoice + 1)->epcm or an out-of-bounds access
> past emu->voices[].
> 
> Note that relaxing this check to runtime->dma_buffer_p->bytes >= size
> without also setting runtime->dma_bytes = size would still break emupcm.c,
> which unconditionally subtracts EMUPAGESIZE on any non-negative return.

Indeed the hack in emu10k1 driver makes this check difficult.
And I noticed that this short-cut isn't really needed, as we cover
already by the check in runtime->dma_buffer_p->bytes below that point.
So I'll drop this in v3.


Takashi
