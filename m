Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827705;
	b=uyJYzwFOcUNEOuXTr1Et1Oo1P4+FsmYuFWWgoyLRwweyW3lpXmdQWrQjJl1rRktc8Hrf
	 z0TEF7jwAS+jLgR8yZqOJFP8gudZBSpjsN0yU2Vl2KJqwF3HG6zbs+2g1mOtaHoq9/jm8
	 H71GitR7Ap+KlpkG0gm9rIVK6tzmy3fBQYByjj3ZA1biMr09noRu0KgfZurbH7mkTfYoF
	 gF2zK9IuuBvSR12Gkisr7+ncrHd2MkqgSwTC/2ZjjX8Ejqpo0zMvjDPxfwmqBRHTB2SYw
	 4Y/S3XR38ifBvwipefWnbk3ndqnyOMcRvPhMWj2pEB1saqTx+J5qbeUnW9OitkDHQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827705;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=v/EieJ28wE9X187Xb5xJGdR+u1d9w1gaSMvgOC9/adw=;
	b=uWtxOlRnrpK3dKFogCKVCpMZqfr0G3wnPnhvm5bStcbigvmy2rVY/BNC7qSc6Ko1e/b6
	 /lNFb0BxP1KewH3GBvxrKVPRXJTO9XBFeyJFiUagBX4OpyZ5/K5OpMb/u1NxBZj2o3V3S
	 QOpuF0tesxRImBEw4ZwqcqCaGR9wxnuoGAYW421e/726zG4KYN7YQc3iJ6CHw5DsY0mCO
	 7jBuojSUpKw33fEgN3oQD4o+df4PPQp5ex9HmwXbKKQblD0sGNEzh5+USS/ShJkv3W1F4
	 uZ3eZzzv4MNm1Uv0iM6UVAKsXWED8vbbe3jNBDyCux8lkeZ5nS8IBC9xkp9R3tyig5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L1RD0hCV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuBgBxDQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L1RD0hCV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuBgBxDQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE4B606A31D;
	Wed,  9 Dec 2026 14:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L1RD0hCV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuBgBxDQ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=L1RD0hCV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KuBgBxDQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2ADB2222AC;
	Wed,  9 Dec 2026 14:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827698; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v/EieJ28wE9X187Xb5xJGdR+u1d9w1gaSMvgOC9/adw=;
	b=L1RD0hCVFE4Fe3Mz5zwpeyAJPsYRkOtOCXm8LtojLa8IxNSRVP1xz4aemY/mqIAwFGbXV0
	E/OuRjjwU6VLoSRgSiycD6lLeEZl/NkAw+ozYLG/j3i3DPm4S+YeuNvW4Uq+AL2hCqcJqj
	PjBf95bDBPOCp0CUF/uhjIdoGNK+bb0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827698;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v/EieJ28wE9X187Xb5xJGdR+u1d9w1gaSMvgOC9/adw=;
	b=KuBgBxDQ5fdFiL/1yx8IPqpa9z3AVy3KpQsBVpSQ7AiRDTsRIGBR7wMqh4rPMy/JUU0vpe
	S3HhE31cSHBxhqDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827698; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v/EieJ28wE9X187Xb5xJGdR+u1d9w1gaSMvgOC9/adw=;
	b=L1RD0hCVFE4Fe3Mz5zwpeyAJPsYRkOtOCXm8LtojLa8IxNSRVP1xz4aemY/mqIAwFGbXV0
	E/OuRjjwU6VLoSRgSiycD6lLeEZl/NkAw+ozYLG/j3i3DPm4S+YeuNvW4Uq+AL2hCqcJqj
	PjBf95bDBPOCp0CUF/uhjIdoGNK+bb0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827698;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v/EieJ28wE9X187Xb5xJGdR+u1d9w1gaSMvgOC9/adw=;
	b=KuBgBxDQ5fdFiL/1yx8IPqpa9z3AVy3KpQsBVpSQ7AiRDTsRIGBR7wMqh4rPMy/JUU0vpe
	S3HhE31cSHBxhqDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A4060134AB;
	Wed,  9 Dec 2026 14:48:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uZVXHjFqGWvWVAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 14:48:17 +0000
Date: Wed, 09 Dec 2026 15:48:17 +0100
Message-ID: <87qzfqa4su.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,	Randy Dunlap
 <rdunlap@infradead.org>,	Hemanth Selam <hemanth.selam@gmail.com>,	Takashi
 Iwai <tiwai@suse.de>,	=?ISO-8859-1?Q?=22Uwe_Kleine-K=F6nig_=28The_Capable?=
 =?ISO-8859-1?Q?_Hub=29=22?= <u.kleine-koenig@baylibre.com>,	Runyu Xiao
 <runyu.xiao@seu.edu.cn>,	Evgenii Burenchev <evg28bur@yandex.ru>,
	linux-sound@vger.kernel.org,	linux-doc@vger.kernel.org,	Jaroslav Kysela
 <perex@perex.cz>,	Takashi Iwai <tiwai@suse.com>,	Jonathan Corbet
 <corbet@lwn.net>
Subject: Re: [PATCH] ALSA: remove dummy module parameters for compatibility with ancient drivers
In-Reply-To: <20261209053230.41867-1-enelsonmoore@gmail.com>
References: <20261209053230.41867-1-enelsonmoore@gmail.com>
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,yandex.ru];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[linuxfoundation.org,infradead.org,gmail.com,suse.de,baylibre.com,seu.edu.cn,yandex.ru,vger.kernel.org,perex.cz,suse.com,lwn.net];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Wed, 09 Dec 2026 06:32:05 +0100,
Ethan Nelson-Moore wrote:
> 
> Several ALSA drivers have module parameters "enable" and/or "joystick"
> which have no effect. They appear to be intended for backward
> compatibility with other ancient sound drivers that provide these
> parameters. Such a use case has not been relevant for decades, and
> having the parameters present but nonfunctional is confusing. Remove
> them. (They were commented out in opti92x-ad1848; remove them there
> anyway.)
> 
> Also adjust a related section in
> Documentation/sound/alsa-configuration.rst and fix its grammar.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Applied to for-next branch now.  Thanks.


Takashi
