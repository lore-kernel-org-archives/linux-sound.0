Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758140;
	b=mKXpPzbVkrveN1pXJQTOEPXi0tRPG2CTI82c4U7lEbuirlQTJvwJCPWnPkJJmch39xC/
	 XupJraMExi7YIcYXPqEJ855jajI99R9soXIoTN7bDBU/7A1Syjz+lMvw41UwUywn821rw
	 XHMGuRJ3coStuCGMpyw371+oYcIlvlmT2vGuvL3ZwO8J59SKasl3cQqDX9RmH0YjLMee9
	 Sc5Y/KR1zv8jjzApgaZ91EbHGv3CFN+Aj9IIbSQmRrIFVAepQidBfq2GISILb+pskgeuz
	 uHSxJooqHECWllBbNnMCSjm8Iswp7Keey2q1F3spFfPA0V0hC8RowbSZzzXcpHGIMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758140;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=/CbPd41N0EbYRB8ySy4NnGgAmkK6Yvy0/V6iTJ9DTzE=;
	b=dbJIpjvxkRNKCEJSFU61s0yUFCOSMSbw86ABcfP4RWCjftIhxTReA/GTHZuJWr8WiprY
	 pe5BwAlV2P7eREfTPHWQ9Qfmf88PugTrJtz6AQhquPPWMkUNcqGUZ42Y9rlOhFRglXeUo
	 FtTP0T7AsfdhurnxDNYySdazOrYgzZ3pGX9xj9U4aIXPQnX+1vfKfcYvsh1b9/Y0Njzmy
	 TxHLNjN+ifd7gwWYORRxuNOiZQ9Gl0+PMGA2XqgINazEmmg8nZ2duB3p6GM/nuWPOGcbS
	 TfSyhJk/1sMO93xB+9lMxPpLRESy5dpD8y6rJiY8CxmcpDCgv6Faqlz2BP7tBcCRt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KKNkV8cG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GVaFFI1l;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KKNkV8cG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GVaFFI1l;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF16D606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF16D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KKNkV8cG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GVaFFI1l;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KKNkV8cG;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GVaFFI1l
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 34E8622983;
	Tue,  8 Dec 2026 19:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758138; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/CbPd41N0EbYRB8ySy4NnGgAmkK6Yvy0/V6iTJ9DTzE=;
	b=KKNkV8cGEMhj5jlmxKHuwSfyPyn8QxicmgBSOhTIzjFi+loEDiJVpOCK7KZ4TqWmM6yNKv
	N2Q9XjnXSk15F0y+tMyK5taj/EEH7SMj5/zgaN1zReTKh7zFzvY/2qJwIw7XyvzbPT5Kqp
	JUxiAxlYDULAB++McGtM/oTSm7kmiKU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758138;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/CbPd41N0EbYRB8ySy4NnGgAmkK6Yvy0/V6iTJ9DTzE=;
	b=GVaFFI1lTha8AG/MAvAX2xKnmx+Mt8Z3Z3PIQ5Ds02qqEgaNabJRPlXJOEmI1yHrY2VjWN
	uCSCfQqoDQaT1fBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758138; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/CbPd41N0EbYRB8ySy4NnGgAmkK6Yvy0/V6iTJ9DTzE=;
	b=KKNkV8cGEMhj5jlmxKHuwSfyPyn8QxicmgBSOhTIzjFi+loEDiJVpOCK7KZ4TqWmM6yNKv
	N2Q9XjnXSk15F0y+tMyK5taj/EEH7SMj5/zgaN1zReTKh7zFzvY/2qJwIw7XyvzbPT5Kqp
	JUxiAxlYDULAB++McGtM/oTSm7kmiKU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758138;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/CbPd41N0EbYRB8ySy4NnGgAmkK6Yvy0/V6iTJ9DTzE=;
	b=GVaFFI1lTha8AG/MAvAX2xKnmx+Mt8Z3Z3PIQ5Ds02qqEgaNabJRPlXJOEmI1yHrY2VjWN
	uCSCfQqoDQaT1fBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E66471339F;
	Tue,  8 Dec 2026 19:28:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id sru7LnlaGGv4WgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:28:57 +0000
Date: Tue, 08 Dec 2026 20:28:57 +0100
Message-ID: <878q1zd11i.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: "Takashi Iwai" <tiwai@suse.de>,
	"Jaroslav Kysela" <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: ALSA: pcm: should post_reset call .ack?
In-Reply-To: <3c23a2cb-3f58-4a64-b3f8-daa34870ff47@app.fastmail.com>
References: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
	<875wx5qf4s.wl-tiwai@suse.de>
	<1145d89e-7378-4640-a002-42241e19d796@app.fastmail.com>
	<87ecbrdcmd.wl-tiwai@suse.de>
	<3c23a2cb-3f58-4a64-b3f8-daa34870ff47@app.fastmail.com>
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
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUBJECT_ENDS_QUESTION(1.00)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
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
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 08 Dec 2026 19:36:32 +0100,
Imre Kaloz wrote:
> 
> Hi Takashi,
> 
> On Tue, Dec 8, 2026, at 16:18, Takashi Iwai wrote:
> > On Mon, 07 Dec 2026 21:13:42 +0100,
> 
> <snip>
> 
> >> That's roughly what RAD1 v3 does at the moment: snd_rad1_pcm_ioctl()
> >> calls snd_pcm_lib_ioctl() and then resyncs its indirect state to
> >> hw_ptr on SNDRV_PCM_IOCTL1_RESET. If I read the core right, there is
> >> still a small window, though. The ioctl runs from do_reset, and the
> >> stream lock is dropped before post_reset moves appl_ptr. A .pointer
> >> call in between, from RAD1's poll timer or a period interrupt in other
> >> drivers, goes through snd_pcm_indirect_playback_pointer(), which calls
> >> .ack against the old appl_ptr, so frames the reset meant to drop could
> >> be queued again.
> >> 
> >> Calling .ack from snd_pcm_post_reset() would close that for every
> >> driver with an .ack. If that sounds OK to you, I'm happy to send it as
> >> a patch, but please tell me if I'm missing something.
> >
> > As there aren't much users of this method, we can change semantics
> > slightly, too.  For example, we can move the update of appl_ptr into
> > snd_pcm_do_reset() instead of post and/or make the behavior dependent
> > on the return value from IOCTL1_RESET if appl_ptr is modified there.
> 
> Thanks, the return value variant looks like the better fit to me.
> 
> Moving the assignment into snd_pcm_do_reset() alone would still leave
> a gap: IOCTL1_RESET runs before do_reset takes the stream lock, so a
> .pointer call between the driver's resync and that lock still sees the
> old appl_ptr.
> 
> With the return value, a driver could set appl_ptr to hw_ptr itself in
> IOCTL1_RESET, under the same stream lock as its own resync, and return
> 1 so that the core leaves appl_ptr alone. The in-tree IOCTL1_RESET
> handlers all return 0, so nothing changes for them.
> 
> If that sounds OK to you, I'll send the core change together with the
> RAD1 driver using it.

Sounds good.  But at the submission, split the patches.


thanks,

Takashi
