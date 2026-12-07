Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638780;
	b=4B7aQrpBiDyFNSLkwcdF3sv187TDpkRxE9y6aO3MAoJTE4Fq4OgGsbGS2sahPSCLt2dP
	 R1b2cGAEm8Uu2KRBWzy1dk0PIZEYL8mhkvAUdjp0T4rYtX+Kr0fNT9PXnlnJHQPR3UZ8W
	 2WdF0KVuqSZoHEUYzmWqSVo6d/P/XppecJ5z2Hr2FThenPhD2W1SP/4GPoOkslRRmDQJD
	 8CCOg8QxGhKRk4CmmQmCxx6jj4f+3eLzcEhELr+S4KwjGKIkiaP3ZpruwmvRuQ+18yuXq
	 IHCEUhfUe4wGOKMbvjPhRefdG5pzQ9sIIgv4kJ/xxY8k9mDmfs/J+o2UVQEJvIWtB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638780;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=yr5756S00IsnbqZTd/gxXvRH2r6SCMPfEQiSmFoG3oQ=;
	b=stg9A9d8eWom9I6Hdv6aiqZsjAnlZrXtvoYqLRg5G+sSDymWvDhPfSAfSdJBtdxvdzL9
	 ImZ+8P4EPFrUeAV6nUC4KkQu3W9E2eeo36fXQP8Yj2uaO2VBcGb9Kj6x5n2FRnlKgEdAX
	 D9ALyvvvy0Byp1bpVIPDX5oGQLpNpLlKm5Lmqd/7Cc3eMgaTD+W1zXyPfuvVhV9P7MR2d
	 S4eRzO6FlYuJpbGXP4f/mkqX1hUuSkAhGj8jYhCF6a+BqZSarN60HgufdoCQZ5D1e5YUp
	 dHjY5ngURbgKznZaSZHO4u/IeVEuf/1NxX8wtmMLFpUtrTv2c3vZZUDM+Uzx+AJodqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QwMnVYkv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6EutRvTi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="TH/+Rv8h";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4aT4GnV+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35FB606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 10:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QwMnVYkv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6EutRvTi;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TH/+Rv8h;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4aT4GnV+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AD1E466D56
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796637342; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yr5756S00IsnbqZTd/gxXvRH2r6SCMPfEQiSmFoG3oQ=;
	b=QwMnVYkv/xzPGM0llRokqaf5UlF+O+cCpDgXk53ixs/RB2vux5EUzTsq0TajGWiqq07tsd
	BnDEMYoUi86+9r8rbhNbvbsFT1aSiOM/CtcA8pnNDrgWp4lKVtRZFLz7i4FaV9vZPhAirW
	AXAJQ2Bfb8xTd7I6Njmhz0mOfQNCPcA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796637342;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yr5756S00IsnbqZTd/gxXvRH2r6SCMPfEQiSmFoG3oQ=;
	b=6EutRvTi+eS2ZzcXJ+I6gZvO76CAph5Zoslca6EPjurX3dP2F5eDx7kX7jb2ukwtvvS7va
	+zFqzc+QCxtHh4DA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="TH/+Rv8h";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=4aT4GnV+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796637340; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yr5756S00IsnbqZTd/gxXvRH2r6SCMPfEQiSmFoG3oQ=;
	b=TH/+Rv8h/G6EwzN3Hd8pwp5FdwDrxXeRnXYeP1up58/MXQHbt9m4yoRUOoX2PLSqmxS5HU
	Y8G9OuAF6vGt+WSgT49GwgBK9B224nT4+O06GWGJLcB3ul72O0acxxAlf9hdgnhCuOS2W3
	KXF3M3FC7INqh34s/Tu6mntAIF6TCXw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796637340;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yr5756S00IsnbqZTd/gxXvRH2r6SCMPfEQiSmFoG3oQ=;
	b=4aT4GnV+2l8JyiwAor5dkUDQo3wftv0N0oAYzRY4DJaMuBHCSR5YMrMxqWfP/25hsOgFHk
	luBPr1CNtR4/nSAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7822F134C6
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:55:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id a8tHE5yCFmv1TAAAD6G6ig
	(envelope-from <tiwai@suse.de>)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 09:55:40 +0000
