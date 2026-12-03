Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294658;
	b=J6lITf3KLOoHbaPKU4kEV5A6sck2n8bIVUkdqrQZWbYsq18bA3iKCwmkQlJX1AqvcyiP
	 v++OT3V0G75jHxwsIbDOFIKsy7BFtFJVibhV8DqHv9YI2ts34ftFZgBpxff57PuE6pNkN
	 tmxg+vLtHwCiCB5Bu6DIbiywLJrkMn6Xz0yWAnUwLhCeS7OaUTCUUStam5zSwTPqrSn83
	 BgD9DUmVw1c091raPy8vmCGNRpqEZWESKy4WwoumL5wTl2S5FHN63oNSQgCy1fj8zki/S
	 HcHS5eHAiAJofr1Rllfn75NY/uAQb55pSRYRoxcei0tDmrMJZckiMTkoXxiwJMs2C/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294658;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=MsUsuWz4EfPueXZKT8bcsWZ/6bsIhRbsAmkNjWAPqVI=;
	b=VH39wfiXdCERHvH630c2N3mEBcU1kjhAtC574NrWaSTHpvOq9s9KbOSAqiSiXWt0AFMw
	 Vo537EZlYsM86aps0U+P18ekxUWhxVuta8Yo5Cksdhi3w7Q3Ccd4jp2UkP6Xby/sjP2jT
	 jJfIOpQ0IozUG+ezxT3n9M4ZYSlVLBD+WH/My3t/omAe76c0DSpESarS+AGAdlPpqKG/K
	 lhiisducCMr/EzWT9RFHcXLiFYGra9nQrqfnSOtrGHjF/ypaqMWcOPs0ynzZ6QTF+n+PV
	 /JkU3muJqcPKN6mL6CHNEM4bGHMaQdp+DsMawNISMY1MUpeUACwjHd2yfGVYDW83EEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tm4oij6z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KiRmj6Ye;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tm4oij6z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KiRmj6Ye;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EC9606A330
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EC9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tm4oij6z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KiRmj6Ye;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tm4oij6z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KiRmj6Ye
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80AA433E74
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796294655; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MsUsuWz4EfPueXZKT8bcsWZ/6bsIhRbsAmkNjWAPqVI=;
	b=tm4oij6zv7sMC/77r80hBd4RzifD9bY7XBH8WtcQe08qbYxzrf4bc8P9+Ngpg9QTBRNKmd
	U+ubh9V8yHiq3qp7AwuyRzB6IsXOXhG/q8o0+AR5mYcEtpW+I5InmTA9dgDJaYv/Dil6Hh
	zSDNVErLrWTAVlDZBMCgYNb+Esc2MV0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796294655;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MsUsuWz4EfPueXZKT8bcsWZ/6bsIhRbsAmkNjWAPqVI=;
	b=KiRmj6YeSCVG94L5Y0bJxFj6xH7PbE4uLEoOZsB0mbtYXaYuH5QxF3OF7Fa+HhW2WCNEly
	/VekZswiZ7JbbVAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=tm4oij6z;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KiRmj6Ye
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796294655; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MsUsuWz4EfPueXZKT8bcsWZ/6bsIhRbsAmkNjWAPqVI=;
	b=tm4oij6zv7sMC/77r80hBd4RzifD9bY7XBH8WtcQe08qbYxzrf4bc8P9+Ngpg9QTBRNKmd
	U+ubh9V8yHiq3qp7AwuyRzB6IsXOXhG/q8o0+AR5mYcEtpW+I5InmTA9dgDJaYv/Dil6Hh
	zSDNVErLrWTAVlDZBMCgYNb+Esc2MV0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796294655;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MsUsuWz4EfPueXZKT8bcsWZ/6bsIhRbsAmkNjWAPqVI=;
	b=KiRmj6YeSCVG94L5Y0bJxFj6xH7PbE4uLEoOZsB0mbtYXaYuH5QxF3OF7Fa+HhW2WCNEly
	/VekZswiZ7JbbVAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4BED0134F6
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:44:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /4NcCf9HEWvSMAAAD6G6ig
	(envelope-from <tiwai@suse.de>)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:44:15 +0000
