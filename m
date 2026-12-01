Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127327;
	b=NAzZteeprWFK39tcDn7u2lVVqb4BjrkeIUkX/k1qh9UP9mQ0n3XGlXo6vQ4BF0zrsTX0
	 XlPgM2AS023nC7NZ9QMLRgQSK1VY/i9A6xbHv+GF+xTdvR59SiY4L5qvycYny7KqJy5yL
	 b8vzhP9FB/vzokZTiJ+P50dOhAAYR5Xs4qtpuCUhEfGHFtVRM5sDcU9d1BBMZMD0XJGb2
	 IIY1Y32bLEaJaXpbkuHbIYjhR5F6KE5abDgR9O25yAmCdPTCX4HF0ERc3OL/lULPAcn9V
	 rMQMXIKE83Jk5rNIB739YIq3yrcemY+mcWGpVhgsQ+mOlFJgWDumB3mxpkT3zAAM21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127327;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=xvzaKzQCkFnTpmZXRl4qeE/P2wydk1NlyEcBLXADxUw=;
	b=BNDcTuvolSIP/vgyUaTyMWQJqMd+Vguw/O9+alS7kWxSukiizGFFkIbqOKlgmcmbzVtz
	 yGQEZVE7YUk/EPE+Zv0T5lqGXIkdenc11ioOFYTx8pIR/CtPYgvUjLHd2G6uqG67V62on
	 6clDrij7iyxZRi9WdXU7V5o32yrzEiUKX7OKbbFPqQLLGC+ZbalNGukojZ5AcpLOVlGRp
	 ilCQrJfJT5kDRcbV/qR/yzLstUpxhO1exx9zOW8V9By13pNs1d7c+4IpoEkM0gKLK+C5y
	 3+JD1k73nsZftFj2bqoJwVT0zOJkv5nROF557eMs3PtoP5vpx+TeR+VKUayvM2D5jcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zW7SNtS9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iTTU48yn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zW7SNtS9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iTTU48yn;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9346606A325;
	Tue,  1 Dec 2026 12:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9346606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zW7SNtS9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iTTU48yn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zW7SNtS9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iTTU48yn
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 77F7A222A3;
	Tue,  1 Dec 2026 12:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796127324; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xvzaKzQCkFnTpmZXRl4qeE/P2wydk1NlyEcBLXADxUw=;
	b=zW7SNtS9WynbKMa7IzKRhDLnoC1AszAEWKqbn876+1G0fplVLp8JWxwpLMgMulEuY1sBJd
	lNwyk0yoN8GCffCxPAx3agCrfgt047IxxCzn7gkXbYbeDZWGsxURw9z3ce7Jw6bblJ+Yl+
	2rjjp+07KHheDxHcQIOLqQYZDFpG6pk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796127324;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xvzaKzQCkFnTpmZXRl4qeE/P2wydk1NlyEcBLXADxUw=;
	b=iTTU48ynu4Cv14zeKe2PCOWs0deSweLorLFgk7hB6VizblN60seFE50szmQm2EUPfEhfDX
	LdMowTq3Gfh2cvAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=zW7SNtS9;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=iTTU48yn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796127324; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xvzaKzQCkFnTpmZXRl4qeE/P2wydk1NlyEcBLXADxUw=;
	b=zW7SNtS9WynbKMa7IzKRhDLnoC1AszAEWKqbn876+1G0fplVLp8JWxwpLMgMulEuY1sBJd
	lNwyk0yoN8GCffCxPAx3agCrfgt047IxxCzn7gkXbYbeDZWGsxURw9z3ce7Jw6bblJ+Yl+
	2rjjp+07KHheDxHcQIOLqQYZDFpG6pk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796127324;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xvzaKzQCkFnTpmZXRl4qeE/P2wydk1NlyEcBLXADxUw=;
	b=iTTU48ynu4Cv14zeKe2PCOWs0deSweLorLFgk7hB6VizblN60seFE50szmQm2EUPfEhfDX
	LdMowTq3Gfh2cvAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4196C134E9;
	Tue,  1 Dec 2026 12:15:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o+3ZBly6Dmv1PwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 12:15:24 +0000
Date: Tue, 01 Dec 2026 13:15:19 +0100
Message-ID: <87ik1dyz6w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?GB2312?B?0Ozqz8/o?= <xuhx@hust.edu.cn>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] ALSA: emux: fix use-after-free of soundfont
 zones/samples  between snd_emux_note_on() and soundfont removal paths
 =?ISO-2022-JP?B?GyRCIUobKEJVQUYbJEIhSxsoQg==?=
In-Reply-To: <6c60fc92.4b13.1a231764560.Coremail.xuhx@hust.edu.cn>
References: <4c7f9772.192e1.1a17d5c2ed5.Coremail.xuhx@hust.edu.cn>
	<2026102727-data-sequel-ce41@gregkh>
	<bb6a84c.4393.1a22f9ff9a2.Coremail.xuhx@hust.edu.cn>
	<6c60fc92.4b13.1a231764560.Coremail.xuhx@hust.edu.cn>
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
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 77F7A222A3
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Tue, 01 Dec 2026 12:56:04 +0100,
ÐìêÏÏè wrote:
> 
> Update: this use-after-free no longer reproduces on v7.4-rc5 -- snd_emux_note_on() now holds sflist->lock across the whole zone-consumption window, and the same harness that produced 133 slab-use-after-free reports on 7.3 ran 33k+ soundfont removals against the note_on hammer with zero hits, so I consider this fixed in 7.4-rc5 and drop patch 2/2 (patch 1/2, the emu10k1 .sample_reset for the dangling-voice variant, is kept as a separate hardening suggestion). 

OK, then could you submit the first patch in a proper format for
upstreaming?


thanks,

Takashi