Date: Mon, 07 Dec 2026 10:55:40 +0100
Message-ID: <87jyllqusj.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 4/7] ALSA: pcm: oss: Change runtime->access properly on mmapping
In-Reply-To: <sashiko-outbox-252682@kernel.org>
References: <20261206173412.2111488-1-tiwai@suse.de>
	<20261206173412.2111488-5-tiwai@suse.de>
	<sashiko-outbox-252682@kernel.org>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-sound@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: AD1E466D56

On Sun, 06 Dec 2026 18:55:02 +0100,
sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ALSA: pcm: oss: snd_pcm_oss_mmap() silently alters and clobbers
>   OSS params
> --
> 
> commit 327fb3466750062299bd6becf8b231109a9dc65a
> Author: Takashi Iwai <tiwai@suse.de>
> 
> ALSA: pcm: oss: Change runtime->access properly on mmapping
> 
> This commit stops rewriting runtime->access directly in snd_pcm_oss_mmap()
> and instead forces a parameter reconfiguration via
> snd_pcm_oss_change_params_locked() with a new in_mmap flag.  It also drops
> the runtime->oss.plugin_first check in snd_pcm_oss_mmap().
> 
> > diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> > index aeb2aa040b51f..17b5fcefcc46b 100644
> > --- a/sound/core/oss/pcm_oss.c
> > +++ b/sound/core/oss/pcm_oss.c
> 
> [ ... ]
> 
> > @@ -2944,25 +2945,23 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
> >  		goto unlock;
> >  	}
> >  
> > -	if (runtime->oss.params) {
> > -		err = snd_pcm_oss_change_params_locked(substream);
> > -		if (err < 0)
> > -			goto unlock;
> > -	}
> > -#ifdef CONFIG_SND_PCM_OSS_PLUGINS
> > -	if (runtime->oss.plugin_first != NULL) {
> > -		err = -EIO;
> > +	/* re-setup params: access is changed to MMAP */
> > +	runtime->oss.params = 1;
> > +	err = snd_pcm_oss_change_params_locked(substream, true);
> > +	if (err < 0) {
> > +		runtime->oss.params = 1; /* force to re-setup */
> >  		goto unlock;
> >  	}
> > -#endif
> >  
> >  	/* set VM_READ access as well to fix memset() routines that do
> >  	   reads before writes (to improve performance) */
> >  	vm_flags_set(area, VM_READ);
> >  
> >  	err = snd_pcm_mmap_data(substream, file, area);
> > -	if (err < 0)
> > +	if (err < 0) {
> > +		runtime->oss.params = 1; /* force to re-setup */
> >  		goto unlock;
> > +	}
> 
> [Severity: High]
> Can dropping the runtime->oss.plugin_first check cause snd_pcm_oss_mmap() to
> silently alter the configured OSS format, channels, rate, and buffer geometry
> instead of returning -EIO?
> 
> snd_pcm_oss_get_caps() unconditionally advertises DSP_CAP_MMAP, so OSS
> applications configuring non-native parameters (such as the defaults AFMT_U8,
> mono, 8000 Hz on 48 kHz stereo hardware) rely on mmap() returning -EIO to
> fall back to read()/write().
> 
> With in_mmap=true forcing direct=1, snd_pcm_oss_change_params_locked() does
> not fail on mismatched parameters.  choose_rate(), snd_pcm_hw_param_near(),
> and the format fallback pick the nearest hardware-supported values and
> overwrite runtime->oss.format, channels, rate, and buffer_bytes.
> 
> Because snd_pcm_mmap_data() only checks that the requested mapping fits
> within PAGE_ALIGN(runtime->dma_bytes), mmap() succeeds with mismatched
> parameters whenever the hardware buffer is at least as large.  Later
> SNDCTL_DSP_GETOPTR calls can then return offsets past the mapped VMA length.
> 
> Even when snd_pcm_mmap_data() fails, setting runtime->oss.params = 1 does
> not restore the overwritten runtime->oss.format, channels, and rate, so a
> fallback read()/write() reconfigures the stream with the hardware values.

This should be fine.  When the hw_params succeeded with direct=1, it
means that those parameters are valid, and this should have been used
from the beginning.

OTOH, adding a oss.plugin_first check *before* the call of
snd_pcm_oss_change_params*() would make more sense, so I'll put it
back at that position.

Also, it'd be helpful to advertise the DSP_CAP_MMAP depending on the
hardware capability, which could be achieved by another patch.


Takashi