Date: Thu, 03 Dec 2026 11:44:14 +0100
Message-ID: <87mrqmve2p.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 1/4] ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
In-Reply-To: <sashiko-outbox-247430@kernel.org>
References: <20261203084041.914026-1-tiwai@suse.de>
	<20261203084041.914026-2-tiwai@suse.de>
	<sashiko-outbox-247430@kernel.org>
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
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
X-Rspamd-Queue-Id: 80AA433E74

On Thu, 03 Dec 2026 10:09:55 +0100,
sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ALSA: pcm: keeping SETUP state on mmapped hw_params() error
>   breaks prepare()
> --
> 
> commit 2f6fa4226b678a6d8b5f71debbc0c801c44f35a7
> Author: Takashi Iwai <tiwai@suse.de>
> 
> ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
> 
> This commit skips transitioning the stream to SNDRV_PCM_STATE_OPEN, calling
> hw_free, and freeing pages on snd_pcm_hw_params() errors when
> substream->mmap_count is non-zero.
> 
> Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
> 
> > diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> > index 897975e43a9bd..6d17be7f9beb8 100644
> > --- a/sound/core/pcm_native.c
> > +++ b/sound/core/pcm_native.c
> > @@ -893,7 +893,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
> >  
> >  	err = 0;
> >   _error:
> > -	if (err) {
> > +	if (err && !atomic_read(&substream->mmap_count)) {
> >  		/* hardware might be unusable from this time,
> >  		 * so we force application to retry to set
> >  		 * the correct hardware parameter settings
> 
> [Severity: High]
> Can skipping the transition to SNDRV_PCM_STATE_OPEN here allow
> ops->prepare() to run on hardware state torn down by a failed
> ops->hw_params()?
> 
> On a mapped OSS stream, snd_pcm_oss_make_ready() checks runtime->oss.params
> and runtime->oss.prepare without holding runtime->oss.params_lock, then
> acquires the lock and calls snd_pcm_oss_prepare() without rechecking
> runtime->oss.params:
> 
> CPU0                              CPU1
> snd_pcm_oss_post()
>   snd_pcm_oss_make_ready()
>     check oss.params (0)
>     check oss.prepare (1)
>                                   snd_pcm_oss_set_rate()
>                                     snd_pcm_oss_change_params_locked()
>                                       snd_pcm_hw_params()
>                                         ops->hw_params() fails
>                                         (state stays SETUP)
>     lock(&oss.params_lock)
>     snd_pcm_oss_prepare()
>       ops->prepare()              <-- runs on torn-down hardware
> 
> Previously, snd_pcm_hw_params() moved the stream to SNDRV_PCM_STATE_OPEN on
> error, so snd_pcm_pre_prepare() rejected the call with -EBADFD.  With the
> stream left in SNDRV_PCM_STATE_SETUP, snd_pcm_pre_prepare() succeeds and
> invokes ops->prepare() after the driver already released its resources.
> 
> For example, when snd_emu10k1_playback_hw_params() fails in
> snd_emu10k1_pcm_channel_alloc() after freeing voices, the subsequent
> snd_emu10k1_playback_prepare() dereferences NULL epcm->voices[0] in
> snd_emu10k1_pcm_init_voice().
> 
> Should snd_pcm_oss_make_ready() check runtime->oss.params under
> runtime->oss.params_lock and the PCM core still prevent ops->prepare() after
> a failed ops->hw_params() when mmap_count is non-zero?

OK, this race can happen, and adding a check of runtime->oss.params
would be the simplest workaround.

And it'll fix the issue reported for the second patch, too.
  https://lore.kernel.org/sashiko-outbox-247452@kernel.org


Takashi
