Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431989;
	b=Xl50NLlnRxHAj5TOU5nrPTCQI5PwijnIksMgI2Z5n8D278ZAbnL0mWh8ytG6ap+VBZqu
	 z4aBNN8y9XZO2kpp6JwNki6xdd7/ypzCq7pyLvFKD4IhkH3eqoHu+YT1/hu+7rQnx9wSr
	 9nbCI4+SpM/wntNkBQQOqYbKbesPKzLO0+m0MkBB1tD2UGp/dNNgSwvx6Mcy88h2cyGps
	 XTD3ZwGBc1klfsLKkT1ZxCGcHM82ekDGxbG/0qxrBzkqmRzVh/2mNX+aCSzxExfEVO6LJ
	 mrYiqRo2ckmgusRejY9d+7ibQRmFNatwj2eTaqWnv1mOInKLlwsHlpGcd8Ymzfg4l+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P0Uj71FJm7f4IrdQ0OTJvw/zl3weISbcKvUUyLfft/c=;
	b=nH0P1l+sXmsaUzXHGrXegGJr0tEySBwU82B1Mx18dRpc3QmgzZpB7aCLmAOQAzj9ycqy
	 mI5ueI/pkmREot5ZZkGppL8MnVy//NKnSk8+vm2IqqkAtOn71OzdhYymhAVaWcl5s3cG2
	 RETaTTn1hFGz5Lw9aqE0uJ4v3Joi/NbzMEQfDOoeza4kIo7GP/UIXvWpI2DRvUHExjWlF
	 q1L9SEie2BybdpwJL+ojUCJe3vnk7Sl+cYl0TxqwezpcpZlsKN4WKnjOWw87akxN5ckht
	 wmkxUuNY6dOGE//Pghn73558gE93553UZcvi8j3Y4xtcVUtmJe+aC2GO7G9/WuJOMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIjAO0Yn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417CD606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIjAO0Yn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCB31F00936;
	Wed, 16 Dec 2026 14:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431989;
	bh=P0Uj71FJm7f4IrdQ0OTJvw/zl3weISbcKvUUyLfft/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lIjAO0Yn1xv2TbWWYpYJJ7Zly/9Z3qNFasOJQ2dhl3KY6FN4ruB1FcTfDrVmuny+G
	 9z3WlCyPU2UAGf/8tZ69euk9BwmKJ+z5oWhxMRptIz086WWuZWaiEQ5ms94wEBbrYS
	 JSwYgyDLlivhNO08cqF36ap46VyXNHWaYuct9H5mXjGa1JL+5dvy2zG5s1xpYVxtFI
	 82y/Ro6uvbAwl2mDSiqDiVO+Wcggr68AC/t6+ZDjbatGMV+u757EWkJSEcDu399uYj
	 R6GmKyHi1B3wVJskXiuR5Guk/PQ8UJL06PMEUlgfiIphesDVRE2+GvgINZxi30tDV5
	 R4Zh/wFxx+5pQ==
Message-ID: <sashiko-outbox-273235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls
 on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216140510.908450-23-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
 <20261216140510.908450-23-mrwillporter@gmail.com>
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
Date: Wed, 16 Dec 2026 14:39:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: mixer_audient: set_bit() before cache_val store races
  with resume
--

commit 5141b8b685a1ead45697c121042b5b2833c203ec
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Restore cached controls on resume

This commit adds a resume callback to restore cached Audient mixer
controls and moves mixer->lock acquisition before the PM reference in
snd_ctl_audient_get() and snd_ctl_audient_set().

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index de076f3833b17..4cfa67f10a40d 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> +static int snd_audient_resume(struct usb_mixer_elem_list *list)
> +{
> +	struct usb_mixer_elem_info *const elem =3D mixer_elem_list_to_info(list=
);
> +	struct snd_kcontrol *const kctl =3D list->kctl;
> +	const struct snd_audient_ctrl_type *const ctype
> +						=3D snd_audient_kctl_type(kctl);
> +	const unsigned int hwchan =3D snd_audient_kctl_hwchannels(kctl);
> +	const u8 base =3D snd_audient_kctl_cidxoffs(kctl);
> +	bool failed =3D false;
> +	unsigned int i;
> +
> +	if (!(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE))
> +		return 0;
> +
> +	/* no transfers after a partial disconnect */
> +	if (list->mixer->disconnected)
> +		return 0;
> +
> +	for (i =3D 0; i < hwchan; i++) {
> +		const unsigned int cidx =3D base + i;
> +
> +		if (cidx >=3D MAX_CHANNELS || !test_bit(cidx, elem->cached))
> +			continue;
> +
> +		if (!failed &&
> +		    snd_audient_raw_set_one(elem, ctype, cidx,
> +					    elem->cache_val[cidx], true) < 0)
> +			failed =3D true;

[Severity: Medium]
Can snd_audient_resume() read an uninitialized zero from
elem->cache_val[] and write it to the hardware?

Both snd_audient_raw_get_one() and snd_audient_raw_set_one() set the
cached bit before storing the value:

sound/usb/mixer_audient.c:snd_audient_raw_get_one() {
	...
	set_bit(cidx, elem->cached);
	elem->cache_val[cidx] =3D val;
}

When a runtime resume is triggered without mixer->lock (for example via
snd_usb_pcm_open()), chip->active is already non-zero before
usb_audio_resume() runs, so a concurrent snd_ctl_audient_get() returns
immediately from snd_usb_autoresume() and races with snd_audient_resume():

CPU0                                    CPU1
snd_usb_pcm_open()
  snd_usb_autoresume()
    atomic_inc_return(&chip->active)
    usb_audio_resume()
      snd_usb_mixer_resume()
        snd_audient_resume()            snd_ctl_audient_get()
                                          snd_usb_autoresume() -> 0
                                          snd_audient_raw_get_one()
                                            set_bit(cidx, elem->cached)
          test_bit(cidx, elem->cached)
          elem->cache_val[cidx]         <-- reads kzalloc zero (0)
          snd_audient_raw_set_one(..., 0, true)
                                            elem->cache_val[cidx] =3D val
            elem->cache_val[cidx] =3D 0   <-- overwrites real value

For SND_AUDIENT_TYPE_MIXER crosspoints, which are not initialized at
probe, raw value 0 is 0 dB unity gain rather than -128 dB mute, and a
read-only get can trigger this.  Unlike the stale-value race noted in the
commit message, this writes an uninitialized zero rather than an old value.

Storing elem->cache_val[cidx] with WRITE_ONCE() and
smp_mb__before_atomic() before set_bit() in snd_audient_raw_get_one() and
snd_audient_raw_set_one(), paired with test_bit_acquire() and READ_ONCE()
in snd_audient_resume(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216140510.9084=
50-1-mrwillporter@gmail.com?part=3D22
