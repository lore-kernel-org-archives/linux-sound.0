Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336025;
	b=5noUM53aVH+sU10Bif/S2MW70jDhFImKPsgGaITrbe1Sl1RKZHfzYGwZ7J0JeNSS4xu1
	 FA2uy3KMQMlr5J1E/iLPf1h+qNoVp98vQxnn7V5hbJkKV0TY0cRjwzr8WMiquWRdW0kAj
	 bjaAJ3pywe2Efn9GwlG2vfFa4hwOgc8QSmiAzx0OxFyRFu4TEPzbsAoq8uxDK/glQSEnB
	 C8E5DtVwfsUY/C+r+pcoGDQyWcElxEYpfeEVoCx50Rn7SAz4uXXG+Mab2ABPTelTxz00u
	 SyN6N4iewOyU5GS2ltESofnI4ZDiQKnwKn7uWBa4fQMWaIalBk5w2gpNHLRRk7tQWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336025;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=9+Ws+T882RZgXgK/SbrDGc4na4Qf0D0KBURwFSYbcSA=;
	b=H2rRkytR/8Rd5qO8HAug9G8EYB+44Z+LkfIckSa+7YCeZxyNgebrT/LHV0Qim8+IWA3s
	 yo4LlSNRaK2YZELQHI7Z5tg1kAtsfC5C//ujSELEeYySwvCQpH9HL6Le+yz3BBvycMeX9
	 ZvR5+x8lgVwLjHSScNnAhnOOApbU+96XJbGehpoUAoLpJRGhLLjHaTK891xs/kx1nX/rz
	 QAsrCpNwUnDTpWM4eRmICBHjhpTSIcRLDGCWMDVdc3XKOfrudusvmQaDdCSVz9DRrqh9x
	 YsaIUH0hMGOqH7zlZv6uduBjqemk4+mS5ZoeaAHHZveMj66NBDAJkmyY/JHLBy44Oyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JYTXUKvh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AoHBbGVA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UAxIVIfO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W5U2deuB;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64CE606A32C
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JYTXUKvh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AoHBbGVA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UAxIVIfO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W5U2deuB
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CFD7E1F385;
	Tue, 15 Dec 2026 12:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336023; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+Ws+T882RZgXgK/SbrDGc4na4Qf0D0KBURwFSYbcSA=;
	b=JYTXUKvhgDOC+4dEPohxMTD1tf99RrgROEP4lzT5ZXK4B+u6Z4hM5xpEwOgzHtMJr2xgHC
	VKmjWsgFhIqku73mibS7God5If1ApP/HqwNfSGaAC9DEPfPk0hg53Pbns8tPwbi4gRcz3T
	ym6SqRi3iXDnJV1Jp/knQhoPdRQ8ZnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336023;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+Ws+T882RZgXgK/SbrDGc4na4Qf0D0KBURwFSYbcSA=;
	b=AoHBbGVANFckpOHueXVy+xoUzoX5HSOfM44mEGGNPZVV6I6xwxt0cZWKz7s6vkid/53EF1
	kWU5UO8xDv7BxaCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336022; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+Ws+T882RZgXgK/SbrDGc4na4Qf0D0KBURwFSYbcSA=;
	b=UAxIVIfO9zd3FBZnPZGni0KERpeqcsNOGCrrYwxX5LkMgEl97olm6cyVbDl9g9V3sRi1Pa
	iqKIewx+PeGkqO+ts0Ws4XZ1Vwq5+6OOSuK78+tI827SGYg1cPy2ix/K2ktuF3bxCCx5TH
	KBlAzpHMOxHQ+Sz1j0ix/5ynOwtaUzo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336022;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+Ws+T882RZgXgK/SbrDGc4na4Qf0D0KBURwFSYbcSA=;
	b=W5U2deuBK/LHlN3R/DDlEb1s76T/1RCE0FQQd70u5CYD2Hvy3c73hudST7iu3b1dXRsXcA
	21zJE0rRX26HzkCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AF2DD13408;
	Tue, 15 Dec 2026 12:00:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DqOoJ9YrIWvsQgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 12:00:22 +0000
Date: Tue, 15 Dec 2026 13:00:18 +0100
Message-ID: <871p7i4uul.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: ilobilo <ilobilo0@proton.me>
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
In-Reply-To: <20261214222214.256122-1-ilobilo0@proton.me>
References: <20261214222214.256122-1-ilobilo0@proton.me>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon, 14 Dec 2026 23:22:56 +0100,
ilobilo wrote:
> 
> The JLab JBuds Lux ANC (3654:4a55) fails the sample rate query on
> connection, which logs the following errors:
> 
>   usb 1-5: 1:1: cannot get freq at ep 0x3
>   usb 1-5: 1:2: cannot get freq at ep 0x3
> 
> The device also produces a short burst of static when the USB
> connection is established.
> 
> Set QUIRK_FLAG_GET_SAMPLE_RATE to skip the sample rate query, which
> removes the errors, and QUIRK_FLAG_IFACE_DELAY to add a delay after
> interface setup, which removes the static.
> 
> Tested on real hardware by setting the quirk_flags module parameter
> of snd-usb-audio to 3654:4a55:get_sample_rate|iface_delay and
> reconnecting the device. The errors no longer appear in dmesg and the
> static burst is gone.
> 
> Signed-off-by: ilobilo <ilobilo0@proton.me>

Please give a full real name (or a known identity among kernel
communities) for Signed-off-by tag (also for From tag) for
upstreaming.  It's a legal requirement. 

Also, the patch couldn't be applied cleanly.  The line was broken
mistakenly?

Please resubmit with proper tags.


thanks,

Takashi

> ---
>  sound/usb/quirks.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index a0976c6c8..af0b18897 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2883,6 +2883,8 @@ static const st
> ruct usb_audio_quirk_flags_table quirk_flags_table[] = {
>  		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
>  	DEVICE_FLG(0x35d8, 0x011d, /* MOONDROP DAWN PRO2 */
>  		   QUIRK_FLAG_DSD_RAW),
> +	DEVICE_FLG(0x3654, 0x4a55, /* JLab JBuds Lux ANC */
> +		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_IFACE_DELAY),
>  	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
>  		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
>  	DEVICE_FLG(0x3703, 0x2000, /* NUX NAI-24 */
> -- 
> 2.56.1
> 
> No public key for 3F020E9AE76506E5 created at 2026-12-14T23:22:54+0100 using EDDSA
