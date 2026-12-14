Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243698;
	b=LGrM6C8hGbHQjFtzqwu8+fCXcwVQn6mdiTPSU/D75o5j5Eq95k5iwucoSieGLSKhFbdn
	 Zi9EZmR+Y4qLgarYZkVu72gJcLJcH47L+Tx6Vuv6ZBbDW4biZi6FxCvBe9hgT4Zcn+3tH
	 QDqDSOSDUvY1+4ZuiT8Eopj1VrfxYQCbR7zUTAzQ9kjklBevJUGglmQ8M3RNVdASlnmuJ
	 4IO5l4fSrfVZkOZkjfcCS8pRxfkt4YrUzOXFbuRzx2k4lbPBQr6xkxlwhoH/DHJZn8+Tg
	 0pR9OyMjfUeA7rIyT0YUw/b+7tyQNFhCfMCE/XgkxXmmsu+2oCcyJlbukLTXDJMB9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243698;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=niqN9ndKXo+5EMgrzPWQucc9lEvBjwBE+bGRvAKkNlg=;
	b=Q/9nSNrMctktb+YNyecXAYpX0lI32j0W89MZLl0PzOcwf+VqOu5z7UHaiLiiWU6MfBjS
	 xevMOfI5HuccJL54XG++4A710vox4twVP2Alnf/uMT+S8AvtdmoHhJclLJMOZV3Y0jpj2
	 ROqoPw5RGM6tEe7xGgjrlwlZxaFaa0HenkCFT5hmPpp23GSciPkgRO+s7+0PIIxsCUPRS
	 EGH0HV3UYQDS7RDslbjVivwrX8gTRo5cs0UyIIHhVaLOiu5KV0J69dggK8lSl3JNulHP1
	 Xm6/CD1XWItcavc6rOXJFqNpGKNGhNyt8uqZ9Nj4S4dIXtxEO5J9ES6oIs9Re4I7xfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iudI4Tdx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eRNFqCmU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iudI4Tdx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eRNFqCmU;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F68606A31D;
	Mon, 14 Dec 2026 10:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iudI4Tdx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eRNFqCmU;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iudI4Tdx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eRNFqCmU
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A0D50220EE;
	Mon, 14 Dec 2026 10:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243695; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=niqN9ndKXo+5EMgrzPWQucc9lEvBjwBE+bGRvAKkNlg=;
	b=iudI4Tdx3hhzKhMPl6toM/Zq05D24RrRBa8rW7jyN6wO9pbrfAptM9ceoBr78ROf5R/sMR
	sNNGy2YQhKO5pwH814Fa1/YUB+/tteunABs5bYkx0Eust3xyDWv4Fx+FiU0kdSmCRB9l/4
	iz8RYvWw1OfJiKpbTH/5acjWN/vrvZQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243695;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=niqN9ndKXo+5EMgrzPWQucc9lEvBjwBE+bGRvAKkNlg=;
	b=eRNFqCmUH8wV03sf6Y97RiUWa19t5wi/vla26ruJYZBkiCZTjRKVDK1VWEAp7rcZPY2p0n
	z9cheCleSmWQoTBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243695; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=niqN9ndKXo+5EMgrzPWQucc9lEvBjwBE+bGRvAKkNlg=;
	b=iudI4Tdx3hhzKhMPl6toM/Zq05D24RrRBa8rW7jyN6wO9pbrfAptM9ceoBr78ROf5R/sMR
	sNNGy2YQhKO5pwH814Fa1/YUB+/tteunABs5bYkx0Eust3xyDWv4Fx+FiU0kdSmCRB9l/4
	iz8RYvWw1OfJiKpbTH/5acjWN/vrvZQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243695;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=niqN9ndKXo+5EMgrzPWQucc9lEvBjwBE+bGRvAKkNlg=;
	b=eRNFqCmUH8wV03sf6Y97RiUWa19t5wi/vla26ruJYZBkiCZTjRKVDK1VWEAp7rcZPY2p0n
	z9cheCleSmWQoTBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C63581344F;
	Mon, 14 Dec 2026 10:21:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZpdlJS7DH2shJwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:21:34 +0000
Date: Mon, 14 Dec 2026 11:21:34 +0100
Message-ID: <87jylc5fip.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: J Sangster <jdsangster24@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: Set up the BDL again after loading the DSP on resume
In-Reply-To: <20261214061829.1024971-1-jdsangster24@gmail.com>
References: <20261214061829.1024971-1-jdsangster24@gmail.com>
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon, 14 Dec 2026 07:18:29 +0100,
J Sangster wrote:
> 
> When a PCM stream is open over a system suspend, loading the DSP firmware
> on resume borrows the first playback stream from it.
> snd_hda_codec_load_dsp_prepare() saves struct azx_dev and
> snd_hda_codec_load_dsp_cleanup() restores it, but the BDL itself isn't
> saved: snd_hdac_dsp_prepare() writes the entries of the DSP buffer to the
> same memory, and that buffer is freed in the cleanup.
> 
> The next prepare of the PCM calls snd_hdac_stream_set_params(), which
> only sets up the BDL if the buffer size, the period size or the format
> has changed.  They are the same as before the suspend, so the stream is
> started with the BDL of the freed DSP buffer.
> 
> On a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) with
> kernel 7.0, playback was dead after a resume from S3 with a running
> stream: the PCM was in the RUNNING state, but the hardware pointer stayed
> at 0 and there were no interrupts until the PCM was closed and opened
> again.  The IOMMU reported:
> 
>   snd_hda_intel 0000:07:00.0: AMD-Vi: Event logged
>     [IO_PAGE_FAULT domain=0x001c address=0xfec80000 flags=0x0000]
> 
> snd_hdac_dsp_cleanup() does clear these parameters, but restoring the
> saved struct brings the old values back.  Clear them again after the
> restore, so that the next prepare sets up the BDL for the PCM.
> 
> Tested on the same AE-5 Plus with the fix applied to Ubuntu's 7.0 kernel:
> a stream that was playing when the system went to S3 kept playing after
> the resume, a new stream played too, and there were no IOMMU faults.
> 
> Fixes: eb49faa6a470 ("ALSA: hda - Fix abuse of snd_hda_lock_devices() for DSP loader")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: J Sangster <jdsangster24@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
