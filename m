Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227480;
	b=W6yJv3rekcVG7lU3zegVShWN8Gubl6fm7ci6uDDv1mGy9ZWYXTXgxjt7+YYmJRssuFBf
	 O4mqVnFq/GLbE+5Ov6Ic5QVgZ/ESgAUART1SUwvQ/IFsm5QTQCVtFagvpiVCcq5dyzjp1
	 Tk+kBDIVjDR0GIDx6+o4zR19ikzNtpPTgCjSv2PODH8cLRj218zsN3LoFjGsIZK9jirRD
	 WsIS3/NYjhVQ5t+k6tte5I9NWKhtWFnQcI8ikmIrATfCVBukkrmZvfwRDVEfgoD2L/4yY
	 LYqC+tMF0rbd+QNsjOTJG+gH8oqpQI3D+X5x6EYc9zEWWpmHQSmItxhfGFwQ8XETIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227480;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=RUPMXWgUNiN3at0pJlLYTQObDvr0bhpEOH4M46yjlXg=;
	b=qKKiSOTCNcXQKp4bJGYbjJ8hEDQ90nfFbkghO0HvgYzfblUiX3LXOxgGLrxQ3wkIBWXX
	 hjR9UxPlVG9L9nGeNnzNSjHJ8zw6kod+GAxDVjrebY+BdPI+lgqScrLudct9A6xX74+D7
	 61o5BxmeiOkZMhBWv5E05cwR73q0/52H5oJ2LZ9hv3m53fcvTjGOczqfD6cYID7yWhDGl
	 fFUDKM6AdLYl/S9R/cHCFyFzRCZc5UxjGQMuBOuFAVYRav0NZ/kxMkbKYlRMpNnBCXYMC
	 JTh6Rb5+VSFeZc1xkH3cWhjRDa7hxPDc5yDhZGL1MywyP5P/wBLbpFeH8f/W/30UkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o6aETIGX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8Sh0D7xl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eqfaQkaI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR2p0D03;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1EB606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o6aETIGX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8Sh0D7xl;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eqfaQkaI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pR2p0D03
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DFF3F202E0;
	Wed,  2 Dec 2026 16:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RUPMXWgUNiN3at0pJlLYTQObDvr0bhpEOH4M46yjlXg=;
	b=o6aETIGXVvo8x31JgN0W2ca0Xtn5JKHkqNZUSqAE2XHAwiLTrppY1CS3vLa+BK+1hzogIO
	CPBMDqtqS3jNP4xyMYWVJbSlUdDYobMBMroI0fP8UkvzUfOZC98cSEh225bzPlYxo4BsBv
	TcpAgL2p+D5oXS8A6xEtxiMH8rwL1CU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RUPMXWgUNiN3at0pJlLYTQObDvr0bhpEOH4M46yjlXg=;
	b=8Sh0D7xltIKVoGU2Tx4wL4/VUPbDHWVQI4HzfosGpbV+XB0wcDMSXbMg//460mXVWlbpnQ
	1Q5XC74z102xN6CQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=eqfaQkaI;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pR2p0D03
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RUPMXWgUNiN3at0pJlLYTQObDvr0bhpEOH4M46yjlXg=;
	b=eqfaQkaIUaeJLj2vMTRIC4u1mcG1L9x0EqADCl03YmKDRynyHkigMmmkl5B9b64DpE+kSS
	oUycy2NLNPc6ZmUxW/WngQHJeSMKON2bbNHUCF4ZJU7CTEnc5/PuFgoiUknX/s9MTSXznm
	YKqNNrs+Ia56nxgmz0Szm1kJDhyQz0U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227469;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RUPMXWgUNiN3at0pJlLYTQObDvr0bhpEOH4M46yjlXg=;
	b=pR2p0D03FaSRWyMAzecX2rs8rv3nd0XWDmgnwz/54Z43+RnOjobstbR6cBr+3bkeJVYaq+
	dBqWmW41OhdLLkCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 851B61348F;
	Wed,  2 Dec 2026 16:04:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id m3wlF41BEGsKRgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:04:29 +0000
Date: Wed, 02 Dec 2026 17:04:28 +0100
Message-ID: <87ecbzwtwz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: broonie@kernel.org,
	tiwai@suse.com,
	perex@perex.cz,
	shuah@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/alsa: Check that dB scaled controls are named Volume
In-Reply-To: <20261130085414.1348615-1-sammiee5311@gmail.com>
References: <20261130085414.1348615-1-sammiee5311@gmail.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[8];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: DFF3F202E0

On Mon, 30 Nov 2026 09:54:14 +0100,
HyeongJun An wrote:
> 
> control-names.rst gives Volume as the function of a control that sets
> a gain, and new drivers keep naming such controls "... Gain" or
> similar. mixer-test only checks the Switch suffix, so it does not
> report them.
> 
> Fail the name test for a writeable integer control that has a dB scale
> but does not end in " Volume". Read-only controls such as meters are
> left alone.
> 
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
