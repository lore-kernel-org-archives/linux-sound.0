Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827973;
	b=46cucfBdTjW2/GBALDubhW4m/+/GYG0SY37/heJxoxQwcJaKu5nZpMUfNm3TLbJKP+5F
	 XCOOsZY/rP2IKztXIrV5UCfdf9wsV3LLJfJNABfINGNYLyxX+f5BvoIBYXQNecU+u/Bqg
	 9qMHZCg3z6kPqleOi3dLP+r/J3FfFYuy+SNwpZAF3ZNcw4n2wZxUfpF3QYAo9mLY3WYmb
	 HNIH4gmXPyzZenYknuO4s5FUVU0PNKmV3Y93aCts1V9iOrxd1x7OtvAMUguzIl7PBWXXi
	 IKtrJOMq2WuXJiBI07MQPTrCuaHBE5ANs/gO2T9Ya626QAZjd5Z3DJM1FrE1NgNTlOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827973;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=cjUoBpE6e23gZn1TqQtvuj9xdDgrn8lcMzfkxlFvb2o=;
	b=cZD94yQEECHJEmgjOamze+n1Hml65mUnW44FJlICZqTkn3flvRoL6iaqq2LL2Z7lDy3E
	 9yWsh6iB4WeGU6G7HiQJV9Ev2gj5yhCxJNhH3IEqtrHHvkTwwzgkwqhngzx35l58XWx7U
	 A6WWS9RTazjReAeD2C05LJkBRGT68In/YOmYGfAe/rYtD/UOqdAmTtSjQiDRb9JK8nBNL
	 F4J7uD+nT6qjH4yWSnH2cuqdWAcSK7FmRDQUUbf6x4sorBmdVQXRYwHSvW4IgUGsl40+6
	 VydTCS6qXCVqVNaOFm1TgdLu/PYmMxA5024yzYUOb0pUZoPqXqor2/CI0gSEmHt9Qvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YldyfjLB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VAnEZIuO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WDirho09;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B8K2cLEp;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDBC606A680;
	Wed,  9 Dec 2026 14:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDBC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YldyfjLB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VAnEZIuO;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WDirho09;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B8K2cLEp
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DAECA1F8AE;
	Wed,  9 Dec 2026 14:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827971; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cjUoBpE6e23gZn1TqQtvuj9xdDgrn8lcMzfkxlFvb2o=;
	b=YldyfjLBk31kxw5B4fCcv4qONLLCiRjpwXVUmzyYBSg+rNBl0pM4iQfVLLpsyf0uIAPnWm
	HjKDd1u0+mp+5hAaOjof7JqPsnknYqZ9JyzZT1A8BWOgqva7hgW3oesspRogttR5Sj46iB
	QJ5opYDIEvSo3niTILfcqsJ57ks/yr8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827971;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cjUoBpE6e23gZn1TqQtvuj9xdDgrn8lcMzfkxlFvb2o=;
	b=VAnEZIuOKmHyngtrp9lMhxQXt/TT1bYsRVlkiIvUjTaTvYFBD6MJ3ya5IBIDSOkAS76eIm
	ZLDkMVeoiFS56UDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796827970; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cjUoBpE6e23gZn1TqQtvuj9xdDgrn8lcMzfkxlFvb2o=;
	b=WDirho09acQ5qjNVF0t7DlU5dhg/3k6MGWh6vlBaCyhq6deq5t6jx8zOxMhkv5A83Wv4C4
	s/9AbNzVykkcDciDzX4u+oJ8DG0a9F7m7rzvRyaxmHLO51Y+ts++z6LxperrMbiddAVtK7
	hyE4syfiKIs/uPCDFv5c3xFii3ANkNY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796827970;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cjUoBpE6e23gZn1TqQtvuj9xdDgrn8lcMzfkxlFvb2o=;
	b=B8K2cLEpdSe5dkl8fHJRcieQ5eqU6w00tb9SyVMWUcYmo0D+XeW7x5KGoViSELtjsGEjbJ
	ZVbyJCrsZIzjvzAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8D47D134AB;
	Wed,  9 Dec 2026 14:52:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eNdAGUJrGWs1WgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 14:52:50 +0000
Date: Wed, 09 Dec 2026 15:52:50 +0100
Message-ID: <87mrqea4l9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: remove needless comparison
In-Reply-To: <20261208173416.2310023-2-manuelebnerli@mailbox.org>
References: <20261208173416.2310023-2-manuelebnerli@mailbox.org>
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
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 08 Dec 2026 18:34:16 +0100,
Manuel Ebner wrote:
> 
> Reported by coccicheck.

This alone isn't a good reason to change the code.

Such a cleanup can be done, but in general, only if it really gives
*significant* benefit.  In this case, I don't see much.


thanks,

Takashi

> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  sound/usb/pcm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
> index 4d35c3e421..a01ea5575f 100644
> --- a/sound/usb/pcm.c
> +++ b/sound/usb/pcm.c
> @@ -883,7 +883,7 @@ static int hw_rule_rate(struct snd_pcm_hw_params *params,
>  		}
>  
>  		r = snd_usb_endpoint_get_clock_rate(chip, fp->clock);
> -		if (r > 0) {
> +		if (r) {
>  			if (!snd_interval_test(it, r))
>  				continue;
>  			rmin = min(rmin, r);
> -- 
> 2.56.0
> 
