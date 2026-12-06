Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555043;
	b=Ns4pbTgQ5aMfRA4kW6+Sty79yVoXngPEYrHFefKnZiSHdU7tIvL88obADxpLen03M81L
	 4nkm4Gx9QO9Qr6Ke7RVLcQOkOowndCF2XNxVFYfmbSH3Xd/ae6CMouuFtIlzDnbgPz7FQ
	 jtuwFZssIhlqv+6UyNCK8Lcur85LVzn/H9d0k+QDMUGFX7nPGBkPaHDSnYJ6CGMoZZaMO
	 yigOEgQZyjwaN0h7ATFQWfQzCGAdbDS/JovTAvWVP9NHeuX6XA48RCWHYdj9nAGtq/Ieo
	 yS8GBFLS6CMonaDa8xxaev/4HY3jayePYBHomffSb2zZ41IwdaMXwg9/yBKLYOeEgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555043;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=jjKEYr2CO6s2pLrz1hCc7MeJd1NNFZENV/7cjNcs2MI=;
	b=3L9JHH7+eYIU0sLSa32WphoM3JPwS9uNjajQVXoeN1iNNb0hquhM+jimlOQi17xh9Mzf
	 Fy2H6nvmsViCWIfyQx+dizVDFVg9JZ1HinScf1XzzAcuJjx4qdRNLprvGNqySkb/jmR4x
	 ELcsDCFfuXD6tU1uVxN7ThYDRypRfZjmBjfChm34kMJ+nwxq+nptWgzJn2CN/hKdqNRTT
	 7q29kTJa0ujlE4KFlj9qzP7wwiLPkgPJnQvDbA3We4+w5nvkoWtf9Ky68wbnQIbACUN/h
	 ucGCNiPZKuN3stk/lZgRmnxrD29LVvF1adci+nJ4HyzG22nn18wpFWT+TnDkD5olufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="BH/DENGw";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="M/zvaEfq";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="bp/KDLZ6";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZtTqAP4j;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD522606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 11:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD522606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BH/DENGw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M/zvaEfq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bp/KDLZ6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZtTqAP4j
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DA2915C77C;
	Sun,  6 Dec 2026 11:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555040; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jjKEYr2CO6s2pLrz1hCc7MeJd1NNFZENV/7cjNcs2MI=;
	b=BH/DENGwl4/69TCvDQBe+f+Pro5fBFkilXf+bCP+qEq3wslg/+S3y2m7BRBIhSxmglGfZz
	viU64Cig83WSACGq5tnX7jc1i7EvD6LNCkd8NdpPbd66PhNpkVQDyBeaDayb59KUUxzNOZ
	yLffNJqj9m3bd6ZRF5y9LCo5vrxzcGI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555040;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jjKEYr2CO6s2pLrz1hCc7MeJd1NNFZENV/7cjNcs2MI=;
	b=M/zvaEfq7iWZs9RbPhWm/eYFE5ibAVzV212jufhcuXEW64NrmIhF0lpi2trIwaPQiRrTpn
	s9pVwkVSAAuVFZDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555039; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jjKEYr2CO6s2pLrz1hCc7MeJd1NNFZENV/7cjNcs2MI=;
	b=bp/KDLZ6P4r40+xcF1dL1mOeslOMYXsbVcC2BJffrkvGUaqRdjh8nFREI1a97bciU3Y7kB
	I0Mj5JAT655XyKqdLFoibhLT6n1kibxwcqa0pXxVCJmuZnK7FZxDj9A7PTXMBjzuSJOYer
	yW2uyqFrMn+wDrQ+p6KyYy8T6LHypgw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555039;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jjKEYr2CO6s2pLrz1hCc7MeJd1NNFZENV/7cjNcs2MI=;
	b=ZtTqAP4jY9wKuVxS90aiulaOQu1eWm9ZF4loLlVAgW7qokHI23KcbafLSZSURZb2mFWDZZ
	a4drWH4zm20uFdCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 737A113532;
	Sun,  6 Dec 2026 11:03:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7zMDFB9BFWsGegAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:03:59 +0000
Date: Sun, 06 Dec 2026 12:03:59 +0100
Message-ID: <87fqwasmao.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Daisuke Yamane <yamane07ynct@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ALSA: usb-audio: Fix Yamaha ZG02 capture
In-Reply-To: <20261206065652.51981-1-yamane07ynct@gmail.com>
References: <20261206065652.51981-1-yamane07ynct@gmail.com>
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
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Sun, 06 Dec 2026 07:56:50 +0100,
Daisuke Yamane wrote:
> 
> The Yamaha ZG02 prefixes each capture packet with an 8-byte header,
> which the driver copies as audio. Patch 2 skips it with pkt_offset_adj.
> Patch 1 is new in v2: it makes retire_capture_urb() take pkt_offset_adj
> off the byte count, so that a malformed packet cannot make the copy run
> past the URB buffer, as pointed out in the review of v1.
> 
> v1: https://lore.kernel.org/all/20261204133429.247377-1-yamane07ynct@gmail.com/
> 
> Daisuke Yamane (2):
>   ALSA: usb-audio: Don't read past the packet with pkt_offset_adj
>   ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream

Applied to for-next branch now.  Thanks.


Takashi
