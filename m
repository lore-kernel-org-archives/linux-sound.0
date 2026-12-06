Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578128;
	b=sxMHX4+4Glkrj7LFycLUQcq2rO2eQ4iosTtS+g88FMZjdwZeOOU3lrPWQxGH98ZD5iww
	 KYFuoeyvpOrKQjOeQmCy2jML5ojbWTA8r1qkOOHsJfO09pdF5ZvuGOtw7vI3IwSD2m+8L
	 GEDm3Pqle0dZW67xSUqaxycxzjpTOtZI/j9xAonl6ors9OBdXCxc35pe5gsMw74bXt14A
	 /7Xb1TP4ho0DTyunwi9hbuebDkvKaxIbshwdUIpcRCp5/Jq5rOLmeEuMoYfT4y4ARzV2I
	 0Gso5rG+L1/Gu0zMS42UZsQZmAcFaaVmp0ML8Nn3/xWbn+WXS7RbZOlSIRYQt0QOy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iepAlHoYf57soVcdd/NbH2Go0vC6MzB3axs4wVVSEhU=;
	b=Cumn0t9inWMz/OKhCX4n//HBbCtiFS6SGOAnrDH5HpAtMzoOytWx++rYjS6v5AqpSHCB
	 GU3nWgMqwM7CVnRGTQ9mt5GbiiienejCbzb15BwKZj9PI9tuxqqUEcpYRhLr8uws3jOMM
	 skVkby5EX7CrgkQArsLVodNrdnC9k8HCrszacRi5Oh8iR4eO4C0b9JUPry/TssxKwdtId
	 vRAwxJ+wNhW0D7kds1NBoWMXvikP06wZ/W8sFjMdIh401f/d2DJreymFROEIbezYyvtl7
	 h4p/vRY2dTw9tV/ELWsbThmvGFlXcrgcX7iGwE6hYeKieIDe/MNrzHGzuptU0VucZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTCUQG2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A562606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTCUQG2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429F21F0093B;
	Sun,  6 Dec 2026 17:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578128;
	bh=iepAlHoYf57soVcdd/NbH2Go0vC6MzB3axs4wVVSEhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PTCUQG2FPOnyoUHjsc9AmZlyueC4jjcwvaKNQTt41mG/GrIL/o/Tj0pzV9x/XPFFo
	 JPef36LLBmo7lwRY+dkCF4u5ECZdXZQf54WriawW9anMmx9al/1r94AcU50vFhKmdr
	 52cKOW4wIBmqARlfdUckhqCPpMYFRpib6cuAp1KGbKErfQ9Bj55ib0vTKfcD9iKTcv
	 0F/azfdUsDeetUwp7dynfu6WREBAg8DItzAZTRqhqGdg56WFsVE1g+CFaQf72kMHnJ
	 qwldoWD9A7XF41HhAREdPJa8X0FVEsw37DDeqoUcQWkArhY8UZxLykvNZsof3v3GeH
	 MztmXTks5EvxA==
Message-ID: <sashiko-outbox-252651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/21] ALSA: mixer_audient: add control value caching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-15-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-15-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:28:47 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: usb-audio: missing resume handler for cached Audient
  controls
- [Medium] ALSA: usb-audio: race on elem->cached with
  snd_usb_mixer_interrupt_v2()
- [Low] ALSA: usb-audio: incomplete commit message omits EVO4 behavior
  changes
--

commit 0d97ea070f7de83b0f69f7bddcee4e94a68e260c
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_audient: add control value caching
>
> In preparation of id14 support, add control value caching.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Co-developed-by: Will Porter <mrwillporter@gmail.com>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
This isn't a bug, but the commit message doesn't explain why caching is
needed (serving reads on GET_BROKEN controls and avoiding redundant
GET_CUR transfers).

