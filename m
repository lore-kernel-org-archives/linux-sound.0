Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723622;
	b=PEJMYCWhf/7mOuYIE09/qrx1tZMye3hNWqOyWi5lcChekNJGP8fxCflMUybGQlZaaE5u
	 TDtMXbiMgtJsASojej6/BQDAACZ72BA1rOooUpDSJlohlgxv6IZv1ErWPyL9LxkK9OM80
	 N+VnPwNDB8E/zy135qYgzBIOpMa6lj4urTqv6KeWTHE1tviFYgzvD13/b6gOUJ/UUb5TQ
	 zE1b9ae0uNyqaz9r9o7tg+kW+Xu3h+ZFo6lICPXFUl81aRsrksQZZcwmVcEwczIEQOfUy
	 3j9dI4aTTubP8ZQgPmDAt7wsn5RE5jMDodbEIqeZ5Ibru+/y3RTuF8tGGrYGsjL8Nlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723622;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=p6iSLU23KqIbmPhnyk7pjCHMK+JT6+3jhkcOy1uszbg=;
	b=h3UpH6CDXbl2sJDn6IsU9T5TYcXrus0Udlrf9QLiLel436KjgXjUrQV3daMQ5TEIkugt
	 Y9eNyEf6ZammviBWz6gayTYvh4KaILsjuNt2outl7pzWthIZTOIafpREAwcFPiSsaqAZ5
	 St9GRjd9rtIw8OtS0EvDOX3SQ2PQENbwnbzU2symhHy8IHVuooRBpliZqKkRZf1GZ+z7c
	 FqVHMPtsbwqOdZQHRnCCnaU8JPhHB+agXzWpOFDdO+mAHqm5u0NSJtDc5ch7pYHw7Ian5
	 G1TcqBMao45DgHnqYnDrzl1DP+tzH6ItK9uEdZr80dWwzpy4Z/a46uDXIFGqdHTKJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="e//fgcmq";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="TRrLC//A";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="e//fgcmq";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="TRrLC//A";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B0606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 09:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e//fgcmq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TRrLC//A;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=e//fgcmq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TRrLC//A
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D03CD205CB
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 09:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796723619; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6iSLU23KqIbmPhnyk7pjCHMK+JT6+3jhkcOy1uszbg=;
	b=e//fgcmqkKjNzvSrVI5aYW1p3E3C55BVXAFI6YfhYDo1vYaG4Gw1tiJfeB4Nu5oRBeCX1l
	Ax5hQr+NKqhRpnZeX6JEcD9QeYg6p0IA962pSPU6IZQhvvBhD9g0itJzZ3ls8l3SeG/FcH
	YRq34IzowSxevsW1kG3S3NpfGSntZ8o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796723619;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6iSLU23KqIbmPhnyk7pjCHMK+JT6+3jhkcOy1uszbg=;
	b=TRrLC//AWPjCygHtK92Abnw2gGtafvL/8/tjwSRTrEiyuO++J/DQceVe1rA/P8B0ygqMS7
	DMlQy6Nfv/bPvECQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="e//fgcmq";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="TRrLC//A"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796723619; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6iSLU23KqIbmPhnyk7pjCHMK+JT6+3jhkcOy1uszbg=;
	b=e//fgcmqkKjNzvSrVI5aYW1p3E3C55BVXAFI6YfhYDo1vYaG4Gw1tiJfeB4Nu5oRBeCX1l
	Ax5hQr+NKqhRpnZeX6JEcD9QeYg6p0IA962pSPU6IZQhvvBhD9g0itJzZ3ls8l3SeG/FcH
	YRq34IzowSxevsW1kG3S3NpfGSntZ8o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796723619;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6iSLU23KqIbmPhnyk7pjCHMK+JT6+3jhkcOy1uszbg=;
	b=TRrLC//AWPjCygHtK92Abnw2gGtafvL/8/tjwSRTrEiyuO++J/DQceVe1rA/P8B0ygqMS7
	DMlQy6Nfv/bPvECQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9D77B134C6
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 09:53:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id XfAQH6PTF2v0fQAAD6G6ig
	(envelope-from <tiwai@suse.de>)
	for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 09:53:39 +0000
Date: Tue, 08 Dec 2026 10:53:39 +0100
Message-ID: <875wx4p07w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH v4 10/10] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
In-Reply-To: <sashiko-outbox-256006@kernel.org>
References: <20261208080939.2483722-1-tiwai@suse.de>
	<20261208080939.2483722-11-tiwai@suse.de>
	<sashiko-outbox-256006@kernel.org>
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
	RCVD_TLS_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-sound@vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: D03CD205CB

