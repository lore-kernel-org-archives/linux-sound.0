Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112117;
	b=U+noPO7KSX0pcmC1HsJ9wW0XtvNdj7HxVdTteeAqohmjtudB4WIkcfEnBP7ZNCAXHgPZ
	 aQQt7eMSfsbeOc/DM8L9lZJ0yL0UM/hXBoIRu058rbnpvNvAd4W0PmFwhatbTcInxjfWG
	 zC5py5r4M23KJCehq0GDDNaeETNKiT96st78At03ZAnhtpFe/X/RfDdpivGlKUrNAwGRt
	 AN8h4ExXzQxP7xxkRV/7iO2BsniFa6rxGJAPiQApIY8iMgUncOC8hjNGLBqI03EGZr9Ar
	 gl/5UqVFc2e1IEByw/GbE3gp2c8/yvLdSJXOHxnTkYDN0c6Sxml6+GnxNTmQ2JkSI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112117;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=ZWXlZK8T8uoSk2thdSKQR4+zi23OKjvMQCfeCaksfcs=;
	b=ZQq/ObDj5rno1QkGIc/rAGhNAAolS9LxfUs6L4vnPZN3ai19nsdJf4kqf7iZOekdVHk1
	 P1SaFX3tYefn+sBAnK51LAbnpqb5VAx4Q8+8uNBWYR7IhNGVxBx7dM0DikNojoB8/3M8C
	 QIYJgbE4CbQl73DWQslZLcncmDz6dKjW0P/XDofm5jX9c79ddSNjzUDfPNYAs884+nm48
	 Mpydem2xYMccb8ts9YkQ8FH1JWM53QMKDXWFdABgtC3qz4LJNOeEcPZjtHqbPUKDtHkNH
	 FD7mj8oNtnWjT/xsoqtncQ7jQUGDYlDvCpRlQHUtTetyt3goWFTxfv5QWjnKfhXI9Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gaxqUizO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i+q9ZRY6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gaxqUizO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i+q9ZRY6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A26606A31A;
	Tue,  1 Dec 2026 08:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gaxqUizO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i+q9ZRY6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gaxqUizO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=i+q9ZRY6
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4AA171F7C2;
	Tue,  1 Dec 2026 08:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112115; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZWXlZK8T8uoSk2thdSKQR4+zi23OKjvMQCfeCaksfcs=;
	b=gaxqUizO+7qXviiDRLWdswTm98BpqG8Hg1vHi8XvYbLe/vLXp4beTfvrIfKktZgOhvlbG7
	ZXdikByLB7BnzQtDIIBZuiIAufqT2eKHy8V9BS30+1/gp0OrE1Q8eoi52Cq5h4BndSfHGb
	s/uFiw9cX4xWwcY3nk7xcxE1krZBZ6A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112115;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZWXlZK8T8uoSk2thdSKQR4+zi23OKjvMQCfeCaksfcs=;
	b=i+q9ZRY6pk9M0kkkXUbs+elf6jDMKqyHhKCHjD/FDcnUyIsuzIpvTmc2ss3YlaL14Tq+x2
	dYFlwBq7Wx1uSiDg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=gaxqUizO;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=i+q9ZRY6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112115; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZWXlZK8T8uoSk2thdSKQR4+zi23OKjvMQCfeCaksfcs=;
	b=gaxqUizO+7qXviiDRLWdswTm98BpqG8Hg1vHi8XvYbLe/vLXp4beTfvrIfKktZgOhvlbG7
	ZXdikByLB7BnzQtDIIBZuiIAufqT2eKHy8V9BS30+1/gp0OrE1Q8eoi52Cq5h4BndSfHGb
	s/uFiw9cX4xWwcY3nk7xcxE1krZBZ6A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112115;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZWXlZK8T8uoSk2thdSKQR4+zi23OKjvMQCfeCaksfcs=;
	b=i+q9ZRY6pk9M0kkkXUbs+elf6jDMKqyHhKCHjD/FDcnUyIsuzIpvTmc2ss3YlaL14Tq+x2
	dYFlwBq7Wx1uSiDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F3A82134E9;
	Tue,  1 Dec 2026 08:01:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NjdIMvJ+DmtfNwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 08:01:54 +0000
Date: Tue, 01 Dec 2026 09:01:54 +0100
Message-ID: <87y0a9zax9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: vmaster: Retry follower initialization on failure
In-Reply-To: <20261126072220.4496-1-sreekuttan2156239@gmail.com>
References: <20261126072220.4496-1-sreekuttan2156239@gmail.com>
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
X-Rspamd-Queue-Id: 4AA171F7C2
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Thu, 26 Nov 2026 08:22:20 +0100,
Sreeraj S Kurup wrote:
> 
> Reset the follower count when the initial follower update
> fails.
> 
> This allows follower initialization to be retried on the
> next access.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
