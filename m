Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201310;
	b=rfg4xOcvK+Hh+TXNVexfzUxOpvFP10NjAucLFU5RKkWcTVWdlxLfEcxrvOuDFlvKfz5m
	 Q/5/1jX+AjKLfhbC9kzXY96nv3p4Gf6WtAHm49VtmqwCcHzO6eIEh+OxfxKnOJTKsH0Wp
	 gblntA1sW3uTavSyyrk0aUyYk+cLNrnHX4G1VjdyldGq+whpBXqIq6v+09QUg6mkmYG/z
	 qAa5gwek4DTwDCxQ2GbNFubo1e0pjZp4vZIjzfsvr7lkR82ilmPxqapkpKGwSNskWsA8Y
	 N3PcQ/BsugcFEtIfbfxhFVJfwjkM2d96Hupe4GM94h2MXIZH2cloE8vxeON/RLJNBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201310;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=nJELETOPtMrVicsMkbXXNeYget+BuG4fVHI+U1shWI8=;
	b=xRkYJ5PwmIPXXMFKySddggdfpZptmDldI4e9cQYJwvcES8zG8MT+6n2QzKnIPhlCWlrs
	 DbIw20bLbQSIf6JDzVNyZJx5ZnmD/pC+Ob5nt3vlXEhuBuuYHMz8mRs2c4JN57JrNbsFg
	 OIswv1PaC2xhUin4I/k0bUlCcP82QWPEe5IPj3V4ZnidXAxEXETTZX1MDX5Ltr465oZRV
	 PRZUbPpCXlvJoN0rIYJcEmYI5GngRacxSWD4aUlBXwFV2JSUJ+UtsH4RhLQi3YmCuohst
	 7exzvLcXQYtTdBjXmLaoMla63lWd4ofQZ4hFhQC/oBYYwW0qlhl47TvjbbW20HH2Sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=opBNOwVy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Wa/pOOI";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=opBNOwVy;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Wa/pOOI";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C73606A696;
	Wed,  2 Dec 2026 08:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C73606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=opBNOwVy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Wa/pOOI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=opBNOwVy;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Wa/pOOI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AA8AC1FB64;
	Wed,  2 Dec 2026 08:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201299; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nJELETOPtMrVicsMkbXXNeYget+BuG4fVHI+U1shWI8=;
	b=opBNOwVy4331HvWcGq8jjyAJnBrH0v/aTSMciKIR8dsCh3zC+KRrALcJHPhbWcB5LOhIrB
	Y5bnkiI3vpgMCAE1sTbSMO9/7t47jZm39XMNDwAl9cD0ALnC5Zqq8GCkD3/DSg4siMy1pi
	K3idgIKIadVOM/KAdUdOABgo839QJ2g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201299;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nJELETOPtMrVicsMkbXXNeYget+BuG4fVHI+U1shWI8=;
	b=/Wa/pOOI84eQAqtRQdhgRNK8vrtpJ/dyt5FH9dQOVIV/5bWr7Pivl7z/3emaKnDlWf8Vnl
	wMKHSqygC/aKFBAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201299; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nJELETOPtMrVicsMkbXXNeYget+BuG4fVHI+U1shWI8=;
	b=opBNOwVy4331HvWcGq8jjyAJnBrH0v/aTSMciKIR8dsCh3zC+KRrALcJHPhbWcB5LOhIrB
	Y5bnkiI3vpgMCAE1sTbSMO9/7t47jZm39XMNDwAl9cD0ALnC5Zqq8GCkD3/DSg4siMy1pi
	K3idgIKIadVOM/KAdUdOABgo839QJ2g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201299;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nJELETOPtMrVicsMkbXXNeYget+BuG4fVHI+U1shWI8=;
	b=/Wa/pOOI84eQAqtRQdhgRNK8vrtpJ/dyt5FH9dQOVIV/5bWr7Pivl7z/3emaKnDlWf8Vnl
	wMKHSqygC/aKFBAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 50D8313505;
	Wed,  2 Dec 2026 08:48:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x3NdClPbD2swAgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:48:19 +0000
Date: Wed, 02 Dec 2026 09:48:18 +0100
Message-ID: <87mrqoxe3x.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: emu8000: sync the PCM emulation timer before freeing  snd_emu8k_pcm (uaf from the in-flight softirq callback)
In-Reply-To: <20261202022039.1-1-xuhx@hust.edu.cn>
References: <20261202022039.1-1-xuhx@hust.edu.cn>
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

On Tue, 01 Dec 2026 19:20:39 +0100,
Hanxiang Xu wrote:
> 
> The emu8000 PCM emulation drives its period handling from a timer
> that re-arms itself every jiffie (emu8k_pcm_timer_func() ->
> mod_timer() inside the rec->timer_lock section).  Stopping the stream
> uses the non-synchronizing timer_delete() (stop_voice()), which
> cannot affect a callback instance that is already executing in
> softirq context, and emu8k_pcm_close() then kfree()s rec with no
> timer_delete_sync() and nothing stops a running instance from
> re-arming.  An in-flight emu8k_pcm_timer_func() therefore continues
> on freed memory: it dereferences rec->emu, locks the freed
> rec->timer_lock, writes rec->period_pos, re-arms the freed timer (a
> ghost timer firing every tick), and reads rec->substream for
> snd_pcm_period_elapsed().  stop_voice() runs under the stream
> spinlock, so the sync cannot be added there - but close() is process
> context.
> 
> Gate the re-arm on rec->timer_running (under the rec->timer_lock that
> stop_voice() already clears) and wait for an in-flight callback with
> timer_delete_sync() before kfree(rec) in emu8k_pcm_close().
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
