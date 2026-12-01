Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111241;
	b=jNfRLWZoqgoJdQJrzSKBf3rm+Gg7kqdKpogzhlhD5loP9ZrGStrJcb7ttZm0kcwTc1/h
	 gYnV2b5pEuIZs2AbW3I0BrqFVVXfawMwW7/7d09/YlDoUs7naS14SLh0uErMhzYEcE4Ku
	 b4Wsoari5fwX2RqIdCDYHXLyPKHOq7UjxzG1mArXCqp13YNhtM07FyJmAvXGqM9uul0xL
	 UCbG6vIKJaiFG4yXgI0aNgm9lc/3i8M1sG8KybbkV5ojGb6tjWkp5TUroNVPkBdQLjbsU
	 3CPhZrmpAPEU51HZEs654ssWf8lKuOVeWTZtmhhf8ZhbPp9ZUTo1zNJLJHkfhqnFgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111241;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=P2uyUu2wqSVlqJ/xLp9BmYYUZAbGQofs5AmB81GJY6CZjDzNHg2uLph2y59fdcTCWH/S
	 rRkaDQDXLyeQI6JxoWCgP3y5DPLtP/1x79hc6a2cz61JOD9Rd7ehJlJISKrdPXSEu6vUf
	 y+I+wKXayYqoLUMNF5qVnbj0/+csZT+xlt/ur7oltAQt3FxYdJLc4AOUCOW39uVcF2nv+
	 UyZ59ghDbJt21C2Etwr75MJIDW22ebDqPggps5wEUxRop3EbfcQztN1zbjH4eKa6h78Ko
	 u8F/NdZXx79q8dAo31Swrj3tkbs22iOz/3cBbbhtO+DYA3mvk0WXgWjrjP6d9LzIE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="YA5q4L/t";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h27gle4X;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ILZfJkZu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hamhl3VP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88038606A320;
	Tue,  1 Dec 2026 07:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88038606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YA5q4L/t;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h27gle4X;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ILZfJkZu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hamhl3VP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80A2F22399;
	Tue,  1 Dec 2026 07:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111238; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=YA5q4L/tPUodg9M1qd3ud00COxQ8XYHbSrJFReWpFFF0L15IHskXJrcVb6NH0iJaYH1qki
	joNDFVcOU7uZ5k75LCwZuiwAhtKAzYnqSEqIFa8YmpcAHF8y8/ZV3ffiWM4pyoyRLTsXn3
	Quop1oEzLjAVAcztEDm4o8nWvpYZf8Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111238;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=h27gle4XMNWGsfSCIq3e7PmPntojyEqmwSz+WeX786kv4SpdmwfR47Rm8HubNFzXnz3Oq8
	4xkn6y935mTmhNDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=ILZfJkZuFyoHQxmgSp7mlJ8eZ8td5g1EiXRYGj8RDT3UXpyaKlANbRtaSqVWelNZnFOmmb
	cwjq98y9CK1mBdQ0DdDc+v2oonGeOPnTo3eBdivPuNDMz4Xo/uVe/T6O0AKcF1yZl9UXBN
	CN0qdMtlz7ZCIeUBW8ubjVGaxd/Bg/8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=Hamhl3VPdhlDDbCCAd9HhrcgsQ6LNrrBIXTUDQK/4HcVUI001o1wrbmTm5oACBoJaGoflX
	nZaKR05LGB6RGBAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0ED11133F6;
	Tue,  1 Dec 2026 07:47:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id q4GQNIR7Dmt6KAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:47:17 +0000
Date: Tue, 01 Dec 2026 08:47:16 +0100
Message-ID: <87h5gx1lyz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: tiwai@suse.de,
	perex@perex.cz,
	johannes@sipsolutions.net,
	linuxppc-dev@lists.ozlabs.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
In-Reply-To: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
References: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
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
X-Spamd-Result: default: False [-16.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -16.30
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 30 Nov 2026 13:34:45 +0100,
Sreeraj S Kurup wrote:
> 
> aoa_snd_device_new() returns -ENOMEM when aoa_get_card()
> returns NULL.
> 
> This is misleading because the failure indicates that no ALSA
> card is available, not that memory allocation failed.
> 
> Return -ENODEV instead to report the missing device correctly.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
