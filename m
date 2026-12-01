Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111736;
	b=n3ytrKRxd9et1h+65xEt06yR4XZcINeJUv25C/loMuqIIe3K9kfz7TwKEa6RM7sfcy7Z
	 Z7kPxu9pB7DsCw1togqToO9QQuKhoczavZPXsXZ9IyyjmyKT8o8avgsJ44Nq+IBj/4GdH
	 bsY5yjBwlgs0il+k4pIwzVO33yp+5GbjPug4VN3DRDDQq04gCqigUbMh+BRPpjDionfIZ
	 kCNZfLGlz1Bk9vWw3FOtZzJHkZPSEQcxojcn0EnefybMss+h5yie9o5mwD7lnpFxsHQHv
	 MlPZvGX49aGT58BYKDiL+9eLokCCBcn8AAoJMpxhyg/FvE5Zcjk+SpCzsKVn5hFNwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111736;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=aWgpNeVxaBg/sWFO3wNA/B0GIQ0m6CELYzLnNQ1Bytk=;
	b=s5w1RvBcitHbcMCHAjFUx2vzKEqgYvRFsBDjn8JZbEzAZmblfXXfZXHwMAAZQsm4UUvb
	 p+b7xhhpZkhS7VMNN8Ewyok9n/LyH4jf5SKXHNONkR5128eJyQJaDs2LA5FOqWBOi3mes
	 rdw+zxgyDy1/01wkDpiyCE5Ud2kNH2rEk4Tj0Z8Fpapscc9ucz9PAQXP6mwb7ZZBk19K0
	 nj7ayDg5Gw0jno256rwW6+hMuAAHs66OIWYYxgrwCOUXeseXEXH3fMt69sjrpNMPrUOrx
	 SjNj5MxpQrNQqvJiQX1UAHehPNvFYsVyjNeqWfXOt1Xd0RSTL2h49QT+laZYnID10CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FoHaC+MU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xR1WMPvd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FoHaC+MU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xR1WMPvd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22483606A31A;
	Tue,  1 Dec 2026 07:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22483606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FoHaC+MU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xR1WMPvd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FoHaC+MU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xR1WMPvd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5D9761F78A;
	Tue,  1 Dec 2026 07:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111734; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aWgpNeVxaBg/sWFO3wNA/B0GIQ0m6CELYzLnNQ1Bytk=;
	b=FoHaC+MUmFVJZkcAQ5RIaAu8yEfyDhmRTXsKc5IOQygLaIVcU4gRFxl70IHUh/ztev5vrN
	gq4z3qHzfTn1fc1ocmw9+MIkUKwsB3TCobCtp+nKfFGuBk0bRz2N74QViluqSp3l4nOMu2
	u7t2+4UR7UjDX3fLPgbaT2SFX6Gah24=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111734;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aWgpNeVxaBg/sWFO3wNA/B0GIQ0m6CELYzLnNQ1Bytk=;
	b=xR1WMPvdcZRAQUm9p0xyGdPIR4By+MvPtRpkpWrvmS8nG08kzeTh6GksWgyAkHhRtUTdu7
	m+bdVo9ElzXuyfBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111734; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aWgpNeVxaBg/sWFO3wNA/B0GIQ0m6CELYzLnNQ1Bytk=;
	b=FoHaC+MUmFVJZkcAQ5RIaAu8yEfyDhmRTXsKc5IOQygLaIVcU4gRFxl70IHUh/ztev5vrN
	gq4z3qHzfTn1fc1ocmw9+MIkUKwsB3TCobCtp+nKfFGuBk0bRz2N74QViluqSp3l4nOMu2
	u7t2+4UR7UjDX3fLPgbaT2SFX6Gah24=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111734;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aWgpNeVxaBg/sWFO3wNA/B0GIQ0m6CELYzLnNQ1Bytk=;
	b=xR1WMPvdcZRAQUm9p0xyGdPIR4By+MvPtRpkpWrvmS8nG08kzeTh6GksWgyAkHhRtUTdu7
	m+bdVo9ElzXuyfBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1634F134E9;
	Tue,  1 Dec 2026 07:55:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Vgu3N3V9DmuqMAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:55:34 +0000
Date: Tue, 01 Dec 2026 08:55:33 +0100
Message-ID: <874icx1ll6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Philip van der Matten <kernel@reeltoreel.nl>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP OmniBook 5 16-ag1xxx
In-Reply-To: <20261128163641.135876-1-kernel@reeltoreel.nl>
References: <20261128163641.135876-1-kernel@reeltoreel.nl>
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
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Sat, 28 Nov 2026 17:36:41 +0100,
Philip van der Matten wrote:
> 
> The HP OmniBook 5 Laptop 16-ag1xxx (board 8DF4, ALC245, subsystem ID
> 103c:8df4) has no quirk entry, so the speaker mute LED (F5) and the
> mic mute LED (F8) are not driven.
> 
> ALC245_FIXUP_HP_X360_MUTE_LEDS matches the hardware: the mute LED is
> controlled by COEF 0x0b bits 3:2 and the mic mute LED by GPIO 0x04.
> 
> Tested on kernel 7.3.5 with "options snd-hda-intel model=,103c:8756",
> which selects the same fixup: both LEDs work. This patch itself has
> not been build-tested.
> 
> The register layout was found and this patch was prepared with the help
> of an AI assistant (Claude); the LEDs were verified on the machine by
> the submitter.
> 
> Signed-off-by: Philip van der Matten <kernel@reeltoreel.nl>

Applied now.  Thanks.


Takashi
