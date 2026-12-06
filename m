Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555093;
	b=EYlh+imSJ1liK0cvvuiWZuZWwdJAAdkS8eFLOy56cIZfKqqavFn9whW9G87Ibib7YxIS
	 RQMiUq3AIlVxNb3qyUSWI6nluo6dCCsS9ByDOIwNd9/hkKM53c7AECEPJqFnAp3WokOak
	 Hv9YiGRpvR8gs6arA1H2KQkSeYwGoFyk3h9t0eRr0E4F32EBA1R+Qp5YCFhhmwGisvEFX
	 LDxg2rUYqLm+Cw5vXO1mP/5Zz183BoK/IsXgAebCF/y9cMAq/1laUqeNAghed+DbM4Njz
	 cwgkTNRCYGbfrQR7C88EBwrZmkYR+ap6rD2Gy5yaQZWaL3kXSQNe23RlW7qdIoyDq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555093;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=EUQDosEKonuuxknYph12wazcUnSYkt4aHt6xuE4I52Y=;
	b=t2ZhakrgZyGB+1eACJLvHLn6KHCl6cWzDrz9CAcE66bDQoR5gmSn4kG4xQh1Qs9lgkCC
	 EpyFdIY6s3XVy0Wx1q7TUZMCUtTAH0GEyV9TsnizZCRmb8Jz31oyoXav8QMGhTtDYQ38W
	 EfvvnBndKD65HJtPdNty2UiFe8f8OykOxbK+fU2NbaHSHngMNWJYo4y5x8iilkk7r/luV
	 iMBghYdJ+7Eg0fEmvX4RQrPoktVZxhYjHZmPl3rAO2GRUuoVQegx7of/sUHwJAU+mzDIc
	 3pLZohSHoW0dsVm9BYJe9WzToyY3H3koVECxFLM1Ys3cJiCXosOzvRv4YHOMqBDtswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t1IoxbTn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CD8rzeHi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FWNSfaSr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=L57OAY7S;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9962B606A31F;
	Sun,  6 Dec 2026 11:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9962B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=t1IoxbTn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CD8rzeHi;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FWNSfaSr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=L57OAY7S
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DD6963ED42;
	Sun,  6 Dec 2026 11:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555085; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EUQDosEKonuuxknYph12wazcUnSYkt4aHt6xuE4I52Y=;
	b=t1IoxbTndWQLJ9UVgr6Y63IScW2VG58zxr3vOJUS89tA6khTG6uQtDsKLEK0NNCrYDsbQe
	F19OJzO1FtYkThNzNwYCVKs18eUIc1xew0VSH0IQtGqRVRH/IQGMFB88WLPVGodQEHqHoe
	sw1vAZwW+o4+TI7m8wZ09TAXJkHBfBk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555085;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EUQDosEKonuuxknYph12wazcUnSYkt4aHt6xuE4I52Y=;
	b=CD8rzeHiOfOAaoiG38YNi4UHNpgjItHbhP9Qyqu+Bj/tDQnULwXM3Cv6n0H4BwQEtRJjD2
	2DrlQabne15xTYCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555084; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EUQDosEKonuuxknYph12wazcUnSYkt4aHt6xuE4I52Y=;
	b=FWNSfaSrXAxb2FrzTnOTsLRlEAB+giC28yz1BIyEhFauRbmnremHBlINMEWOBdC4lcOXZC
	vtnWLgMu74jJq9VIUSxxGHu6ZSbDrb6ZZjru3ucOHB7NqORoN3iRNJjOi6JXmEzUZOUrp7
	rirS59+qHxPc1fEXOtaJVeeC1G2H2cY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555084;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EUQDosEKonuuxknYph12wazcUnSYkt4aHt6xuE4I52Y=;
	b=L57OAY7SlPW7P2u8Xu9y7v8znYGO5hm2wkA+z3nQVOsAt5+qXm6X85JKdWz7U0fNrvwkaU
	GQLWhiaDSK8Z9lBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 95B8D1352B;
	Sun,  6 Dec 2026 11:04:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cBOOG0xBFWvaegAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:04:44 +0000
Date: Sun, 06 Dec 2026 12:04:44 +0100
Message-ID: <87ecbusm9f.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda: Use readl() to read PPCTL register
In-Reply-To: <20261206103549.3322-1-sreekuttan2156239@gmail.com>
References: <20261206101500.2818-1-sreekuttan2156239@gmail.com>
	<20261206103549.3322-1-sreekuttan2156239@gmail.com>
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Sun, 06 Dec 2026 11:35:49 +0100,
Sreeraj S Kurup wrote:
> 
> The PPCTL register is a 32-bit register, but
> snd_hdac_ext_stream_decouple_locked() currently uses readw()
> to read it.
> 
> This reads only the lower 16 bits of the register. As a
> result, PROCEN bits above bit 15 cannot be detected, causing
> the function to incorrectly determine the stream decoupling
> state on hardware that implements these bits.
> 
> Use readl() instead of readw() to read the full 32-bit
> PPCTL register. This allows the function to correctly check
> all implemented PROCEN bits across supported hardware
> generations.
> 
> Fixes: 09a8bf812c66 ("ALSA: hda: check stream decoupled register state")
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.


thanks,

Takashi
