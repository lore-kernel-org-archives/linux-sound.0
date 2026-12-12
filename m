Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065571;
	b=EIYsYeae6VmTe3sO3f5pEk3N/3LGEjpGMHXF5RQMcjI+/uceJaUK40Ob4XT2vsxUNMEd
	 cZVCG14/1aISMc9A7QaHgurfWEi5Wg0o9uEnjKiGBErw0zKnY4FzWvfpD4lSDi4UfQe5h
	 /PvQM0lViz+Ta+AOPxSrBOmazrJF16WcwFe/ouHZVG93U6bdHuNV1S+RZ5D+jBsAUBYcy
	 OyQj59S7y0pLugDrW6vw9Zm1S7dEdkW3Wld4mmIf0FRErcIoTPbl+7Qr6sudzCIP81tbb
	 lR7jWB54Tam2NNRlDfJZmPSO8W9Xr8Fb2cV4J7jO56xAip1VcjmcvdVS56/nkNl05lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065571;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=0NuFzsi6Q4uiCEBKVLAoMjYxZZVIvec6VOUDkukg5lc=;
	b=c8Ovxf0bdtD9Tkf9ffqRyNHthTizvjGHF5B9VCYQ/vMJE6oPQbQKzTnhEBSXlp2JncWv
	 kg0AXIcWSShD/5S2e0fiKKEIl98YTR9ZjpoMX3kxX8dZLRg8csqK5eYamvbf6+F/9YHHS
	 VD6RXqLW0Mx0SWWsJe8UgZj48L9D/5mc3cw90PsT9oi+eFzq8YYWglDVoPGaujnGoU4Nx
	 ljS5rqMnJpQQHsw8QCwq6z2CnZB7+kXvb/Q7U2MzUM4bvRuBiO5IC82ztHfQ04HdJ5Yzk
	 0cyZcdtRtwcdcWJOAPeKRxir2iAWfSVvYVM13b14QgXg31Fo9kgdIlfPyMkvp+BhwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=asO5Txp1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oxivBTlu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=asO5Txp1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oxivBTlu;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622E5606A32C
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 08:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=asO5Txp1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oxivBTlu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=asO5Txp1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oxivBTlu
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7333E21FEC;
	Sat, 12 Dec 2026 08:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065567; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0NuFzsi6Q4uiCEBKVLAoMjYxZZVIvec6VOUDkukg5lc=;
	b=asO5Txp1yZpGUscFa5Gz0Km9r7+dKBlJ+FljelmLRHxq+mYLudy7BWnjOUN3lwo2TCxEOI
	eM9VdJjwNs6co2ZFxwJDkzj4bpAEgytMcNtRekCRra6mGkGUuB+FrbbO8K12B1Xe38J6Nb
	laWi4FrYd2VQ41uCihk8nOBQQtrEpIw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065567;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0NuFzsi6Q4uiCEBKVLAoMjYxZZVIvec6VOUDkukg5lc=;
	b=oxivBTlu5XysTMfNAld0Jp/ZWylcLTfbhqUEK04Ki1znVIXOO1gTZp7nEDkOpXuMOXD5OU
	rHq6ivq30nLmaIDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797065567; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0NuFzsi6Q4uiCEBKVLAoMjYxZZVIvec6VOUDkukg5lc=;
	b=asO5Txp1yZpGUscFa5Gz0Km9r7+dKBlJ+FljelmLRHxq+mYLudy7BWnjOUN3lwo2TCxEOI
	eM9VdJjwNs6co2ZFxwJDkzj4bpAEgytMcNtRekCRra6mGkGUuB+FrbbO8K12B1Xe38J6Nb
	laWi4FrYd2VQ41uCihk8nOBQQtrEpIw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797065567;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0NuFzsi6Q4uiCEBKVLAoMjYxZZVIvec6VOUDkukg5lc=;
	b=oxivBTlu5XysTMfNAld0Jp/ZWylcLTfbhqUEK04Ki1znVIXOO1gTZp7nEDkOpXuMOXD5OU
	rHq6ivq30nLmaIDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 289BE134C1;
	Sat, 12 Dec 2026 08:52:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d96hAF8LHWvJEAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 08:52:47 +0000
