Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902397;
	b=V2Aagqhz3vnHWsKvnR6yQbTtPQNCh823ZBmyvr2zWCreXKNlF8OQUVKpPi6ID/LIPDUF
	 htopq9JHkk+SDK+u7OhS05gruV+kb/foL8BxoW3cuNjsTDdZawddX+T0NMDvnPkAYT7vL
	 raJBEnzrpwnrkA+pkzV2+IpKlJ9bIe4w3wbq1fYUApk7qcXV6TksxzUMT+rR1ifNDQExp
	 7c2ALs1ZWjxuJEdVFb0P1QJGkqVwCRjTpjBCoSPWs5J60MmGVOvaBMJfkvMTzzrgxrOXy
	 F0hjLsxZnOLdSuDGtkn6hu6wvWi/p/Pjypz7QgwUwCA07jipDOvxAAplnnooRD8IL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902397;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=hHzcZMYP89DcOmKFhNZylQDidD+ppCDSsMWbCJ5RmR4=;
	b=fA47ix58vIKs+UElMgcyo9+apalArDwesd2aLemM4IZKdC99FdFLwtSg1thuBFkik5Pu
	 e+9+XW549/vYURokxxxqW6JzhP/vBj9lS3+Fl47V1GCkjcjQQH26oxqMRCibVI7vpJ+NX
	 bLfDpvprS6wPcqapKtaHy6FmPsX3cUINUfBe7mZSSecDJ1EXtdp4wb4UfCob7PkNPMerg
	 kmT0yj972LPETbNzvJ/l0b1bgH/F+fB0cmEHLQBYq5LzfbFagFQOPfU9RCr5Neibi3H6P
	 lN8ZEHuLJB2caAlTibkIRP4eZ76lD59qEjE6lnbbp1PL7FzISksvPdO/+sEq8+L0y0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1mUtXy1e;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="99/L0TaL";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wUx2otqe;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mjvVdkyd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93729606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93729606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1mUtXy1e;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=99/L0TaL;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=wUx2otqe;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mjvVdkyd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E31D41F7E2;
	Thu, 10 Dec 2026 11:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796902393; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hHzcZMYP89DcOmKFhNZylQDidD+ppCDSsMWbCJ5RmR4=;
	b=1mUtXy1eCL1nxVXiVOXntMYP7bEmifHryaYDtGGOZYQ1alS79M/GSvlHngs8Kaq5CxALH4
	qo2gHwlXmuGrEesnltxgiO7DraNh6PWUQtvMnkmJ/sGqH9AeW1yZ/fYZ4F7bwJsQA/KKQy
	JwEkHjQf/Hh7i0pV1APFEVIhWjxryfk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796902393;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hHzcZMYP89DcOmKFhNZylQDidD+ppCDSsMWbCJ5RmR4=;
	b=99/L0TaLVk9REJVq3UaGUZF2+pXYgBsKDEJCo+tk9ba73dK2ZYwDMuppo9XrhdnYAHFjFs
	FVM1qq9r2rpmXvDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796902392; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hHzcZMYP89DcOmKFhNZylQDidD+ppCDSsMWbCJ5RmR4=;
	b=wUx2otqe9GiOsyVnqzGXMx3/z3vEOgsWLT46OGlZ/DTRee0CbeWVTJq8+JErSuvAknz92L
	rz8vMDXGAQg3NMokG0RbL0dyHisAXzAocSq4Vsn0njaEHPBHq/o5L/Rg5fOv8IMuw23IZX
	u/1vshQz3GqxfXdFecbhZhXIZi4YlS4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796902392;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hHzcZMYP89DcOmKFhNZylQDidD+ppCDSsMWbCJ5RmR4=;
	b=mjvVdkyd0kMbqaX87conqvuAzFKV05tNXVKgU9JCgeZGjkHA2GW2+WZWSkAYZ1DynnlfQW
	67YqU7IsQq0634Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 53DAC13A56;
	Thu, 10 Dec 2026 11:33:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1tbBCfiNGmt8QgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 11:33:12 +0000