It also omits significant changes affecting existing EVO4 hardware:
enabling SND_AUDIENT_CTYPE_FLAGS_CACHE on SND_AUDIENT_TYPE_MIXER,
dropping SNDRV_CTL_ELEM_ACCESS_VOLATILE for cached controls, wiring
interrupt invalidation, and adding mixer->lock serialization.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index bdfcb7fcf531b..6c625b4734c47 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -304,43 +325,55 @@ static int snd_audient_raw_get_one(struct usb_mixer=
_elem_info *const elem,
> =20
>  	*value =3D val;
> =20
> +	set_bit(cidx, elem->cached);
> +	elem->cache_val[cidx] =3D val;
> +
>  	return ret;
>  }
> =20
> -static int snd_audient_raw_set_one(struct usb_mixer_interface *const mix=
er,
> +static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const ele=
m,
>  			const struct snd_audient_ctrl_type *const ctype,
> -			const u8 cidx, const u32 value)
> +			const unsigned int cidx, const u32 value, bool force)
>  {
> +	struct usb_mixer_interface *const mixer =3D elem->head.mixer;
>  	int ret;
>  	u32 val;
> =20
> -	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
> +	if (cidx >=3D MAX_CHANNELS)
> +		return -EINVAL;
> +
> +	if (force) {
>  		val =3D !value;		/* just make it different */
>  	} else {
> -		ret =3D snd_audient_raw_get_one(mixer, ctype, cidx, &val);
> -		if (ret < 0)
> +		ret =3D snd_audient_raw_get_one(elem, ctype, cidx, &val);
> +		if (ret =3D=3D -ENODATA)	/* GET_BROKEN and not cached yet */
> +			val =3D !value;	/* just make it different */
> +		else if (ret < 0)
>  			return ret;
>  	}
> =20
> -	if (val !=3D value) {
> +	force =3D force || (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
> +
> +	if (force || (val !=3D value)) {
>  		__le32 buf =3D cpu_to_le32(value);
> =20
>  		ret =3D snd_audient_set_cur(mixer, ctype, cidx, &buf);
>  		if (ret < 0)
>  			return ret;
> =20
> -		return 1;
> +		set_bit(cidx, elem->cached);
> +		elem->cache_val[cidx] =3D value;
>  	}
> =20
> -	return 0;
> +	return val !=3D value;
>  }

[Severity: Medium]
Can elem->cached race with UAC2 status interrupt invalidation in
snd_usb_mixer_interrupt_v2()?

snd_audient_add_ctrl() sets elem->head.id, elem->control, and
elem->get_cur_broken for snd_usb_mixer_interrupt_v2(), which runs in
URB completion context without mixer->lock and clears info->cached.  An
interrupt arriving during a control transfer can be overwritten:

CPU0 (process)                      CPU1 (URB completion)
snd_ctl_audient_integer_get()
  guard(mutex)(&mixer->lock)
  snd_audient_raw_get_one()
    snd_audient_get_cur()
                                    snd_usb_mixer_interrupt_v2()
                                      clear_bit(channel, info->cached)
                                      snd_ctl_notify(...)
    set_bit(cidx, elem->cached)  <-- overwrites invalidation
    elem->cache_val[cidx] =3D val

For readable cached controls like SND_AUDIENT_TYPE_MIXER, this leaves a
stale value in elem->cache_val[cidx] indefinitely, including on the read
triggered by snd_ctl_notify().

For channel 0 interrupts, snd_usb_mixer_interrupt_v2() also calls
bitmap_zero(info->cached, MAX_CHANNELS + 1), which uses non-atomic
memset() because MAX_CHANNELS + 1 is 65.  This creates a data race with
set_bit() and test_bit(), even on non-cached controls.

[ ... ]

> @@ -540,13 +591,30 @@ static int snd_audient_add_ctrl(struct usb_mixer_in=
terface *mixer,
>  		return -EINVAL;
>  	}
> =20
> +	elem =3D kzalloc_obj(*elem);
> +	if (!elem)
> +		return -ENOMEM;
> +
> +	elem->head.mixer =3D mixer;
> +	elem->channels =3D ctrl->channels;
> +	elem->head.id =3D ctype->unit;
> +	elem->control =3D ctype->sel;
> +	elem->get_cur_broken =3D (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
> +			&& (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
> +
> +	/*
> +	 * A failed probe transfer must not fail the card: warn and keep the
> +	 * control.
> +	 * We don't initialize the cache: This will be done implicitly when
> +	 * the control is first successfully accessed.
> +	 */
>  	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
>  		int i;
> =20
>  		for (i =3D 0; i < ctrl->hwchannels; i++) {
> -			int ret =3D snd_audient_raw_set_one(mixer, ctype,
> -							  ctrl->val_offs + i,
> -							  ctype->init);
> +			ret =3D snd_audient_raw_set_one(elem, ctype,
> +						      ctrl->val_offs + i,
> +						      ctype->init, true);
>  			if (ret < 0)
>  				usb_audio_warn(mixer->chip,
>  					       "%s: cannot set channel %d (%d)\n",

[Severity: Medium]
Should cached Audient controls register an elem->head.resume callback?

elem is zero-allocated and elem->head.resume is left NULL, so
snd_usb_mixer_resume() skips these controls on suspend/resume and USB
reset-resume.  If a bus-powered Audient device loses power or resets,
elem->cached retains stale pre-suspend values.

Subsequent reads return stale values, and writing the same value (e.g.
via alsactl restore) sees val =3D=3D value in snd_audient_raw_set_one() and
skips snd_audient_set_cur().  Controls with
SND_AUDIENT_CTYPE_FLAGS_INIT_HW are also not re-initialized on resume.

Adding an elem->head.resume handler that restores cached or init values
with force =3D true (or clears elem->cached for readable controls) and
returns 0 on USB errors would keep hardware and cache in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D14
