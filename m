Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824042;
	b=S/ZOejOtCZxQUuFuP+yki18gj9ZpaJt8PsWD3Z5689Ur2qBt1tcGOClzlJ+yTTO5oI0x
	 2Ksb1ODMw54GHJW/MnW3MpxOdSbmlagw51bf6JLmgdtuP9xT7lTc81qwiR44dvSxoMwoy
	 x8YVCpC7pm9wob5KZCzWvkU1XSe3VBsJIOyhX+vq59odohbBVA0bZx6STH71m28n7YdRo
	 ZJknMwhPOLD6xMWT+ayPHafxnn4L58YlesZvZ3Eplz4yDzC0byoqUGaoSNhFGGNBQM13K
	 ME5b/lJ7VM7YxCDKjpm9nB7+YtOtRZ+fu8zqpBvRtQ/AXR8TBcBUMzkXqCxvcSY12tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824042;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 User-Agent:MIME-Version:Content-Type:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=ciQ+3NV+++dIPjx8wtw/Q4+EILIqS0Jz6DYfcb9RMVI=;
	b=fgz+phIX8mfSXyqw699T9qSAm+y4pD/doitYN6tcsIVnJB4tOb+eP2FuKDyz78b7BOwX
	 NEjNiYoaMKCM+9vGmX5sofdtCgVARqXMnCOdf8FG3CAF4vCi1HL+yMEK3nONKoYNOtaPx
	 Cl8r5IT4B+8LEhKRe5+twAOvBGIkPpQLeJB2a/HhARuTJqrj/lojZ3M0+QCgdRwW+bzDc
	 iIR1maaF5B+iuo89hUgQJK8+3ybuCIYgPVTAxpKJ7WXI3hMckI07W1D7PovQtnap8LcEt
	 YAzbOW/r0Sx/LpuKSSiWzSpKEzvWiK3cgyRYgg33QVwc2F7f7FjyfjgfkVkoCg3gfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eCsgIqb7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzz4uTFp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eCsgIqb7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzz4uTFp;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AED606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eCsgIqb7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzz4uTFp;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eCsgIqb7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzz4uTFp
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6C64621F3B;
	Wed,  9 Dec 2026 13:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824040; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=ciQ+3NV+++dIPjx8wtw/Q4+EILIqS0Jz6DYfcb9RMVI=;
	b=eCsgIqb7JJr5itlCI+7yNJ0PU8pqjmvKFegwKoUaTK6/tqoVmT9b1hI9oWlWTyic4JDFLu
	oMKchhEO69bWyioLaG1dkIGp7A6tNj5H5gPPUlUswjb2NmVh6Jo4YaE9L6wbi1lspOxxLQ
	Ia7OQA2CBpLD0pUsoGAdE1oO1mCcsiA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824040;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=ciQ+3NV+++dIPjx8wtw/Q4+EILIqS0Jz6DYfcb9RMVI=;
	b=Zzz4uTFpXbNJFJB57yM8WXpd/YezmjBtP5KnuPro402fgwMXaYiht+4bIKSlkJSX0F415B
	6u6A1cHU4hN2SbAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824040; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=ciQ+3NV+++dIPjx8wtw/Q4+EILIqS0Jz6DYfcb9RMVI=;
	b=eCsgIqb7JJr5itlCI+7yNJ0PU8pqjmvKFegwKoUaTK6/tqoVmT9b1hI9oWlWTyic4JDFLu
	oMKchhEO69bWyioLaG1dkIGp7A6tNj5H5gPPUlUswjb2NmVh6Jo4YaE9L6wbi1lspOxxLQ
	Ia7OQA2CBpLD0pUsoGAdE1oO1mCcsiA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824040;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=ciQ+3NV+++dIPjx8wtw/Q4+EILIqS0Jz6DYfcb9RMVI=;
	b=Zzz4uTFpXbNJFJB57yM8WXpd/YezmjBtP5KnuPro402fgwMXaYiht+4bIKSlkJSX0F415B
	6u6A1cHU4hN2SbAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 091B8134C6;
	Wed,  9 Dec 2026 13:47:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NllBM+dbGWvwEwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 13:47:19 +0000
Date: Wed, 09 Dec 2026 14:47:19 +0100
Message-ID: <87zeuea7mg.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>
Subject: 7.5 merge window and holidays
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
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

Hi,

I'm going to be off in this Christmas holidays a bit longer than
usual, from Dec 18 to Dec 27.  That is, a PR for 7.5-rc1 has to be
sent before the merge window is opened.

So, if anyone has materials that are targeted for 7.5, please submit
ASAP.

Also, Mark, could you prepare both 7.4 and 7.5 ASoC PRs earlier?

For 7.4, I can (and will) send a PR for 7.4-rc7 in this week.
If anything urgent is left, another PR can follow in the next week,
but the amount should be throttled.


thanks,

Takashi
