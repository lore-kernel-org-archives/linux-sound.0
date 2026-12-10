Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908112;
	b=A1u4hNf//qiapa91CD8JA8R13NH+HZP1dbvG/Aeljir2iKYnJYzJ/zKTAo6ghJ+GfGFW
	 AJvFgi2QYSNaMeB1hUxnagpz7RoMR7yC2aNfoQsD7Bzwl8PHUPC1IdywQabQETbYYLFWO
	 Ry3Lvy8VtHYnw2Sq59hI4JMgXRsh0Ud7oVxA7y/dFgN5t7DOPvxgivJGLy2xMNle7CfJi
	 fVrMIGETeuIv4Mw2ko1VhANUKySSWvaNdpPk5nXJXULkVi0KEexxudXwwjm16VbAsawmG
	 /hJBLuTa17KEuOF04Bt8CApV0nlrKUyoR0evoZRUHDApWvaxYzN2w5plee661WxKfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908112;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=8Husl1rmjfri8AeFyMOB0vc/HSNVupuofagingcOJyM=;
	b=aBmc3p6Ja+CzijZpuhl4MfSAThd8Z62WF2PAoT9MFKFH2Jzm4mJm83mtr2yISzZfajRg
	 qj+ncc3Ss7V6fo6zhimEIMMzP3832xHTNBLSZAoxDXq+HS1HQ9rs36z9wOFqAYclWnV9l
	 lmfQGG54jOpfHxAAxXeBQYCtuoMzHsT4Myc+BepACIIaDX2fVfhJpLwtBH8kiuzdqDz0S
	 TTtv/Te9Jgu+qvkw9uOA1D4/PU7lyHFisiEz3ttArVp4+Z2ntpp7rH77toGw7T8o81tuB
	 x0pifnL4p/ugc7RZhlw6kdHUMEZzCSQamopNBVKfQZfq4HCJmlN61lIuzmkNrAacFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ul0ptxK1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q9runXuK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPNQ55mu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WOWrrWwg;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0217F606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0217F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Ul0ptxK1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q9runXuK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UPNQ55mu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WOWrrWwg
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DB249224AA;
	Thu, 10 Dec 2026 13:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796908110; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Husl1rmjfri8AeFyMOB0vc/HSNVupuofagingcOJyM=;
	b=Ul0ptxK1G/2xkDprE/JfLIAQMjHqeBxmyudH1C5aGZbtmnwsZNieQ3r0Am3X3cZH90dGtW
	6vyLKtr1nsu8H2jRfeev0aJKMNLfTI310Ej7RCFTqXxut9WBrqspO/eYXdsN/PMHGu2doS
	VVhw1Urx5sJfHXom87Q42bfhj/LNNxw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796908110;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Husl1rmjfri8AeFyMOB0vc/HSNVupuofagingcOJyM=;
	b=q9runXuKJwWPWjj6tmSJbKyS2td0f4t2YK1xhndNi3LWhV3VAaRHJuwAveRpHH4xaa8F+q
	lLaqdoj30kogjaDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796908109; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Husl1rmjfri8AeFyMOB0vc/HSNVupuofagingcOJyM=;
	b=UPNQ55muc84shlEUTISf21gC02ZTRGYcUG09WKENCwaFduUfDk3PO8TEpduCkraE6XdefW
	rocEZTYDPugIokXmgA8ySzgSZ072LN2rpAWU+Q0pPp9pG+WGJoLg3L7FSnM9euDEF4sdZM
	QsIPWVrgXNyQLiZnGXOjnr7eSSRpzbA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796908109;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Husl1rmjfri8AeFyMOB0vc/HSNVupuofagingcOJyM=;
	b=WOWrrWwg5D7mpbC7nqopdZMAvVMW0SX8L9uBZpMbu7zplgBFjnm3fMzyc7mC9pbLy8MOz2
	n8CH0+YrXDu/A1AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6D2FB13682;
	Thu, 10 Dec 2026 13:08:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id nxSUD02kGmu3HwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 13:08:29 +0000
