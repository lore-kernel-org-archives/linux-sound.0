Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891952;
	b=wnKIpxoeUGzZOJ61P7RhXVXs+GbhIMLkbQGLxD2N31CZ15tK0D2cZ3jg983ATarogOby
	 p31BsUWh5sGtThyLIQuctVrZCAG5OOXPnRk8YZ97cEEO6NbWd+otP2i8YctlHLZWiOBmx
	 DXg041NxH/ptJtKEpmDBbWvM8YPnqemYuaOMdzdnJIEa+bPe3ocY7SPMk8akR6Gci/eFe
	 ZcDJJWNXjDKWoGO3bXbvNkQMMQuXWGkxW8pn2d4zQ/pJkzXIM5pjEuJkSAsz/tXrjfUK3
	 uJv3kS6n0ioANafNiW1owdaI/XkGhFhTPeSv+JuUckMM161bWSTVRG+f0Ejb+CAJojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891952;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Vjcdb0YSjFXjR8iqWkKBLBaX+JXzfKBWbmO7M6xOYAY=;
	b=vwCBefKPcru25dl69/rTNNcMZlfLQPYbkx6xjFHlrxmC2viTdpubn3Vzl3mI8dovYRYv
	 kbywCjS+dMwGsKgq5N6IaABtOGPXNQfeetzmHpUcBh2bCKvAmjmbWyEn82sgkZHKJTUqW
	 eWsGZpB290XO0B3/DwDyigfEns69eYFznTJTdfbxT8TiIbmYiJt1ARXFkY6zQK0hXeY95
	 4Vz3LsKc3VsnfCMlvajMMNWgJK5mq6LgZ5LKIeehNVqo+vMq7QnfAouWUxty32A/ZIlae
	 DCoHupioSgT3SC3La4TXcap6KI6+1teOM8pkR3t2qJmH1WY95tAKuy5XHNqdSSge/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNztAugK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=61NO5yIG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNztAugK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=61NO5yIG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DF4606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNztAugK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=61NO5yIG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNztAugK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=61NO5yIG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E25B2241A;
	Thu, 10 Dec 2026 08:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vjcdb0YSjFXjR8iqWkKBLBaX+JXzfKBWbmO7M6xOYAY=;
	b=zNztAugK/y8dGXJ8gUnbAt6h0i/W275EIfnUI8A4Wb0XT7yQn75jBmoNBVEm4cV40TXWgq
	9FYso7CpkWKB1ocbmxFU3fIaD+u1fNXA0/x7516lqjxPgd0boiaSx+zUAoRIpR3i+XWSh2
	cZxLp04qS/jqvYjnaD+9MgWnoGVxgTM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vjcdb0YSjFXjR8iqWkKBLBaX+JXzfKBWbmO7M6xOYAY=;
	b=61NO5yIGyydjQ/OIyUT4yto7YDfevcYsUGvWkEIndCSrdlv7CH8IylFdU/kqvjbf0DKvAs
	qwYdHCQl9dU5NWDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vjcdb0YSjFXjR8iqWkKBLBaX+JXzfKBWbmO7M6xOYAY=;
	b=zNztAugK/y8dGXJ8gUnbAt6h0i/W275EIfnUI8A4Wb0XT7yQn75jBmoNBVEm4cV40TXWgq
	9FYso7CpkWKB1ocbmxFU3fIaD+u1fNXA0/x7516lqjxPgd0boiaSx+zUAoRIpR3i+XWSh2
	cZxLp04qS/jqvYjnaD+9MgWnoGVxgTM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vjcdb0YSjFXjR8iqWkKBLBaX+JXzfKBWbmO7M6xOYAY=;
	b=61NO5yIGyydjQ/OIyUT4yto7YDfevcYsUGvWkEIndCSrdlv7CH8IylFdU/kqvjbf0DKvAs
	qwYdHCQl9dU5NWDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 857E513527;
	Thu, 10 Dec 2026 08:39:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id y0bIFi1lGmuRbwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:39:09 +0000
Date: Thu, 10 Dec 2026 09:39:09 +0100
Message-ID: <87y09x8r82.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ezra Khuzadi <ezrakhuzadi@gmail.com>
Cc: linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>
Subject: Re: [PATCH v3] ALSA: hda/realtek: Add quirk for HP Spectre x360 15-eb0xxx
In-Reply-To: <CAAi7oK6R38i1UTfLgfQcYVvJP0nxBPbqN24CxBMgghwHE9oNHw@mail.gmail.com>
References: <CAAi7oK6R38i1UTfLgfQcYVvJP0nxBPbqN24CxBMgghwHE9oNHw@mail.gmail.com>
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
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Thu, 10 Dec 2026 04:59:26 +0100,
Ezra Khuzadi wrote:
> 
> From: Ezra Khuzadi <ekhuzadi@uci.edu>
> 
> Add subsystem ID 0x86e5 for HP Spectre x360 15-eb0xxx so that
> ALC285_FIXUP_HP_SPECTRE_X360_EB1 (GPIO amp-enable, mic-mute LED and
> pinconfigs) is applied.
> 
> Tested on HP Spectre x360 15-eb0043dx (Realtek ALC285, SSID 103c:86e5).
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Ezra Khuzadi <ekhuzadi@uci.edu>

The patch can't be applied cleanly as your mailer broke spaces/tabes.
Please fix your mailer set up and resubmit (at best with
git-send-email).


thanks,

Takashi

> ---
> Changes in v3:
> - Regenerate the inline diff against Linux v7.4-rc6.
> - Copy the sound maintainers.
> 
> v2: https://lore.kernel.org/r/CAAi7oK5ufiZdnojEoSXNL4JyMgz0LsbCbqxXFirrywzEqSoHoA@mail.gmail.com
> 
>  sound/hda/codecs/realtek/alc269.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c
> b/sound/hda/codecs/realtek/alc269.c
> index d4646f0..2334f5f 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -7797,6 +7797,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
>  	SND_PCI_QUIRK(0x103c, 0x86c7, "HP Envy AiO 32", ALC274_FIXUP_HP_ENVY_GPIO),
>  	SND_PCI_QUIRK(0x103c, 0x86c8, "HP Laptop 14s-dr1xxx",
> ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
>  	SND_PCI_QUIRK(0x103c, 0x86e2, "HP Pavilion 15-cs3xxx",
> ALC269_FIXUP_HP_MUTE_LED_MIC3),
> +	SND_PCI_QUIRK(0x103c, 0x86e5, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
>  	SND_PCI_QUIRK(0x103c, 0x86e7, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
>  	SND_PCI_QUIRK(0x103c, 0x863e, "HP Spectre x360 15-df1xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_DF1),
>  	SND_PCI_QUIRK(0x103c, 0x86e8, "HP Spectre x360 15-eb0xxx",
> ALC285_FIXUP_HP_SPECTRE_X360_EB1),
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
