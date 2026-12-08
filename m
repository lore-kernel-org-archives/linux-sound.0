Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743133;
	b=Nnr7/h9cluIlNOytAMPdRi0W0TKxpZomHEMXEh58jFAXPNIBSCgjQs6OaYlwaN5uDSsu
	 +GdcKJNMAB44x4/gPNWRFNbKBPAcidGy9F6lFrVMb+U+0iWhuFW+LZcFJOWVeRT5bS8zQ
	 gBbQawH+VAvqQykXkcSekcemqG/xQBeb6xv5wugFzeN6E2ZaatrtsC+YMYHsFymiETqCU
	 u5CnWIfN8bLe0n5TuY2HRRWZWNv5VFuUAij0wMjaE896ALFDOmlJmxm3i5thkT3FOoyBz
	 ewprU63LlAM239uQzSzuTrUVFbDdKAUKQm3d4mmV+EXxbAIr6EUKeraTHli9UW0LiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743133;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=DU2raiu503ZagknRziR5YkY2S+KF48yDdW09CzQ+2/I=;
	b=24RqNrB4ej6q28KdfWORX4KXejfsZwGGGLIcMkT4qTiToAWrE5WEdHJpV1BgAc0i2SvD
	 8hGxmLyFjeHZ5tG2gC6AZBkBxUcNnaxMD1UePn4pigu01iG/f5nrDwHOSwm9+hVr/bmDz
	 M06JFQP8VATnepg6fHq+xZAPzu66W+S0nXVOuJUYHjsMKy4wD+/eGNfzFh3WgStFy9IuP
	 kuKeLyXEs1AmEtn6XzJk+FT/N1KOsowAWNsoHGQyB4wPHmwFjDu4vjvgkRTmQhQZTkyZD
	 OT7YQCIbYIcJNsJiwPEkF36J4cLN0hikPYVUEUA50ZCicEvmByHfwf9As2bv2sV+WAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aZI7Myb2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k9vWiGRS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aZI7Myb2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k9vWiGRS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96890606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 15:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96890606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aZI7Myb2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k9vWiGRS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aZI7Myb2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k9vWiGRS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CB1E11F804;
	Tue,  8 Dec 2026 15:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796743130; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DU2raiu503ZagknRziR5YkY2S+KF48yDdW09CzQ+2/I=;
	b=aZI7Myb2pwTKFN5SKxFwMrJ8xWhPdRgHQCwmKjlTqmjJfgaowclrw8e/ApLSmVbQ/NeCjA
	mDXInD9GZShA4AeWEzQGRCiPTVV3jTWPf9b/psZsUUv3jnwimsh18BaxlPZ5bE6YLV/a5n
	aEMNY8pigYCMuVrLsgJlp9zRyzh/WgE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796743130;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DU2raiu503ZagknRziR5YkY2S+KF48yDdW09CzQ+2/I=;
	b=k9vWiGRS1X+C9cznmJfAix9ZtO9o2AjIin4pxn6aIK9cDGMC2xGoPbU2cKNu0nZPuk/0Yh
	iqQD+3VWHI9TBqBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796743130; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DU2raiu503ZagknRziR5YkY2S+KF48yDdW09CzQ+2/I=;
	b=aZI7Myb2pwTKFN5SKxFwMrJ8xWhPdRgHQCwmKjlTqmjJfgaowclrw8e/ApLSmVbQ/NeCjA
	mDXInD9GZShA4AeWEzQGRCiPTVV3jTWPf9b/psZsUUv3jnwimsh18BaxlPZ5bE6YLV/a5n
	aEMNY8pigYCMuVrLsgJlp9zRyzh/WgE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796743130;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DU2raiu503ZagknRziR5YkY2S+KF48yDdW09CzQ+2/I=;
	b=k9vWiGRS1X+C9cznmJfAix9ZtO9o2AjIin4pxn6aIK9cDGMC2xGoPbU2cKNu0nZPuk/0Yh
	iqQD+3VWHI9TBqBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 983D61339F;
	Tue,  8 Dec 2026 15:18:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6zSeHNofGGuuWAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 15:18:50 +0000
