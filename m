Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431392;
	b=PTKCa3eofCBxfnsgAyUa+XdpS+EMLPjGxsT6npQvelEYTpYnXqL13MF06M0Qun1sScT7
	 xV4Zg42TmVoJeBBgL+2eBTIfH/xaPxRT4RcMvInJDdcWkp2RZQ/8meQat6rH4ZvoW5a55
	 cbYcb12hQSeuVVJ+0SNQLCrHqCjIwgJW0t52zBZAN/f1r9VvaJ4mlsrycJzw2Zb95qqZ1
	 KgcSrX9UsNStFbMsMHvaWBgwmvFgKrLYcFfwsrgfysDAiT83G+XLDSCDEP0OLyCS7tKHZ
	 GksOaPi3v1JRxD2ixx7DdeY7mNg5CCJ8t4mD0wQQI95A2RIMiejAru591Wv+5Cc4w/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KObOa2ZXdVDQX+V6SUV+/LWdCdWDcIMMpdjED8gfsL0=;
	b=lvyXVN957R183rkKPXtnWuHOC0z9Osa3ahyIBQQHfoTEfkMEzr2tg+jfa8vyJBdL5vRO
	 3ChvIrfV+IQRyQ+aKnjfHBdveQl97zbqW+TqU5RBbD+2kDOY80W7ZdBS6h4mq3jtXvwyc
	 eo4tHUGNO/EwIEwsuNtyCNrymuPPFfWLGKgtHuu+dhiVPvBk7eCK0ePFP2o0i0kAXSN5F
	 xQrH1a4tDwHwdfrIasUCkFU7L5C09kd/X7MLYaShamBDgG4+dK7+P9lNSYieXZqZyiksz
	 YHddWH31NoAOrUhEPTA6sky1e/XwcaB5yipQKerSRlahBhOufwb+hjPXzkdTEBnlrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6ihdwOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A98606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6ihdwOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFCE1F01562;
	Wed, 16 Dec 2026 14:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431392;
	bh=KObOa2ZXdVDQX+V6SUV+/LWdCdWDcIMMpdjED8gfsL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A6ihdwOv84pq+oT+cGlSVLkQ9Dqxa54/qUfrMZzpTIQikigQEw5wYGDSl2VGQrRo8
	 YzjQfKRHUAFdWPidzuJoUjlt0smkMyksLmfcN3GvTgFm46ctfxOqjg4MpyRfy+5GzQ
	 kX2TVbEzyfowmYM9GRCbIDFXZTz5jm+VAaO4QhLrS23Y0p+bMCOUG0qgZSgIInO81f
	 mgJpcD3h/XTEXp7yQB4pJK+zsUDiKIDlQxh0jwdRnifsWHrm6y8xysWDBhuXPKZF29
	 1iwNqQixpZXADC2ZFeiiy0PG3EJhmAMd/gnaZlK6T0Sme7q96EKyE2YcyEjKy+aVdT
	 ghsks0F2URVOA==
Message-ID: <sashiko-outbox-273220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/22] ALSA: mixer_audient: add control value caching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216140510.908450-15-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
 <20261216140510.908450-15-mrwillporter@gmail.com>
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
Date: Wed, 16 Dec 2026 14:29:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: usb-audio: race on elem->cached with
  snd_usb_mixer_interrupt_v2()
- [Low] ALSA: usb-audio: Audient cache hits still autoresume suspended
  USB device
- [Low] ALSA: usb-audio: shared unit 0x3C and channel 0 cause over-broad
  invalidation
--

commit 3a9b5d4dc586e3e72ae58804267bdf5bdd502312
Author: Christian Ruppert <arc@gmx.li>

ALSA: mixer_audient: add control value caching

This commit adds control value caching to the Audient USB mixer driver
and enables it for the EVO4 mixer controls, dropping the volatile flag on
cached controls and serializing transfers and cache accesses under
mixer->lock.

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
Can elem->cached race with snd_usb_mixer_interrupt_v2() and lose cache
invalidations?

snd_audient_raw_get_one() and snd_audient_raw_set_one() sleep on USB
control transfers under mixer->lock and then unconditionally set
elem->cached, while snd_usb_mixer_interrupt_v2() clears elem->cached in
URB completion context without taking mixer->lock:

CPU0                                CPU1 (<softirq>)
snd_ctl_audient_integer_get()
  guard(mutex)(&mixer->lock)
  snd_audient_raw_get_one()
    snd_audient_get_cur() -> old
                                    snd_usb_mixer_interrupt_v2()
                                      clear_bit(cidx, elem->cached)
                                      snd_ctl_notify(...)
    set_bit(cidx, elem->cached)     <-- invalidation lost
    elem->cache_val[cidx] =3D old

When the interrupt arrives before set_bit(), the invalidation is lost and
a cached readable control such as SND_AUDIENT_TYPE_MIXER keeps serving
the stale value to userspace, including on the read triggered by
SNDRV_CTL_EVENT_MASK_VALUE.  The commit message acknowledges this race
and defers a fix to a separate RFC.

In addition, when a status interrupt arrives for channel 0 (used by
Mic 1 Capture Volume left), snd_usb_mixer_interrupt_v2() calls
bitmap_zero(info->cached, MAX_CHANNELS + 1).  Because MAX_CHANNELS + 1
is 65, bitmap_zero() executes a non-atomic memset() concurrently with
atomic test_bit() and set_bit() in process context, causing a KCSAN data
race that also affects uncached controls since set_bit() runs
unconditionally.

[ ... ]

> @@ -353,13 +386,17 @@ static int snd_ctl_audient_boolean_get(struct snd_k=
control *kctl,
>  	CLASS(snd_usb_lock, pm)(mixer->chip);
>  	if (pm.err < 0)
>  		return pm.err;
> +	/* serializes the transfers and the cache, also between gets */
> +	guard(mutex)(&mixer->lock);

[Severity: Low]
Does acquiring CLASS(snd_usb_lock, pm) here wake a runtime-suspended
device even on cache hits?

snd_ctl_audient_boolean_get(), snd_ctl_audient_boolean_set(),
snd_ctl_audient_integer_get(), and snd_ctl_audient_integer_set() all call
snd_usb_lock_shutdown() -> snd_usb_autoresume() before checking
elem->cached.  Reading a cached control or writing an unchanged value
while the device is idle and runtime-suspended synchronously resumes
every USB interface and then autosuspends it again.

Checking elem->cached under mixer->lock first and deferring
CLASS(snd_usb_lock, pm) to the USB transfer helpers, as sound/usb/mixer.c
does in request_get_ctl_v2() and snd_usb_mixer_set_ctl_value(), would
avoid the unnecessary wakeup.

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

[Severity: Low]
Will sharing unit 0x3C and selector 0x01 across all
SND_AUDIENT_TYPE_MIXER controls cause over-broad notifications and cache
flushes in snd_usb_mixer_interrupt_v2()?

All six EVO4 mixer controls are linked into mixer->id_elems[0x3C] with
elem->control set to 0x01, so any UAC2_CS_CUR status interrupt for unit
0x3C sends SNDRV_CTL_EVENT_MASK_VALUE for every sibling mixer control
regardless of which channel changed.

Moreover, Mic 1 Capture Volume uses hardware channel index 0
(val_offs =3D 0), which snd_usb_mixer_interrupt_v2() treats as the UAC2
master channel and handles with bitmap_zero(info->cached, MAX_CHANNELS + 1)
across every matching control, flushing all cached mixer channels instead
of just one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216140510.9084=
50-1-mrwillporter@gmail.com?part=3D14
