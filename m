Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227864;
	b=Sxl2ejLjoDiLIPakOXHC3dd0o5Ll93dDrxNodeAowlkgADdC8NxT85Uj3GhPyG+OkVwR
	 j+eNq+75oRUIZc43eNY5M/srCffErVRGRQWFGYK10ZHnl70DveWyzshd38H+ltQQ8Pt98
	 mHB/I+ePzvLywmNsmX6918oFUnYPmg482+EwWVnbBK+XwuzXbcDcnixNsYkdSMKlq9StN
	 1kSGlLf7CRr2yQOS4Mg05xEuKnqxjUGayAmgOx5Lv5yC/5qwSBMF8PSJOZVEGydWkhANV
	 OWvemxktj0nIj4TIKMQvln7KsRJCO3kKcWRbtgoG7r+RdrJI5Ch6vW76ZeshZJgB1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227864;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=BjUeWKHW1zpmc2OpoOfm/F3WlWuXmWaAYq0Z1DzdcRaa7UYWo+c0s7zZ7UsWQ/OIwa9g
	 Tj9L5hOXBgRfjdn75Mks7EodG+ZTDWrIdv1jyUhC4/E0GUWKug+4lQXxzeowKqBoDlDJP
	 Ydy/FU3xE1m5n7sp/dclrX64cqIhiWNZWvb+Uh6R0U1HyZw8LYjtLbLUN9UW9azZx8dlL
	 CwTM/4vU7IdCr/2tC7aJGNZ3TJ7Vqhj7U36kc3BY88Q2KuqFxnrFfEACsDZK8K3ByJFQT
	 FzHJgkm5uq6D8N1ZEwmUqr4eHwWtM8fHGgyFwPpOaEv0LpFAZ/trDQ1FYAPXWfiit+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="t/wqqgwM";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8t9vcIxs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JeOO743K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TkafhMIY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DDE606A330;
	Wed,  2 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DDE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t/wqqgwM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8t9vcIxs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JeOO743K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TkafhMIY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5F3A220326;
	Wed,  2 Dec 2026 16:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227862; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=t/wqqgwM8TgZU5jPJoXS7lNx5n2E7kKUQccgsazl5SlbI7u+XRJCzOECAC+rVFiZfuKmqD
	OU5Ob8sjFqAxnTM6PPu1+x3T8NX4Ttpnl57iCZxJhNFsMwf+ZmNOpwe/uFi6sEv/HlN8fp
	LY1Daq33NtNIxymTB55Xr/nDtWhjCBI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227862;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=8t9vcIxsntCJvGZ8LVimEAeXL38qAFNVJs2OsiYW+s15vaIJUZh3TBjp5MXDhGt4OQT4ID
	f3F6/eACpY1wt1Aw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227861; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=JeOO743Kr7XQ58/xoT5Vm5xg3ekN0MVQ0BEhPA7GzbWpCO6Sqx7ZTG5A9Vaa/1qs8Kpt2/
	0rIHn6pLZmAIvyGKXs7syF9cMmjzO23hfIlYxeQdz+S6HW5MyXlXDjn0fqIfaD4eDHPRvF
	vwffE0J2Q7ZAG4FtiKz/Skoa0oWJKqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227861;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fn9QIu1l2VMpB78QiHyJ2X2MIlQ3VYPs164Wy3Ala/c=;
	b=TkafhMIYo4YWWZMNCIE8e6EK2VtBG+arsJKEYGWjkcqnOi2cpAW22e17ARoZEqxGkfOBRk
	xqrbogDP4UQ0w5Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E03D81348F;
	Wed,  2 Dec 2026 16:11:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /RFkLRRDEGvqTAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:11:00 +0000
Date: Wed, 02 Dec 2026 17:11:00 +0100
Message-ID: <877bhrwtm3.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
In-Reply-To: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
References: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Wed, 02 Dec 2026 14:55:12 +0100,
Sreeraj S Kurup wrote:
> 
> The shortname truncation check uses '>' instead of '>='.
> 
> When the source string length exactly matches the destination
> buffer size, strscpy() truncates the string, but the warning
> is not printed.
> 
> Use '>=' to correctly detect this truncation case.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