Date: Tue, 08 Dec 2026 16:18:50 +0100
Message-ID: <87ecbrdcmd.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: "Takashi Iwai" <tiwai@suse.de>,
	"Jaroslav Kysela" <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: ALSA: pcm: should post_reset call .ack?
In-Reply-To: <1145d89e-7378-4640-a002-42241e19d796@app.fastmail.com>
References: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
	<875wx5qf4s.wl-tiwai@suse.de>
	<1145d89e-7378-4640-a002-42241e19d796@app.fastmail.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUBJECT_ENDS_QUESTION(1.00)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30

On Mon, 07 Dec 2026 21:13:42 +0100,
Imre Kaloz wrote:
> 
> Hi Takashi,
> 
> On Mon, Dec 7, 2026, at 16:33, Takashi Iwai wrote:
> > On Mon, 07 Dec 2026 15:14:43 +0100,
> > Imre Kaloz wrote:
> >> 
> >> Hi Takashi and Jaroslav,
> >> 
> >> While working on an indirect-PCM driver (the RAD1 v3 patch,
> >> https://lore.kernel.org/r/20261207120642.13104-1-kaloz@kernel.org)
> >> I noticed that snd_pcm_post_reset() sets appl_ptr = hw_ptr directly,
> >> whereas every other writer of appl_ptr goes through
> >> pcm_lib_apply_appl_ptr() and so calls ops->ack.
> >> 
> >> For a driver that keeps its own copy of appl_ptr this leaves a hole.
> >> The driver resyncs from its RESET ioctl, the core drops the stream
> >> lock, and then post_reset moves appl_ptr. A SYNC_PTR or a period
> >> interrupt in between runs .ack against the old appl_ptr, so frames the
> >> reset was meant to drop can play once, or frames written afterwards are
> >> skipped. SNDRV_PCM_INFO_SYNC_APPLPTR drivers get there easily,
> >> since alsa-lib then uses SYNC_PTR for every update.
> >> 
> >> The change I have in mind is one call: invoke ops->ack at the end of
> >> snd_pcm_post_reset(), under the stream lock it already takes. I looked
> >> through the in-tree .ack users and found none that mind being called
> >> with appl_ptr == hw_ptr. The indirect helpers do return -EPIPE for a
> >> backwards appl_ptr, so the return value would have to be ignored there.
> >> snd_pcm_post_prepare() has the same shape.
> >> 
> >> I also saw Joonho Lee's virtio series adding an ops->reset hook that
> >> runs under the stream lock, which closes the same window from the
> >> driver side. If that is the direction you prefer, I will drop this.
> >> Otherwise I can send the patch.
> >
> > Through a quick glance, calling ack should work.
> >
> > OTOH, I wonder whether you can handle the special case in ops->ioctl()
> > with SNDRV_PCM_IOCTL1_RESET, instead?  Then the driver can follow the
> > reset procedure.
> 
> Thanks for taking a look.
> 
> That's roughly what RAD1 v3 does at the moment: snd_rad1_pcm_ioctl()
> calls snd_pcm_lib_ioctl() and then resyncs its indirect state to
> hw_ptr on SNDRV_PCM_IOCTL1_RESET. If I read the core right, there is
> still a small window, though. The ioctl runs from do_reset, and the
> stream lock is dropped before post_reset moves appl_ptr. A .pointer
> call in between, from RAD1's poll timer or a period interrupt in other
> drivers, goes through snd_pcm_indirect_playback_pointer(), which calls
> .ack against the old appl_ptr, so frames the reset meant to drop could
> be queued again.
> 
> Calling .ack from snd_pcm_post_reset() would close that for every
> driver with an .ack. If that sounds OK to you, I'm happy to send it as
> a patch, but please tell me if I'm missing something.

As there aren't much users of this method, we can change semantics
slightly, too.  For example, we can move the update of appl_ptr into
snd_pcm_do_reset() instead of post and/or make the behavior dependent
on the return value from IOCTL1_RESET if appl_ptr is modified there.


Takashi
