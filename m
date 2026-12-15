Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338001;
	b=bwMCzmKfw074K5as2o+7WNV7ipypye4sHGoCCr7EwjCqJFDdji18wkGyDyi6o9Ank4IR
	 jmH4GdTb+zJ0eqZd/O2GE0YbM+I+hml6lJJ24L6SjJPIQYmAjU6yVIIs/XHBcc3RbTSIa
	 8FgZlzBs5rLKdkMPWwKZZlh42dWpRRkFRbyhg72S5VByB5goXjuGuqU3AYr8hGdFvlyD/
	 pdmXsmN9TS7PItrPxesIfdZ+hFnSGfb/x1i4u3I0ROCXVuQFPPFFysbhEwOl9RCKxGkAr
	 uKG0k3B3YAHErHgmUsN6+vvwM7eItIDIyDMrG5gpJgSivcMGbQZ/oSymdCq/2zw28mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338001;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=3HLy2PVmzv+z2a7V7vD/jDqLPJe5rzpNlrBgBKLtYWA=;
	b=cLg04CYSPxmUzLnJToyr5P92boUui5zQJlmNacfee9Kk7/8hM28K3UEYx6Z4cWAe6Wds
	 zacYsXOa7zHgzsf8zezAaeq9bqgHCzv2Ymqyue1xEmGXo7/pgZP1aPcq6W20c64yECGL4
	 TqF69VwWNPaDwCe24ue0qgUvfmiFFMj0mXW+KwfA/GuqIamH9GjqIohUZpdg6i5PawY98
	 NHcpbrqw8P7hB2iiIUbXL61ZJGuoMb0IMztJxDra8seO2uFDpQ5ACUbUjP5XQUUOL9KMu
	 3cNuZBJX50WsWVqMk32diTH4mneFMy742ATOzrFneH23H85Wlr9KGuhualuNSosy3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OZFQuxiY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bt+4IjI9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OZFQuxiY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bt+4IjI9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA90606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OZFQuxiY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bt+4IjI9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OZFQuxiY;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Bt+4IjI9
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E05F62207D;
	Tue, 15 Dec 2026 12:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797337998; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3HLy2PVmzv+z2a7V7vD/jDqLPJe5rzpNlrBgBKLtYWA=;
	b=OZFQuxiYMiyWnBg94fLyiOysWsn+1hkT1Ol1bEorcJtuGPh8SyFoSZgZ54TZ2s6XCvigOz
	wEYxfcHjV82oPpCyo86NldpYj+au00jxk1MdCJgsis986MNC7x18ssdK2i6TuaizSh/q1G
	Qb3ZSiYmC13/5O4d7OhrQ0qrwjHCInk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797337998;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3HLy2PVmzv+z2a7V7vD/jDqLPJe5rzpNlrBgBKLtYWA=;
	b=Bt+4IjI9S294WPzd/DMZBgh5QDKxp3HIhyOy0IXDZy3JkgsnadzZQnKV4PWM3XeQudMgSc
	I4wKQcZOTPJ26hBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797337998; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3HLy2PVmzv+z2a7V7vD/jDqLPJe5rzpNlrBgBKLtYWA=;
	b=OZFQuxiYMiyWnBg94fLyiOysWsn+1hkT1Ol1bEorcJtuGPh8SyFoSZgZ54TZ2s6XCvigOz
	wEYxfcHjV82oPpCyo86NldpYj+au00jxk1MdCJgsis986MNC7x18ssdK2i6TuaizSh/q1G
	Qb3ZSiYmC13/5O4d7OhrQ0qrwjHCInk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797337998;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3HLy2PVmzv+z2a7V7vD/jDqLPJe5rzpNlrBgBKLtYWA=;
	b=Bt+4IjI9S294WPzd/DMZBgh5QDKxp3HIhyOy0IXDZy3JkgsnadzZQnKV4PWM3XeQudMgSc
	I4wKQcZOTPJ26hBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E554E13408;
	Tue, 15 Dec 2026 12:33:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ydbmMY0zIWuWZAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 12:33:17 +0000
Date: Tue, 15 Dec 2026 13:33:17 +0100
Message-ID: <87v74u3er6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: ilobilo <ilobilo0@proton.me>
Cc: Takashi Iwai <tiwai@suse.de>,
	tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
In-Reply-To: <add202ec-6c78-4571-b03d-782e628d3e55@proton.me>
References: <20261214222214.256122-1-ilobilo0@proton.me>
	<871p7i4uul.wl-tiwai@suse.de>
	<add202ec-6c78-4571-b03d-782e628d3e55@proton.me>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Tue, 15 Dec 2026 13:18:15 +0100,
ilobilo wrote:
> 
> > Please give a full real name (or a known identity among kernel
> > communities) for Signed-off-by tag (also for From tag) for
> > upstreaming.  It's a legal requirement.
> > 
> > Also, the patch couldn't be applied cleanly.  The line was broken
> > mistakenly?
> > 
> > Please resubmit with proper tags.
> 
> Hi Takashi,
> 
> Thanks for the review. I'll fix the broken line and make sure it
> applies cleanly before sending.
> 
> About my name: "ilobilo" is the only identity I use for
> development and I'd prefer to contribute under it. It's what I use
> consistently, e.g. https://github.com/ilobilo, and the address is
> reachable. submitting-patches.rst asks for "a known identity"
> rather than a legal name.
> 
> Is ilobilo acceptable for the From and Signed-off-by tags, or do
> you need a full name? I'll send v2 once I know.

Well, unless you're already familiar and widely known in the kernel
community, it's still anonymous, so it's difficult to judge whether
one can trust the identity or not.  The github activity doesn't
matter much for kernels, so a proper name would be appreciated in the
case for kernel development. 


thanks,

Takashi
