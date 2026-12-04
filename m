Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373365;
	b=LesPNoSzY2j39W+maJnlNqLpM+iJlo1wjJHG9ffxQGJjKUB1/wHJn1YmRF6mmw2aW94Q
	 2wjNAyU92uxH8B+Plp780uLyNWk3SnSOKphjFXl2sO6sfCOFDmw+qWcvR14s7McsdxTz+
	 Ddb+1VSY6cQS8vdHcCI7V8A/L1U2eD8ntr5cu+ukaXyb2GVtQWgppjQDpeBiNPXsTIoSR
	 0QCVZMB+Vz3w4OzwMr9HJKRKDo8V6dQpbIXUTYH0UWhvliWq57pzXEh+QGdmGlgTfel9W
	 9hXPHebhM2RH5gVZnVU7f6lyNjxT2I1+uBcyUR42vPtg1AcMG0Y1lMt+niEt7k0BFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373365;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=02w35ArVKlnQwyVqYNkdhIROIlG7X6TSCy3FtBNawIg=;
	b=zkpACSTiZ76SeFfQ3L6rNFlxwgRWZBInugc8T3/koykPOXK7I5cHziBo5YHHq+p44b7g
	 GzVLjqjOodz6Fp4qhxG1oajLGK+8k+5OKZ/iFENVqPfxKdE12W4HI97z2jDqxmoElHDDU
	 rAwDd6/FDke+w1FjZq0MnaN/216yWp3Gc1lVlOobseKMr3DvNJmIHojWydCRTFaZDPMat
	 PXSHz/R7vUobh/FCT9lxvbRjM7FXOs03Vk7evcFQQussro4D0crvyhgqJhI28U5MGlP3C
	 Cg4sLPRuvUGJu0hJpvjR49e9bSVvtg3SMFkQI9g0jWUdjZys+3zgk7PsciYbhxoqayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="us/WN+Yp";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2uHzD9j4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=x6XoaO2e;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dR+3QXEd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9677C606A33F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 08:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9677C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=us/WN+Yp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2uHzD9j4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=x6XoaO2e;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dR+3QXEd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 73CC01F812;
	Fri,  4 Dec 2026 08:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796373362; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=02w35ArVKlnQwyVqYNkdhIROIlG7X6TSCy3FtBNawIg=;
	b=us/WN+YphDFlgRI8DWvRym7T2miSb6ePpmh8uCvkZGADVJI5o6eyBzvEle9bi5fqKJkeLz
	5iWpOlVgO/ci+4yCkTAfW5UNJ11kysAzSx4ZxfJhv4/3j+ZsW93q2VMOAyGdWPU8F9iykW
	8itKD9m7FRcuceYXELFTf3u5mfRBQns=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796373362;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=02w35ArVKlnQwyVqYNkdhIROIlG7X6TSCy3FtBNawIg=;
	b=2uHzD9j4e5cAKO4ztWiPLrsMV9NhSjU52q8UyHm+9vWn/HkoJk+qBL1x8MbPQ7avQmb/4C
	26C6cRqz8HCwxLCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=x6XoaO2e;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=dR+3QXEd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796373361; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=02w35ArVKlnQwyVqYNkdhIROIlG7X6TSCy3FtBNawIg=;
	b=x6XoaO2empKgv+MfHhfbv55D+0GofpTA5vHxdmCvFff7cvCjkerzJ6OsXXCiUjnVuiAks4
	rletcspbsRFFBMAO+fzkBCbaw84bffhbQJdmtCTRkQMrDy01TrMlJ9tk0HQ0yydSQ4EKW/
	BojLQtmV1bixDpcZufy30m7X4pyQUzI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796373361;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=02w35ArVKlnQwyVqYNkdhIROIlG7X6TSCy3FtBNawIg=;
	b=dR+3QXEdNo+NSB41/Fe38SOq/EzPGL+XQfgVKUv+j6E8D8sIG4B6CE4/EFlrOsHSxEJ9Ms
	/3yCrooagjMZ6oBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3CC291342D;
	Fri,  4 Dec 2026 08:36:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Sz0/BXF7EmsJXQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 08:36:01 +0000
Date: Fri, 04 Dec 2026 09:36:00 +0100
Message-ID: <87mrqltpcf.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: John Brady <john@ksj.org.uk>
Cc: linux-sound@vger.kernel.org
Subject: Re: [REGRESSION] ALSA: hda: crackle and "stream 7 dma error: 0x28" on Sunrise Point-LP (ThinkPa d X1 Yoga 3rd), 7.2 onwards
In-Reply-To: <CAJ_x3QQwqeXiAd+px3e8RvKOuPH--FO+v-ZE7tuQP-3eGxQ=Bg@mail.gmail.com>
References: <CAJ_x3QQwqeXiAd+px3e8RvKOuPH--FO+v-ZE7tuQP-3eGxQ=Bg@mail.gmail.com>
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
X-Rspamd-Queue-Id: 73CC01F812
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Spam-Score: -13.51

On Wed, 02 Dec 2026 23:28:41 +0100,
John Brady wrote:
> 
> Hi,
> 
> Since the 7.2 series, speaker output on my ThinkPad X1 Yoga 3rd gen
> crackles. On most affected kernels the log also floods with:
> 
>   snd_hda_intel 0000:00:1f.3: stream 7 dma error: 0x28
>   snd_hdac_bus_handle_stream_irq: 434 callbacks suppressed

Those are just information, and you can ignore it.  They only show
the existing issues that weren't informed beforehand, and don't lead
to actual behavior change, so it's a red herring.

> Hardware
>   Machine:  LENOVO 20LES5P900, ThinkPad X1 Yoga 3rd
>   BIOS:     N25ET72W (1.58), 10/07/2025 (also seen on 1.57)
>   CPU:      Intel Core i7-8650U
>   Audio:    Intel Sunrise Point-LP HD Audio [8086:9d71] (rev 21),
>             subsystem [17aa:2259]
>   Codec:    Realtek ALC285, vendor 0x10ec0285, subsystem 0x17aa2265
>   Driver:   snd_hda_intel ("ALC285: picked fixup (pin match)")
> 
> Kernels tested
>   Bad:
>     7.3.6-arch1-2 (Arch "linux"), not tainted: crackle + dma errors
>     7.3.6 and 7.2.x (Omarchy distro builds): dma errors; crackle
>     7.2.3 (Arch "linux"): crackle, but no dma errors logged
>   Good (no crackle):
>     7.1.6 (CachyOS live USB, a distro build)
>     6.18.49 (Arch "linux-lts")
> 
> I have not tested 7.2.0 or any vanilla build, and I have not bisected.
> 
> Reproducing
>   Play any audio through the internal speakers. On 7.3.6, playing a few
>   seconds of digital silence with pw-play is enough to log the errors.
>   It also happens with aplay direct to ALSA, so it does not appear to be
>   specific to PipeWire.
> 
> Tried on 7.2, no improvement
>   - snd_hda_intel power_save=0
>   - disabling runtime PM
>   - snd_hda_intel position_fix=1
>   - snd_hda_intel snoop=0
>   - different sample formats and mixer levels

Is snd-hda-intel driver used on your system, not SOF?  Then I guess
that the problem is likely not directly related with HD-audio driver
code but something else.

> I can provide alsa-info output and a full dmesg, test patches, or try a
> bisect if that would help.

The only option would be the git-bisection, I'm afraid.


thanks,

Takashi
