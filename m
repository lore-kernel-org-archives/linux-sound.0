Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892240;
	b=KF8RJmJz1nUKZM1y7OiKez4C4KLZ3UrsZtDA1O5C5GrjomfL+wQuPn4mcoLG44ZUYuZR
	 hk1TEyLgXQFxPSFiQW7K5310NSMAACp3F0N0VHDkhH8lVExKOumMWADkPnijhsuqXpwkA
	 zKrlMTXpisBAlpb3MSxhg9ozFwH/fOUzV4x/dLQhJDAJcMIozBdAkvpektWLMA1QC1QB5
	 ugavytRfvytfOWTRcLLICFmnblYcqN4vOxdAO5kgGCzo8on2KsGtStTz5gBgc3k+uFnrE
	 RKK4vxCl8f/ND0T6OtH1bouV+FuvdyNZLg1u/j2aLYgzvl+Dom7YGSzWE4A7xhD96gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892240;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=oat0/79fIrzWvXkp/5yeUJRlynFofMyRfrthDomdAKQ=;
	b=IvGkp0Z36H6Z+7hYQtcEJhiEd/LEAseRZlX2UWA76A0jYUfir/Q+Fo4+gZqU1D2SASw6
	 uA5Xt5g5J5/EFDWZlPhu/8v09jq6qowCwsMvfOBQ1j9q9DTkpvT1v8jciYa4vKRIU2vSS
	 HLQOs9EjUR7Ftb0YtJIe7ZXE95uosQjqXDtGoLBZNEZcJkdbZ1rRqqvwIn2F6jBKtTI3/
	 ZKX/YxWrP9BFsM7K4Uvh43xeBTB1MUNOJCwdmvbzfxSkeVRyCJOh4Ky02x4Izf81pDUxQ
	 BKtKdAJe9JSM8jQQsW0e4PTrgZkjSVPrAP8yM/cRo4yI1gqpNXp6LpHcyzDvAmONhVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MGxm8GAl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zAVFLuiE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N3+KhMnB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/e89jZl2";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABCD606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABCD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MGxm8GAl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zAVFLuiE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N3+KhMnB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/e89jZl2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 34F281F799;
	Thu, 10 Dec 2026 08:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796892237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oat0/79fIrzWvXkp/5yeUJRlynFofMyRfrthDomdAKQ=;
	b=MGxm8GAlCZhx2Pb81nJdzZW9lU2UcgdumuxojBWURIXuRkunsFoPZ45XefrfuO+Y0mz6DQ
	rYgN9ksKR/VfUX32DCWTzc29Wb9yr7Rlj/SjY2DjvlgZyHsJ8nhoGd6MSngT0xVw54DDp0
	dYxHEXuWZr1SjbnxwE+jEOb7MZFQ3F4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oat0/79fIrzWvXkp/5yeUJRlynFofMyRfrthDomdAKQ=;
	b=zAVFLuiECT3lMRDg5b/vDmGgZfYoOQChlWVbF0VViz/OfVQ+XIXfr+Ii1iD8r7AXPRLwOK
	68nh860PWUcttTAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=N3+KhMnB;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/e89jZl2"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796892236; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oat0/79fIrzWvXkp/5yeUJRlynFofMyRfrthDomdAKQ=;
	b=N3+KhMnBCnDpT4YvZ8m8XzVocJBkcyRVjnhoTOwKLgDX6orl8UlTN7PV6c2+SGAw2+ncd5
	AfRutTi2yycKpWTF/yvOY4Vlr/LcqXk7BZhVs91pHmsCPF5/txoPeBgj2y0wQroSGf0XaO
	achOdJ40cgSep+MfmhlgQgwShYVnbTA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796892236;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oat0/79fIrzWvXkp/5yeUJRlynFofMyRfrthDomdAKQ=;
	b=/e89jZl2mskZ5RHsAcEcNjOY7WCeKoYhpUIOFgvxWfqN22kw3Tm8dGW4iYvtjHIoqPRi4q
	FI20UFAcyuWD2WAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E475213527;
	Thu, 10 Dec 2026 08:43:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id px/zLUtmGmutdAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:43:55 +0000