On Tue, 08 Dec 2026 09:45:48 +0100,
sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ALSA: pcm: oss: snd_pcm_oss_sync() skips drain for mmapped
>   playback streams
> - [High] ALSA: pcm: oss: missing buffer access gate in
>   snd_pcm_oss_sync()
> - [Medium] ALSA: pcm: oss: data race on substream->f_flags between sync
>   and read/write
> --
> 
> commit b573bd7fe9dd5f8ca12c939fc8d802f4cf49a927
> Author: Takashi Iwai <tiwai@suse.de>
> 
> ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
> 
> This commit unlocks runtime->oss.params_lock before calling
> snd_pcm_lib_write() and snd_pcm_lib_writev() in snd_pcm_oss_sync(), wraps
> the substream->f_flags updates around SNDRV_PCM_IOCTL_DRAIN with
> params_lock, and moves the unlock label to the end of the playback block.
> 
> Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
> 
> > diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> > index c4ff80a1a4444..794bae7cf2488 100644
> > --- a/sound/core/oss/pcm_oss.c
> > +++ b/sound/core/oss/pcm_oss.c
> 
> [ ... ]
> 
> > @@ -1682,30 +1682,33 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
> >  		 * Fill the remain portion of ALSA period with zeros.
> >  		 */
> >  		size = runtime->control->appl_ptr % runtime->period_size;
> > -		if (size > 0) {
> > +		if (size > 0)
> >  			size = runtime->period_size - size;
> > +		mutex_unlock(&runtime->oss.params_lock);
> > +
> > +		if (size > 0) {
> >  			if (runtime->access == SNDRV_PCM_ACCESS_RW_INTERLEAVED)
> >  				snd_pcm_lib_write(substream, NULL, size);
> >  			else if (runtime->access == SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
> >  				snd_pcm_lib_writev(substream, NULL, size);
> >  		}
> 
> [Severity: High]
> Can unlocking runtime->oss.params_lock before snd_pcm_lib_write() and
> snd_pcm_lib_writev() let SNDRV_PCM_IOCTL_PREPARE race with the silence
> transfer?
> 
> Unlike snd_pcm_kernel_write() and snd_pcm_kernel_writev(),
> snd_pcm_lib_write() and snd_pcm_lib_writev() call __snd_pcm_lib_xfer()
> directly without reserving runtime->buffer_accessing.  Concurrent OSS
> ioctls such as SNDCTL_DSP_RESET and SNDCTL_DSP_POST only acquire
> params_lock, not buffer_lock:
> 
> CPU0                                CPU1
> snd_pcm_oss_sync()
>   mutex_unlock(&oss.params_lock)
>   snd_pcm_lib_write()
>     __snd_pcm_lib_xfer()
>       /* buffer_accessing == 0 */
>       fill_silence()
>                                     snd_pcm_oss_reset()
>                                       /* takes only params_lock */
>                                       SNDRV_PCM_IOCTL_DROP
>                                       oss.prepare = 1
>                                     snd_pcm_oss_post()
>                                       SNDRV_PCM_IOCTL_PREPARE
>                                         snd_pcm_buffer_access_lock()
>                                           /* succeeds; resets pointers */
>       pcm_lib_apply_appl_ptr()  <-- writes stale appl_ptr
> 
> Because runtime->buffer_accessing is 0 while __snd_pcm_lib_xfer() drops
> the stream lock around fill_silence(), snd_pcm_buffer_access_lock() does
> not return -EBUSY.  substream->ops->prepare() then runs concurrently with
> the silence fill and resets hw_ptr and appl_ptr to 0, after which
> __snd_pcm_lib_xfer() writes back its stale pre-reset appl_ptr.
> 
> Calling snd_pcm_kernel_write() and snd_pcm_kernel_writev() instead would
> acquire runtime->buffer_accessing around these silence writes.

This is false-positive.  There is no difference about the buffer
locking between snd_pcm_lib_write() and snd_pcm_kernel_write().
And, it overlooked that the call in snd_pcm_buffer_access_get() inside
__snd_pcm_lib_xfer() that prevents the concurrent PCM prepare
transition.


Takashi

> 
> > -unlock:
> > -		mutex_unlock(&runtime->oss.params_lock);
> > -		if (err < 0)
> > -			goto error;
> > +
> >  		/*
> >  		 * finish sync: drain the buffer
> >  		 */
> > +		mutex_lock(&runtime->oss.params_lock);
> >  		saved_f_flags = substream->f_flags;
> >  		substream->f_flags &= ~O_NONBLOCK;
> > +		mutex_unlock(&runtime->oss.params_lock);
> >  		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
> > +		mutex_lock(&runtime->oss.params_lock);
> >  		substream->f_flags = saved_f_flags;
> 
> [Severity: Medium]
> Does wrapping substream->f_flags with runtime->oss.params_lock still leave
> a data race with snd_pcm_oss_write() and snd_pcm_oss_read()?

It's still covered by runtime->oss.buffer_lock, hence read and write
can't be run (after the patch#1 corrected).


Takashi