Date: Sat, 12 Dec 2026 09:52:46 +0100
Message-ID: <87se02x4m9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: etiennerobert33@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add fixed input gain range for Audient iD14 MkII
In-Reply-To: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
References: <20261211-id14-input-gain-v2-1-ff9cd7043a39@gmail.com>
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
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[msgid.link:url]
X-Spam-Level: 

On Fri, 11 Dec 2026 17:52:28 +0100,
Etienne Robert via B4 Relay wrote:
> 
> From: Etienne Robert <etiennerobert33@gmail.com>
> 
> The Audient iD14 MkII (2708:0008) declares a UAC2 Input Gain control on
> feature unit 11 for its 10 input channels, but stalls every RANGE
> request for it, whatever the channel or wLength. The driver then logs
> "cannot get RANGE values for control 11 (id 11)" at probe and on
> every later mixer access ("cannot get min/max values" on 6.18), and
> leaves the control with the failsafe 0..1 range, which makes it
> useless.
> 
> The control itself works: GET_CUR and SET_CUR are answered, the value
> survives re-enumeration, and it applies a digital gain to the input.
> Measured on the noise floor of an unused input, settings from -10 dB
> to +12 dB change the level by the set amount within 0.5 dB; above
> +12 dB the gain no longer tracks. Audient documents this as a digital
> boost of up to +10 dB in its own software.
> 
> Add a quirk that supplies the range 0..+10 dB in 1 dB steps for this
> control instead of querying the device.
> 
> Tested on 6.18.66 with an iD14 MkII: the error is gone, and setting the
> control to 5 and 10 with amixer raises the input level by 5.1 and
> 10.1 dB. On for-next the change is only compile-tested.
> 
> The investigation, the raw USB measurements, the patch and this
> changelog were produced with Claude Code (Claude Opus 5.5), driven and
> reviewed by the submitter.
> 
> Signed-off-by: Etienne Robert <etiennerobert33@gmail.com>
> ---
> The iD14 MkI (2708:0002) may stall the same request; I only have a MkII
> to test, so the quirk is limited to it.

There is a large patch set for improving iD14 mixer support, and yours
might be addressed or integrated there, too?
  https://lore.kernel.org/20261206164605.3509988-1-mrwillporter@gmail.com


thanks,

Takashi

> ---
> Changes in v2:
> - Add the missing Signed-off-by.
> - Link to v1: https://patch.msgid.link/20261211-id14-input-gain-v1-1-88049e593f6c@gmail.com
> ---
>  sound/usb/mixer.c | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index 38227a0ff..570a36ca4 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -1409,6 +1409,26 @@ static void check_volume_control_res(struct usb_mixer_elem_info *cval,
>  	}
>  }
>  
> +/*
> + * Some devices stall the range query of a control that otherwise works.
> + * Returns true after filling in a known range for such a control.
> + */
> +static bool get_fixed_range_quirk(struct usb_mixer_elem_info *cval)
> +{
> +	switch (cval->head.mixer->chip->usb_id) {
> +	case USB_ID(0x2708, 0x0008): /* Audient iD14 MkII */
> +		/* Digital input boost, documented as up to +10 dB */
> +		if (cval->head.id == 11 && cval->control == UAC2_FU_INPUT_GAIN) {
> +			cval->min = 0;
> +			cval->max = 10 * 256;
> +			cval->res = 256;
> +			return true;
> +		}
> +		break;
> +	}
> +	return false;
> +}
> +
>  /*
>   * retrieve the minimum and maximum values for the specified control
>   */
> @@ -1436,6 +1456,9 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
>  				}
>  		}
>  
> +		if (get_fixed_range_quirk(cval))
> +			goto no_checks;
> +
>  		ret = get_ctl_range(cval, (cval->control << 8) | minchn);
>  		if (ret < 0)
>  			return ret;
> 
> ---
> base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
> change-id: 20261209-id14-input-gain-3a5400fa0ec4
> 
> Best regards,
> --  
> Etienne Robert <etiennerobert33@gmail.com>
> 
> 
