Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111468;
	b=HhXudZt+an5X7LLKZyqJ8E4CUBXV1UXGGd4T24gRovJo6QRBSBt6BLh/1Ar/CxoWZUQX
	 0O5EXG1qKcL2mxUlAi2ljV/wmny9BHjH0l5fEedwCmvSqBKDyzYEjLuuxJ50/mHnx5QRn
	 7yc/+oh/Ai5vXoedtpczvlnF/CRoKtRgxdk1YfIVObNifQxSmtBwyKxZv8hcpeB+JvYKb
	 qbI9ywRGNKdwB4mk60GuSS5lf6X1mAfXdJKqj58rDHgDW/j89SmeIad5a0nNlJxzLa8bE
	 htXEZaZvpO9h1xJdXtHmXLxNRi9C70CFr74zFYqHVFSuNylXvrmwiMiK8cpQazZdEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111468;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=OIbyOIIg14XAXxVOGdMarZxMaVtPi1A3NzXWr4kkYZ8=;
	b=L35zyfODpiLd7MUVvzdymRiNs5V4UcbRxEcXY/uVEZXCmu4L0tu+mJDroBMwwFxXTq7H
	 e6LohAbJisZDoeB+t7w1E1WoB6kwr9aIoG9UAsllWiI1zhaQH6cghyC8fvRNvFfod4atc
	 5rczyeViEn3rwMwDjtj1zDRvdIK9fx5z71wd2bIfxcLG6lTch8WbFGHaUz0TWMJO/c24/
	 ueotrbYST9oMQmUoM8iY8FaW2Ap9zY/SKwrWTmfXnl8E3vOVfG3WvbU1y1b9Wsw49Vfcr
	 C2yKy3TxbwOaqYsbRN/GpU55vR7zczgVLsCmFKLH0YJSbMAL00qOxAy8D12msPe8/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eLggFFRR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6giH8LdA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eLggFFRR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6giH8LdA;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA39606A31A;
	Tue,  1 Dec 2026 07:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eLggFFRR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6giH8LdA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eLggFFRR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6giH8LdA
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C85941F78A;
	Tue,  1 Dec 2026 07:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111465; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OIbyOIIg14XAXxVOGdMarZxMaVtPi1A3NzXWr4kkYZ8=;
	b=eLggFFRRLKij3fG/UnafLsJ7yQ/AGxrr17wl2jhQb7IyepUVI1CrzCCl0qGjZQ/R0PwSQU
	chco7cH/p6VYMcPmbpiLcOGqwkaZmXvxdxAuQUmO0e6bg0UoblLtDyLvcDBmWYpxebmI49
	2zN3MyqRcmzWhgxIXn7CXt9B7NpaeQQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111465;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OIbyOIIg14XAXxVOGdMarZxMaVtPi1A3NzXWr4kkYZ8=;
	b=6giH8LdATn6dSQmCgoeptptdEdAUmo+w2XI4VUb7cTmk/l1CIw0xvgYfRXBFyfOK+wsL8r
	VwoERdM8BG6+2rAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111465; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OIbyOIIg14XAXxVOGdMarZxMaVtPi1A3NzXWr4kkYZ8=;
	b=eLggFFRRLKij3fG/UnafLsJ7yQ/AGxrr17wl2jhQb7IyepUVI1CrzCCl0qGjZQ/R0PwSQU
	chco7cH/p6VYMcPmbpiLcOGqwkaZmXvxdxAuQUmO0e6bg0UoblLtDyLvcDBmWYpxebmI49
	2zN3MyqRcmzWhgxIXn7CXt9B7NpaeQQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111465;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OIbyOIIg14XAXxVOGdMarZxMaVtPi1A3NzXWr4kkYZ8=;
	b=6giH8LdATn6dSQmCgoeptptdEdAUmo+w2XI4VUb7cTmk/l1CIw0xvgYfRXBFyfOK+wsL8r
	VwoERdM8BG6+2rAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 661A5134E9;
	Tue,  1 Dec 2026 07:51:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id q4CAD2l8DmtALAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:51:05 +0000
Date: Tue, 01 Dec 2026 08:51:04 +0100
Message-ID: <87cxrl1lsn.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: prashant.aithal@gmail.com
Cc: tiwai@suse.com,
	perex@perex.cz,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	ivan.orlov0322@gmail.com,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] Documentation: sound: fix "binded" typo in utimers.rst
In-Reply-To: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
References: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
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
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,lwn.net,linuxfoundation.org,infradead.org,gmail.com,vger.kernel.org];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 30 Nov 2026 01:17:11 +0100,
prashant.aithal@gmail.com wrote:
> 
> The past tense of "bind" is "bound". Fix the typo in the
> userspace-driven timers documentation.
> 
> Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>
> ---
>  Documentation/sound/utimers.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
> index ec21567d3..c9280e972 100644
> --- a/Documentation/sound/utimers.rst
> +++ b/Documentation/sound/utimers.rst
> @@ -79,7 +79,7 @@ So, the example code for creating and triggering the
> timer would be:
> 
>      /*
>       * Now we want to trigger the timer. Callbacks of all of the
> -     * timer instances binded to this timer will be executed after
> +     * timer instances bound to this timer will be executed after
>       * this call.
>       */
>      ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
> -- 
> 2.43.0

The patch can't be applied cleanly as a line wrongly folded.
Please resubmit.


thanks,

Takashi
