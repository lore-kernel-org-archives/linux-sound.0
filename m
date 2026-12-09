Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804543;
	b=oPQ4xp9KU/x2xaGwvU7+zUAS5GtG79/ykrTgjtgBItn/mC0DS6MYpWufdydbZkn6i15y
	 xGG/hTzu4FyJndCYKLGYwuylH/BvhW9CESUJc3wGXbfnOo2sjPlh79XOPeKD10NXIFuyG
	 +jMhmQPG3eTITne/3Wb8wgsyG7J/MDZKjfrLDXC87ZRVz0nJ/M59ecgvA9oOyrO2cwjpj
	 dStykiqMwHluAUQACJvUF5JRe/zknA6+jADMg59oTywqfiWlu7yNlWvrcc4UPqi5w7ABo
	 t0zWowoBPJk+0Ca44XAh63XknKoBfHQAJiThuT9Dq50HqUt6C40HmgDXtwxKXwrpyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804543;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=yhKyaAxZoIuxDGj2WWIkQ6fTh3os+oBrBYQ2zG85fl0=;
	b=BtFKVuhjV6Kjw1Fb+4VYRiwl9deiJIcwKgQoa/xl7jO7lfGhO5wDdiffbvboUn2Iwc0W
	 fPXL6cPcEo9n+El/cA+maDR1xjkuGovt8Gsd6Z/A6NMxXpqT94ZxMKIPr0INhY1NpXGpo
	 YKRYXfZn7VPBFIdrlJc1JeGGiOUn+BaveqmmPqeDGLnDbEhdklpQsOPRqyXh7k/CzJVYD
	 YTmqWKF463rBACxVCoZrnEPol47khZBYWVRph1s2zUjKyIyvcOHxStiZObJAjqCZ1tRWQ
	 YK2eTUIdRKMcbZ4XqjzvHU5Jl8qwuyucxQj19FpJigHBOj671I+d8R16QGcJbvBbsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OXjfyuqR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Y4ID5Cu";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OXjfyuqR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Y4ID5Cu";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89446606A31D;
	Wed,  9 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89446606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OXjfyuqR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Y4ID5Cu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=OXjfyuqR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Y4ID5Cu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 922E41FB85;
	Wed,  9 Dec 2026 08:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804540; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yhKyaAxZoIuxDGj2WWIkQ6fTh3os+oBrBYQ2zG85fl0=;
	b=OXjfyuqRlJVou9FZENSsyJAZI0j2CejAt2oZYWildhQBK+ZzDuYCB+teWlUiIdn8gD0OeU
	tFPTLiryR+jwxwY+cTmNQR2OZ2r3ggPV8gVQW8lVsTVkCsr+tvPlF+EwugTEFC2HeTRh6z
	1LYEBpCJy1IIRghbg2IKAy7XMiwxqJ8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804540;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yhKyaAxZoIuxDGj2WWIkQ6fTh3os+oBrBYQ2zG85fl0=;
	b=/Y4ID5Cu9eOPe1mRnyYg6r9BHE7g+5nz9QgbfMFX5+QEo5p7OwOcXhpEtujVAezh9AiumZ
	EBEW9nJ4/4S7erBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=OXjfyuqR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/Y4ID5Cu"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804540; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yhKyaAxZoIuxDGj2WWIkQ6fTh3os+oBrBYQ2zG85fl0=;
	b=OXjfyuqRlJVou9FZENSsyJAZI0j2CejAt2oZYWildhQBK+ZzDuYCB+teWlUiIdn8gD0OeU
	tFPTLiryR+jwxwY+cTmNQR2OZ2r3ggPV8gVQW8lVsTVkCsr+tvPlF+EwugTEFC2HeTRh6z
	1LYEBpCJy1IIRghbg2IKAy7XMiwxqJ8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804540;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yhKyaAxZoIuxDGj2WWIkQ6fTh3os+oBrBYQ2zG85fl0=;
	b=/Y4ID5Cu9eOPe1mRnyYg6r9BHE7g+5nz9QgbfMFX5+QEo5p7OwOcXhpEtujVAezh9AiumZ
	EBEW9nJ4/4S7erBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 44810134AB;
	Wed,  9 Dec 2026 08:22:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4sdsBbwPGWv/CgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:22:20 +0000
Date: Wed, 09 Dec 2026 09:22:19 +0100
Message-ID: <87tskmc18k.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: ping.mostan@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add quirk for HP EliteBook x360 1040 G7
In-Reply-To: <20261208-alc269-hp-1040g7-v1-1-8c74c7f61b9c@gmail.com>
References: <20261208-alc269-hp-1040g7-v1-1-8c74c7f61b9c@gmail.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 922E41FB85

On Tue, 08 Dec 2026 19:12:30 +0100,
mostan via B4 Relay wrote:
> 
> From: mostan <ping.mostan@gmail.com>
> 
> The HP EliteBook x360 1040 G7 (subsystem ID 103c:876d) has an ALC285
> codec with mute and mic-mute LEDs driven via GPIO, but it is missing
> from the quirk table, so neither LED works.
> 
> Apply ALC285_FIXUP_HP_GPIO_LED, the same fixup used by the HP EliteBook
> 850 G7 (103c:8724). Tested by forcing hda_model=103c:8724 on the
> affected machine: both LEDs follow the playback and capture mute state.
> 
> Signed-off-by: mostan <ping.mostan@gmail.com>

Please use a real name (or a known identity in kernel community) for
Signed-off-by tag as well as From address, as it's a legal requirement
for upstreaming.


thanks,

Takashi