Date: Thu, 10 Dec 2026 12:33:11 +0100
Message-ID: <87jylh8j60.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: J Sangster <jdsangster24@gmail.com>
Cc: tiwai@suse.de,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add native DSD support for Creative Sound Blaster AE-X
In-Reply-To: <20261210022539.1982695-1-jdsangster24@gmail.com>
References: <20261210022539.1982695-1-jdsangster24@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Thu, 10 Dec 2026 03:25:39 +0100,
J Sangster wrote:
> 
> The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082 USB audio
> controller) plays native DSD on its analog outputs.  Altsetting 3 of the
> front panel (interface 4) and rear (interface 5) playback interfaces,
> the 32-bit one, takes DSD in 32-bit words at the DSD bit rate / 32 once
> a vendor request has put the interface in DSD mode:
> 
>   bmRequestType 0x40, bRequest 0x6c, wValue 0, wIndex 0, 4 data bytes
> 
> The data holds one mode byte for each of the interfaces 4, 5 and 6 plus
> an unused fourth one; 0xff leaves an interface as it is.  The modes are
> 0 = PCM, 1 = DSD64, 2 = DSD128 and 3 = DSD256.  The Windows driver sends
> the mode when it sets the format of a stream, waits 50 ms before it
> sets up the stream, and sends PCM mode again when the stream is closed.
> 
> The altsetting still has to carry S32_LE PCM at all of its rates, so add
> a DSD_U32_LE copy of its audioformat that only has the DSD rates 88200,
> 176400 and 352800 Hz.  The front panel goes up to 192 kHz, so it gets
> DSD64 and DSD128 only.  Send the mode for the PCM format and rate from
> snd_usb_select_mode_quirk(), which gets the endpoint instead of the
> audioformat for that, and set PCM mode again when the interface is
> closed after a DSD stream.
> 
> Tested on the rear output with this patch: aplay -f DSD_U32_LE at
> 88200, 176400 and 352800 Hz sends modes 1, 2 and 3, PCM mode again on
> close (also after an interrupted stream), and plays a clean 1 kHz DSD
> tone through an analog loopback at all three rates (52-56 dB tone to
> noise); a DSD rate the card can't take is refused; S32_LE PCM on the
> same altsetting, and PCM right after a DSD stream, play at the normal
> level.  DSD_U32_LE (oldest DSD byte in the most significant byte of each
> little-endian word) is the right byte order: with the bytes the other
> way round the tone to noise drops from 52 dB to 12 dB.  On the front
> panel output, DSD64 and DSD128 send modes 1 and 2 and PCM again on
> close, and a DSD tone sounds as clean as the PCM one on headphones (by
> ear only; there is no loopback for that jack).
> 
> The mode request was seen in the Windows driver's USB traffic; the DSD
> mode values were confirmed on the card.  The code and this message were
> written with the help of an AI coding assistant (Claude).
> 
> Signed-off-by: J Sangster <jdsangster24@gmail.com>
> ---
>  sound/usb/endpoint.c |  10 ++--
>  sound/usb/quirks.c   | 136 ++++++++++++++++++++++++++++++++++++++++++-
>  sound/usb/quirks.h   |   7 ++-
>  sound/usb/stream.c   |  14 ++++-
>  4 files changed, 160 insertions(+), 7 deletions(-)
> 
> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 02f0049cacf3..87c2724c90ee 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c
> @@ -965,9 +965,11 @@ void snd_usb_endpoint_close(struct snd_usb_audio *chip,
>  	usb_audio_dbg(chip, "Closing EP 0x%x (count %d)\n",
>  		      ep->ep_num, ep->opened);
>  
> -	if (!--ep->iface_ref->opened &&
> -		!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
> -		endpoint_set_interface(chip, ep, false);
> +	if (!--ep->iface_ref->opened) {
> +		if (!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
> +			endpoint_set_interface(chip, ep, false);
> +		snd_usb_endpoint_close_quirk(ep);
> +	}

Here is OK, but...

>  
>  	if (!--ep->opened) {
>  		if (ep->clock_ref) {
> @@ -1514,7 +1516,7 @@ int snd_usb_endpoint_prepare(struct snd_usb_audio *chip,
>  			return err;
>  	}
>  
> -	err = snd_usb_select_mode_quirk(chip, ep->cur_audiofmt);
> +	err = snd_usb_select_mode_quirk(chip, ep);

Why do you *have to* change this?  Unless really needed, leave as is.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
(snip)
> +/* called when the last endpoint of an interface has been closed */
> +void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep)
> +{
> +	struct snd_usb_audio *chip = ep->chip;
> +
> +	/* don't leave the interface in DSD mode for the next user */
> +	if (creative_aex_dsd_iface(chip, ep->iface) &&
> +	    ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE &&
> +	    !atomic_read(&chip->shutdown))
> +		creative_aex_set_dsd_mode(chip, ep->iface, AEX_DSD_MODE_PCM);
> +}

Separate the stuff needed for your device from this entry point.

That is, it's OK to have a form like:

void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep)
{
	if (is_buggy_device_foo(ep))
		buggy_device_foo_close_quirk(ep);
	else if (is_buggy_device_bar(ep))
		buggy_device_bar_close_quirk(ep);
	....
}

then you can keep the device-specific code in a single place.

I'm planning to split the quirks.c (also mixer quirks) into several
per-device files (likely with some quirk_ops table of callbacks), and
a form like the above make easier for such a transition.

> +/*
> + * snd_usb_dsd_audioformat_quirk() is called from stream.c for devices that
> + * take native DSD on an altsetting that carries PCM as well, but only at
> + * some of its rates.  It returns a copy of @fp with the DSD format and
> + * these rates, or NULL.
> + */
> +struct audioformat *
> +snd_usb_dsd_audioformat_quirk(struct snd_usb_audio *chip,
> +			      const struct audioformat *fp)
> +{
> +	static const unsigned int aex_dsd_rates[] = { 88200, 176400, 352800 };
> +	struct audioformat *dsd, *ret = ERR_PTR(-ENOMEM);
> +	unsigned int i, j, rate;
> +
> +	if (!creative_aex_dsd_iface(chip, fp->iface) || fp->altsetting != 3 ||
> +	    !(fp->formats & SNDRV_PCM_FMTBIT_S32_LE))
> +		return NULL;

Ditto.  Split the entry point and the device-specific code.


thanks,

Takashi
