Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139279;
	b=XWZ5WczBlAnTLCBhzOArNUCHAFaE/lTsV6sJSW83gyknVp0J+EPXmUuf078jd8bH7Dic
	 HuRL0BM6Ed+6v9XlsCSXRAQpXCxrXBSfqEf/WMAdi+pmzTkO6mKQWZ9a6F4uk983wHL22
	 VVMWdm1KXiUlSPh9kUJdYEdTFXRFgO9Ht9YsvJgNYRn8LpQrR97eABNyqcHgMtf/0pOXm
	 /MbNlwmdNZPbJ+qmgnvEN0wHb7/spG57GaAdQn6EeFJSG2hrNYzyiLmZKZNTLWknmdY9t
	 1y2PgiZ3LFNnjnyANRGpaXVBRp6sTaudcx0wWwv6Yw1RTIrGq70PyRlSGAhdJ9G/vCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GLZp6HqI41HNVuNwO06RiN0T2Rs796ZraB3EiThRhm8=;
	b=Y8m7nSUrmH+IfsTkxNsVVCzmhyVvIVXDNNeyhkiT9v2I7AYfOqRkmeKrPwwrAkfQ8+tW
	 qkWEEBx99FXMx3ovpb9fRGX15DMJhkVl6t1JgbvN41GVLx7vL6VstB0G+9KLcxXFbb2kj
	 eBQ/QqbzJ5UstRJjn0bgG1Q/9M726nrpC4Lhe3LZnJktSxOUTldul/BymWUtdTt+pf92N
	 1dDI+9y1zomFU4IbE4eXPXpqAUwJaO+mTvWqGCQldDcaBpYpNtlah0Q8ox4yspkd5pwcE
	 6TFQjpxxVJxAy/vQmXJ023pX7o9hqcUggzFjk2/x0hbqGdBox5C318UJqW3DBt8DANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxL1cRdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378D2606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxL1cRdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C829C1F00936;
	Sun, 13 Dec 2026 05:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797139278;
	bh=GLZp6HqI41HNVuNwO06RiN0T2Rs796ZraB3EiThRhm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxL1cRdxZzRsCqnz3WJJa+irDJSYok0ssnOwL1GDbhlVNyYoFH8XiQwrkGGygqj4M
	 hLD0/mzCWuecmP3sTxfpTXfLTNVNz5N+5HZAVJIm0J2pZ22g8jrvHuU06P0Yj7AEx+
	 JqYbbv80sl6Knl2pU7S7GYRSe1ImMS5H1ZN/D0mq7zqn2atcN1hqnqQegjR/InsYIW
	 IKdLlSqIOWDPNT93UoZYkpYSHzhnNh6McjXWYbb/JRAE8naWUC5GmjN4gYEMlxJpTo
	 NXDaooafy9D8qBYilCVsZfomEQqT2yh2r7iWrF7gNR61UStKXEU25no9hPqC3hkVKh
	 gsWyo3vxbim8g==
Message-ID: <sashiko-outbox-266309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/22] ALSA: mixer_audient: add control value caching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213050334.4145299-15-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-15-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:21:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: race on elem->cached with
  snd_usb_mixer_interrupt_v2()
--

commit 0d44747fa11ac00abc261d9efc1a2514d055c318
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: add control value caching

This commit adds control value caching to the Audient USB mixer driver in
preparation for iD14 support, enabling caching on SND_AUDIENT_TYPE_MIXER,
wiring controls into mixer->id_elems for UAC2 status interrupt invalidation,
and serializing control callbacks with mixer->lock.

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
Can snd_usb_mixer_interrupt_v2() race with elem->cached here and leave a
stale value cached?

snd_audient_add_ctrl() now populates elem->head.id and elem->control, wiring
these controls into mixer->id_elems so UAC2 status interrupts invalidate
elem->cached from URB completion context without holding mixer->lock:

CPU0                                 CPU1 (<softirq>)
snd_ctl_audient_integer_get()
  guard(mutex)(&mixer->lock)
  snd_audient_raw_get_one()
    snd_audient_get_cur(...)
                                     snd_usb_mixer_interrupt_v2()
                                       clear_bit(channel, info->cached)
                                       snd_ctl_notify(...)
    set_bit(cidx, elem->cached)      <-- re-marks stale value as cached
    elem->cache_val[cidx] =3D val

Because snd_audient_get_cur() sleeps while the USB transfer is in flight, a
status interrupt can clear the bit and notify userspace before process
context sets it again and writes the pre-interrupt value.

Cached readable controls such as SND_AUDIENT_TYPE_MIXER then return the
stale value until another write or interrupt occurs.  The same race exists
in snd_audient_raw_set_one() around snd_audient_set_cur().

On a channel-0 status interrupt, snd_usb_mixer_interrupt_v2() also calls
bitmap_zero(info->cached, MAX_CHANNELS + 1).  Since MAX_CHANNELS + 1 is 65,
bitmap_zero() runs a non-atomic memset() concurrently with test_bit() and
set_bit(), causing a data race even for uncached controls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050334.4145=
299-1-mrwillporter@gmail.com?part=3D14
