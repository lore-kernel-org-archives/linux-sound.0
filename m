Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226043;
	b=qYKcqnjz+cbqnxsdt/5hXhT4OxaRef88aupAWPJlAlVxK5PBJo6UWmOZRLXBrxQZ8bDl
	 DmaBoiZ/N59oZVYZ0LKlx+sqPuC/J/nte5fw59p1HCNQh2fQYRHC6S0FAP9CMOrDOrSvb
	 GUedemURMCdLEobDRlCShthKeuR/YlqIb3+Qr5eZ27M/zOnsbE/KSA6rO2Z16euVfA/QT
	 ySng/wJJHX9JjyLmhUOaH0ZOEdbL0rrEy0YwAd0vrReJmaPjNA5V8DYXOX36KSMNb5YcP
	 9ny5BfqN3eRC4ZdR50ivFBOR6oVg1lWgW6VT52Ic3q8h3dISjJqJN65zWsDRCfyvcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226043;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=jIHXqhwsp6FrqFeTSwmrhm0pki7hPCY5jUAKoVjWS7A=;
	b=LRdMJ2XsqFaZlc/D+dJbkxSMnSHsATpmZQwHOEee6DPQyE4V9WvXeQZHTYcI4/VykEIo
	 xMSuMDCrBUQF69Zmmju67Q2hJy+82VxaNvs+Yt/z+xN03flm4DYXEjVdvodzOiiY86P4u
	 IdKQM4nroCNDoWIeOpqY3mk//oW0TSKsofAtaDIUz6LSdAIMb1xLamnnPOmkWwzGYFJxC
	 YH0FG02kjFQlYbNcmpMsVGI/snl8OxuFP8N25d6SjT0W7iCA5jrrTYzmtDtbuL5VCpgSK
	 EN4i+zeFydyt8rusw59Nd6y2bojKm276MDHRn6epUYU95BjHzEKa4CHI8AwDU/F9WOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EX7jNwgk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jFj2qCco;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vnRw8sA2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dnpfcvAC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17017606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17017606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EX7jNwgk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jFj2qCco;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vnRw8sA2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dnpfcvAC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C995D22AB1
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226040; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jIHXqhwsp6FrqFeTSwmrhm0pki7hPCY5jUAKoVjWS7A=;
	b=EX7jNwgkmVHbRHUFKsIAV/UKowdtcn7ANlWfTTW0m6+Z8bd29j3h/Iys2r3nZYSVYf4/hu
	xVP/9SpTh3Upil/3sHdYx6Zagh11usaFX7erkfNiugDa3kb5DGz7xCjkLe94CTc2kMaMje
	tFQP6+U4Fg/KDXdH50FYEEVXbRkT7bw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226040;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jIHXqhwsp6FrqFeTSwmrhm0pki7hPCY5jUAKoVjWS7A=;
	b=jFj2qCcofJylBMR1ArgkTKaC1zgrRAKrf3ucGeHswEXtxaRNqMKB009SRHOT7e393/MbBm
	ANff6oTBGsXNnvDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vnRw8sA2;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=dnpfcvAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226038; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jIHXqhwsp6FrqFeTSwmrhm0pki7hPCY5jUAKoVjWS7A=;
	b=vnRw8sA2t+EGN3k/94DoI8qwQNAe/ZYKbye0bVrq2uAWAI8DEJ9qGK0+PHq+7aaX+tffCy
	5Jkz4dxovUMG2F2UxpEsq4uKiRg006u3kL2+pXbDGsUZ4GtUJfct4MeThKnlfFbrvL+/wO
	8p+wJaXAeZcieOobljChWvJKuv8Oljw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226038;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jIHXqhwsp6FrqFeTSwmrhm0pki7hPCY5jUAKoVjWS7A=;
	b=dnpfcvACo+qF5G5Wkf6rsiUFSFfO0sBpiUMsjYJR5Vn4+8Y2FGbR97GIVYIWfiboPR4pXI
	g3kaj2hiuwKM6dDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 945B01348F
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:40:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +K+jGvY7EGtNLQAAD6G6ig
	(envelope-from <tiwai@suse.de>)
	for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 15:40:38 +0000
Date: Wed, 02 Dec 2026 16:40:38 +0100
Message-ID: <87o6b3wv0p.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
In-Reply-To: <sashiko-outbox-245958@kernel.org>
References: <20261202141631.688337-1-tiwai@suse.de>
	<sashiko-outbox-245958@kernel.org>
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
X-Rspamd-Queue-Id: C995D22AB1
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-sound@vger.kernel.org];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 02 Dec 2026 15:26:50 +0100,
sashiko-bot@kernel.org wrote:
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ALSA: usb-audio: unconverted 32-bit BIT(j) in
>   parse_audio_feature_unit()
> --
> 
> commit c7574dcbffc09488f93abce794f2df8e79705058
> Author: Takashi Iwai <tiwai@suse.de>
> 
> ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
> 
> This commit converts channel bitmasks and BIT() usages in the USB audio
> mixer to 64-bit types and BIT_U64() to support up to 64 mixer channels.
> 
> > diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> > index 37850f34caaea..a16c11a7b79fb 100644
> > --- a/sound/usb/mixer.c
> > +++ b/sound/usb/mixer.c
> 
> [ ... ]
> 
> > @@ -2317,7 +2317,7 @@ static int parse_audio_feature_unit(struct mixer_build *state, int unitid,
> >  	} else { /* UAC_VERSION_2/3 */
> >  		for (i = 0; i < ARRAY_SIZE(audio_feature_info); i++) {
> >  			u64 ch_bits = 0;
> > -			unsigned int ch_read_only = 0;
> > +			u64 ch_read_only = 0;
> >  			int control = audio_feature_info[i].control;
> >  
> >  			for (j = 0; j < channels; j++) {
> > @@ -2326,9 +2326,9 @@ static int parse_audio_feature_unit(struct mixer_build *state, int unitid,
> >  				mask = snd_usb_combine_bytes(bmaControls +
> >  							     csize * (j+1), csize);
> >  				if (uac_v2v3_control_is_readable(mask, control)) {
> > -					ch_bits |= BIT(j);
> > +					ch_bits |= BIT_U64(j);
> >  					if (!uac_v2v3_control_is_writeable(mask, control))
> > -						ch_read_only |= BIT(j);
> > +						ch_read_only |= BIT_U64(j);
> >  				}
> >  			}
> >  
> 
> [Severity: Medium]
> Should the UAC_VERSION_1 branch right above this in
> parse_audio_feature_unit() also use BIT_U64(j) when setting ch_bits?
> 
> sound/usb/mixer.c:parse_audio_feature_unit() {
>     ...
> 			for (j = 0; j < channels; j++) {
> 				unsigned int mask;
> 
> 				mask = snd_usb_combine_bytes(bmaControls +
> 							     csize * (j+1), csize);
> 				if (mask & BIT(i))
> 					ch_bits |= BIT(j);
> 			}
>     ...
> }
> 
> On 32-bit architectures, BIT(j) shifts a 32-bit unsigned long, so UAC1
> feature units with more than 32 channels hit a shift-out-of-bounds for
> j >= 32 and fail to populate the upper 32 bits of ch_bits.

We don't support more than 32 channels for UAC1, so it's fine, per se.
But using BIT_U64() would be better for code consistency.
Will respin v2 with it.


Takashi
