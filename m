Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009195;
	b=YybMZHlEi18hMycMSvZ72x7fhkARdrfnsGTu98fi2KsMmaC4h2gD90joshiBE57yFVjr
	 IOmbEeUym4bvdGlaTrR5172PP2URXJMc4xFCLkmVoQoONeVGs1q89d/qkpre2x+sMo4UI
	 NGY+ojG6oqYX6Jwxc9Po/poQCdjT6wcB6T10Xuol30jxv0+dapzv4qmlbmQE6Zw5vNyX3
	 x2z1ItRt+XgkyLhswd+X75SK+0HfF2QjEw2SEdGc4mvB2T7/3qEdos1QR3leKbbeOl8Nl
	 NpZxWemh2y0QaFdbSTja10ZoJ3m/tbW88cskJ5B2tgn5GXhMayWAmHvpxliKekjaKSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009195;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=+mS6KR5U+iPsazm2/ZRWIlURJ2UI8koYdnjqpv2RTcQ=;
	b=XgI/+2gcCuH6fGIFLsdCi0Ek5vzXOEkM864MTDysfalmRZApQVVdJlO68aJJ40oNS4FO
	 rhjvM6tMTgJEk8Utzi+h+JudZOhvI3jvdvgDFpcrSHN/pNGIN5zTHxE3LjWXYB8pH1YqL
	 YUVdHXpWEe0moq1PawEvHFAcNiYzYQ+56PX74yjqoUe76xk5DKtyNrilFwDFfc2x4rrbY
	 KkAZxiwMzn54Cl8vku6rRicINFr3TEKSkO02M0lZI0AUgXXJgiiEARuYz80+d5EL7LKZA
	 aNO+EJgtMihNUYXOHZhncXeOm4PhZCRwHYrxS6pkzLOm50IHx4y0mIoZHSTqxW/mmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZfWw2RZq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l+bpKssy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X+bsfB7f;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qLpED+hM;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2D8606A687
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 17:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2D8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZfWw2RZq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l+bpKssy;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X+bsfB7f;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qLpED+hM
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1DACB21E0C;
	Fri, 11 Dec 2026 17:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009184; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mS6KR5U+iPsazm2/ZRWIlURJ2UI8koYdnjqpv2RTcQ=;
	b=ZfWw2RZqYvJWSKlw2se50risTEUnkdqn19jBDxQAoHcq0/weET47Ltpvu/8BezHvcKTWTu
	qeaczaR2wfouHqSJbKU8lTUZPDKMYj6raFhAeHAHHwWPSfM/UuEKX3r2ZxhtXlpedLWHKW
	ooWNX9zymGcQEJIc8dIdR6pPQy0QtfI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009184;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mS6KR5U+iPsazm2/ZRWIlURJ2UI8koYdnjqpv2RTcQ=;
	b=l+bpKssyy5gzKrKh8FsDjAjZLFneDHOaIpWWsepTm8WZD58cQa4nhJz9RB7KT5AlfyD8+O
	AWAvXI15CmKB4PCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009183; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mS6KR5U+iPsazm2/ZRWIlURJ2UI8koYdnjqpv2RTcQ=;
	b=X+bsfB7fZl3W/kxr0kYFofb0ANHspotSh1Stv/nrFBB8/Y7yUBfRVQQlnp5Bg4vGQHezFY
	81BUK/76Ic33YP6aDfhbTQf58juFFWIziP9C85nC5YYddtVak9geh/232sezs9xyeIi9Bq
	eGQydIs9EWXTVabJ2mocFJPng/PMuxU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009183;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mS6KR5U+iPsazm2/ZRWIlURJ2UI8koYdnjqpv2RTcQ=;
	b=qLpED+hMIB6LkQjz92XlKze2otuWmpr9J9hz26b3T1PKXq7Y/wWQOwO/eHRWgUPIITDzS7
	otffOTycnbl8LkBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A644F13316;
	Fri, 11 Dec 2026 17:13:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 5tECHh4vHGvIZgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 17:13:02 +0000
Date: Fri, 11 Dec 2026 18:13:02 +0100
Message-ID: <878q1vyc4h.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: tiwai@suse.com,
	broonie@kernel.org,
	perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests: ALSA: Count utimer ticks without an async handler
In-Reply-To: <20261211095836.3214937-1-sammiee5311@gmail.com>
References: <20261211095836.3214937-1-sammiee5311@gmail.com>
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
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,kernel.org,perex.cz,gmail.com,vger.kernel.org];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Flag: NO
X-Spam-Level: 

On Fri, 11 Dec 2026 10:58:36 +0100,
HyeongJun An wrote:
> 
> The utimer test fails with alsa-lib 1.2.13 to 1.2.16.1:
> 
>   global-timer: async.c:167: snd_async_del_handler: Assertion `0' failed.
> 
> The global-timer helper counts the ticks in an async handler. Since
> alsa-lib 1.2.13, snd_async_del_handler() reaches a switch that has no
> case for a timer handler, and it hits assert(0). The helper calls it
> through snd_timer_close(), so it aborts before it prints the tick count,
> and the test sees 0 ticks. The alsa-lib fix came from a report of this
> test failing on Ubuntu 26.04, which has 1.2.15.3. It is in alsa-lib git
> but not in any release yet.
> 
> Read the ticks with poll() and snd_timer_read() instead. The helper then
> does not depend on the alsa-lib async code, and it no longer spins on
> the CPU while it waits.
> 
> Link: https://github.com/alsa-project/alsa-lib/pull/525
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