Date: Thu, 10 Dec 2026 14:08:28 +0100
Message-ID: <87bj6t8er7.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: charlysound <charlysound@proton.me>
Cc: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"tiwai@suse.com" <tiwai@suse.com>,
	"perex@perex.cz" <perex@perex.cz>
Subject: Re: [RFC] ALSA: PCM frontend for a userspace RME USB audio engine
In-Reply-To: <Tb_4JLM0Sguta948mrmMkc--agePi9E9IFg6Fjadg_u-B8KW0iQsJJWoBsDgMPu43Ays2WUWEciHXA7G0OP8q93Na-fyfVeZ5WPpTz5yIek=@proton.me>
References: <Tb_4JLM0Sguta948mrmMkc--agePi9E9IFg6Fjadg_u-B8KW0iQsJJWoBsDgMPu43Ays2WUWEciHXA7G0OP8q93Na-fyfVeZ5WPpTz5yIek=@proton.me>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Mon, 07 Dec 2026 20:20:39 +0100,
charlysound wrote:
> 
> Hi Takashi, Jaroslav, and ALSA developers,
> 
> I work on UFX+ Linux, an independent project with a userspace audio and
> control engine for the native USB mode of RME interfaces. I'd like your
> advice on whether the ALSA PCM frontend we ship as snd-rme-pcm is a
> reasonable candidate for the kernel, and what interface you would
> prefer for this use case.
> 
> The Fireface UFX+ presents a concrete case. At 48 kHz in native USB 3
> mode it has 94 capture channels and 94 playback channels. Applications
> which enumerate and open ALSA hw: devices can use the card directly.
> Userspace continues to handle the native USB transport, hardware
> clocking, and device control. Distribution kernels could ship an
> in-tree frontend and spare direct ALSA users a local DKMS build.
> 
> The prototype registers a duplex ALSA card for each open /dev/rme-pcm
> owner that completes setup. Setup declares the current session's rate,
> independent capture and playback channel counts, and identity. The
> producer supplies capture frames and retrieves playback frames as the
> USB session runs. Its transfers advance the PCM positions. Closing the
> producer disconnects the corresponding ALSA card. The kernel module
> contains the PCM frontend and leaves USB ownership to userspace.
> 
> We also have a libasound PCM plugin for clients that can select it by
> name. The direct ALSA use case requires a card enumerated by the kernel.
> We considered snd-aloop as well. A wider loopback would address the
> channel count, and we'd still need to account for how the stream
> positions and card lifetime follow the userspace producer.
> 
> Would ALSA consider an in-tree frontend for this architecture? In
> particular, would you prefer adapting an existing mechanism, or would
> you consider an interface that lets a userspace producer register and
> pace a multichannel PCM? Feedback on the userspace ABI, access model,
> and what a hardware-independent test should demonstrate would help
> shape a follow-up.
> 
> For context, this snapshot is the GPL-2.0 module shipped in the public
> UFX+ Linux Mint/Fedora release linked below. The DKMS package was tested
> in Mint 22 and Fedora 44 guests. The source can be reproduced without
> installing the suite by extracting the Mint archive and using dpkg-deb
> -x on its rme-native-host package. The module sources are under
> usr/src/rme-pcm-0.1.0 in the extracted package.
> 
> https://github.com/charlysound/UFXPlus-Linux/releases/tag/v0.1.0-alpha.8%2Brelease.2
> 
> Thanks,
> Adrien
> UFX+ Linux (charlysound)

Hmm, is this a thin kernel module bridging ALSA kernel API calls to a
user-space daemon?  If so, it's nothing for upstream, and I guess you
can have a different solution, e.g. directly bypassing via alsa-lib's
plugin mechanism or with a different framework like CUSE.


thanks,

Takashi