Date: Thu, 10 Dec 2026 09:43:55 +0100
Message-ID: <87v7518r04.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Dennis Rijsdijk <hello@dennis.gg>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [BUG] snd-usb-audio: Elgato Wave:3 mute/volume changes reported only once
In-Reply-To: <20261209213344.00002c08@dennis.gg>
References: <20261209213344.00002c08@dennis.gg>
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
X-Rspamd-Queue-Id: 34F281F799
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[kde.org:url,archlinux:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,cachyos.org:url];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 09 Dec 2026 21:33:44 +0100,
Dennis Rijsdijk wrote:
> 
> Hello,
> 
> On the Elgato Wave:3 USB microphone, changes made with the mute button
> or the volume knob reach userspace only once after the device is
> plugged in. After that, ALSA keeps showing the old values, although the
> device itself mutes and changes volume.
> 
> The device waits for the host to acknowledge each UAC1 status interrupt
> with a Get Status request before it sends the next one, and
> snd-usb-audio never sends that request.
> 
> Hardware and software
> ---------------------
> Device: Elgato Wave:3, USB ID 0fd9:0070, bcdDevice 1.24, UAC1, full
>   speed. Status interrupt endpoint 0x83 on AudioControl interface 0;
>   Feature Unit 5 is the headphone output, Feature Unit 6 the microphone.
> Kernel: Arch Linux, v7.4-rc6 without extra patches, stock snd-usb-audio:
>   Linux version 7.4.0-rc6-1-mainline (linux-mainline@archlinux) (gcc
>   (GCC) 16.2.1 20260810, GNU ld (GNU Binutils) 2.47) #1 SMP
>   PREEMPT_DYNAMIC Wed, 09 Dec 2026 17:45:43 +0000
>   Same on 7.2.14, v7.4-rc4 and -rc5.
> 
> Reproduction
> ------------
> 1. Plug in the Wave:3 and run: alsactl monitor hw:Wave3
> 2. Press the mute button a few times, then turn the volume knob.
> 
> Only the first change produces events; nothing after that until the
> device is replugged.
> 
> USB trace
> ---------
> usbmon right after replugging, while pressing mute about six times and
> then turning the knob. Status and control endpoints, two unrelated
> SET_INTERFACE requests left out:
> 
>   C Ii:1:010:3 0:128 2 = 8006
>   S Ii:1:010:3 -115:128 2 <
>   S Ci:1:010:0 s a1 81 0200 0600 0002 2 <
>   C Ci:1:010:0 0 2 = 0028
>   S Ci:1:010:0 s a1 81 0100 0600 0001 1 <
>   C Ci:1:010:0 0 1 = 01
> 
> Status word 80 06: Interrupt Pending, unit 6. The driver reads volume
> and mute with GET_CUR but sends no GET_STAT, and no further status
> words arrive.
> 
> Acknowledging the interrupt from userspace fixes it
> ---------------------------------------------------
> With a pyusb script that detaches snd-usb-audio from interface 0 and
> reads endpoint 0x83 itself (20 s per run, checked with usbmon):
> 
> - GET_CUR only, like the driver: 1 status word, then nothing.
> - GET_CUR plus a zero-length GET_STAT (bmRequestType 0xa1, bRequest
>   0xff, wValue 0, wIndex = unit << 8 | interface 0) to the originating
>   unit after each status word: the device kept reporting (15 to 43
>   status words per run, from units 5 and 6), every GET_STAT accepted.
> 
> Run on v7.4-rc4 through -rc6.
> 
> The device keeps the pending state across driver reloads; only a
> GET_STAT or a replug brings the interrupts back. The Windows class
> driver shows the same symptom, but not with Elgato's Wave Link
> installed.
> 
> UAC1 1.0 section 3.7.1.2 says the Interrupt Pending bit stays set until
> the interrupt is serviced, with a Get Status request as the proper
> response; section 5.2.4.2 defines that request with a null data stage
> for now, which matches the zero-length GET_STAT above. The spec doesn't
> require a device to stop reporting meanwhile; the Wave:3 just does.
> 
> Other reports
> -------------
> I only found reports from Elgato Wave owners, so a per-device quirk
> seems the right fit:
> 
> - Another Wave:3 owner (kernel 6.17):
>   https://bugs.kde.org/show_bug.cgi?id=512963
> - A Wave:1 owner (possibly a Wave XLR):
>   https://discuss.cachyos.org/t/elgato-wave-1-mic-preserves-settings-from-windows-for-only-one-boot/38664
> 
> I found the problem and ran all tests on the device myself. An AI
> coding assistant (Claude Code, Claude Opus 5.5) analysed the captures,
> the driver and the spec, wrote the test scripts and drafted this
> email; I checked the trace and counts against the raw captures.
> 
> It also wrote a proof-of-concept quirk flag that sends GET_STAT for
> each status interrupt, once per unit when the mixer is created, and,
> after a system resume, for any acknowledgment still pending from
> before the suspend. It works here on v7.4-rc6 (and before that on
> -rc4), also when loaded over a device left waiting by the stock
> driver. One suspend/resume cycle on -rc4 went fine, but nothing was
> pending at suspend, so that resume path has never run. I can send it
> as an RFC, and I'm happy to test fixes or send full captures and
> lsusb -v output.

Yes, please submit a fix patch if available.


thanks,

Takashi
