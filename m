Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153468;
	b=RsBVFjZm9avIJxCKueF3qpztfOcWtjhX/IcgHb6ohKdPjrdWzJpln5Nic38+jFIoFK1P
	 9QjVjScUvUVRcZYBSAMMGcY0KxjefhuCOqaC2kQurPYGRaUFlYzLyQvZPSsjClLN16EZn
	 IChjVbxveuK7fJ93KlDkJgESRlzonhWYNCrXgA8P9t9E2qDAMGOx1n6vrgFw4bsrEhNQf
	 Dz9kHFHPSSnj9Yeu2hWNWFaNsnaQaTPVML6NmOhBM3Vn4rP8rAszJ8AiCXgyP2hObq5N2
	 0RICOMFD3Wy5zlUf0qFBi68qzPZx2+gk++tSzXVfA29POOaPXGbY5g+TdoonJv2gOQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153468;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=+FepM/ndYGGW6gyApPn9zw1Qf2xeN4WZtH5U5ub6H7c=;
	b=shFa3ZmEAOXRZDcGqjp0vE1kybhsJgrWj2NaVAV4vOeTUvBEJbmIcPDP4TtRmYz+AMqp
	 46VcYUQgarh1/2CU/10nkSEgwb0ttGoS3lYTzCXKEUIxjzOypXz1wZP2QIjrTdyZFQgbv
	 YWRYiDoFVRnJi8ETPQxTSt5VyME7WLsrDf+PFJTZzfEUHjvHvOsgeK6i0g/1wDgv0CRfh
	 2XcEeMKp59xCiCdWsOC6WC0YlShuNLvO8zgcYZuDHfN9CsCME59t2HgL89E6U56gVuh1q
	 LAVAsMEFDvpKW3BtZzAsH07CSmQzMNURTQ2bWrqAcrPAt61RsP2KpE1baJTo8AtuVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUf+Q4rc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nBgC66PS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUf+Q4rc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nBgC66PS;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF00E606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 09:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF00E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUf+Q4rc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nBgC66PS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUf+Q4rc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nBgC66PS
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E2D5E2206A;
	Sun, 13 Dec 2026 09:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797153463; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+FepM/ndYGGW6gyApPn9zw1Qf2xeN4WZtH5U5ub6H7c=;
	b=FUf+Q4rcU+omh3Ccus0lSLd+KJh6LLgKwc0/Nx1az6MZr9CD1bHm5Pgl9d9sffHk7Gge+r
	jsVnCmxTlFcD7sBKpRHN1l4+P14OIKv9xlL+Nd/Lnp/RBEUSMZ9rjEX67ouW8rbI8uixOX
	VNUEt37uiwA66n5+Z+kowV+DzB5xEC0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797153463;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+FepM/ndYGGW6gyApPn9zw1Qf2xeN4WZtH5U5ub6H7c=;
	b=nBgC66PSTIT1xGr7oFFTEftHwkNq/uqBD6N9b8xyNWziPFYiSsnf7kwODav7YeMyuPl8Jr
	p6KtCmOeoxcyysAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=FUf+Q4rc;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=nBgC66PS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797153463; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+FepM/ndYGGW6gyApPn9zw1Qf2xeN4WZtH5U5ub6H7c=;
	b=FUf+Q4rcU+omh3Ccus0lSLd+KJh6LLgKwc0/Nx1az6MZr9CD1bHm5Pgl9d9sffHk7Gge+r
	jsVnCmxTlFcD7sBKpRHN1l4+P14OIKv9xlL+Nd/Lnp/RBEUSMZ9rjEX67ouW8rbI8uixOX
	VNUEt37uiwA66n5+Z+kowV+DzB5xEC0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797153463;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+FepM/ndYGGW6gyApPn9zw1Qf2xeN4WZtH5U5ub6H7c=;
	b=nBgC66PSTIT1xGr7oFFTEftHwkNq/uqBD6N9b8xyNWziPFYiSsnf7kwODav7YeMyuPl8Jr
	p6KtCmOeoxcyysAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 67F0113326;
	Sun, 13 Dec 2026 09:17:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RNp/EbdiHms7BQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 13 Dec 2026 09:17:43 +0000
Date: Sun, 13 Dec 2026 10:17:43 +0100
Message-ID: <87v74xv8so.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?ISO-8859-1?Q?=C9tienne?= Robert <etiennerobert33@gmail.com>
Cc: "Takashi Iwai" <tiwai@suse.de>,
	<perex@perex.cz>,
	<tiwai@suse.com>,
	<linux-sound@vger.kernel.org>,
	<mrwillporter@gmail.com>,
	<arc@gmx.li>,
	<cryolitia.pukngae@linux.dev>
Subject: Re: [PATCH v2] ALSA: usb-audio: Add fixed input gain range for Audient iD14 MkII
In-Reply-To: <18f0c4f9a8753465.ffb52ae859519653.3c018f49249eb087@tower>
References: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
	<87se02x4m9.wl-tiwai@suse.de>
	<18f075eba4372f8a.cb893ad4395804cf.8525fa31046f8905@tower>
	<87o6aqwv64.wl-tiwai@suse.de>
	<18f0c4f9a8753465.ffb52ae859519653.3c018f49249eb087@tower>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E2D5E2206A
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,gmx.li];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,suse.com,vger.kernel.org,gmail.com,gmx.li,linux.dev];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.51

On Sun, 13 Dec 2026 10:07:07 +0100,
Étienne Robert wrote:
> 
> On Sat, 12 Dec 2026 13:16:51 +0100, Takashi Iwai wrote:
> > OK, even if so, the place to hook should be volume_control_quirk(), I
> > guess.  And there is an ongoing work to generalize this kind of mixer
> > volume quirk, too:
> >   https://lore.kernel.org/20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev
> 
> volume_control_quirks() isn't reached for this control: GET RANGE stalls,
> get_ctl_range() returns -EAGAIN, and get_min_max_with_quirks() returns
> before the quirks run. Since cval->initialized stays 0, the next info
> call retries the query and resets the range again.

Hm, so it'd be an entry with the fixed entries.

> I'm happy to rework it on top of that series once it lands. Should the
> range then come from its table, with the RANGE query skipped for
> matching controls?

Yes, that makes sense.


thanks,

Takashi
