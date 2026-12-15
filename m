Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351962;
	b=v/wLW7Ll947GiZLD0kEvc+Pleihn4gEywR3y0XfoMAzbhuOJ5tTgKKqmjSYmHN4sWoZz
	 RnLFGEELLqWXCkQdkbs8zThUt6XANuVyOWxTjDmtAWcVdAnq5qyF8ITyzftD7AhJeLKz2
	 PdCdDALt1s4ubuuP2vjW1gffrzy6RyFJzTjr+jn1kpVz5jdrw1zhGbOKJbOStjkuHvb1v
	 vbUfJx3dtlhe4R0/3Uyj3Ni0fEAb4Ou0d2/UVuud4xf02ivdPzPPiN+itZU0oZXNIGKnp
	 kHQkgai7uwduyXd2h0pyDDv2Z0xeIKy7dv2cI+ovfCS1FQJiiGpzzfZJTFxhYjliWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/IlrQFyjF1zmMpaedrDSGn2wMcbvjU+9kmBKdrLSsDU=;
	b=ztx7EMgQ4oGp+g4oAGpbqFZ+ASUrRa8Ba9W3ZA6rtV6dz5KIznCDyAALTELPWxuptUdL
	 MPDdooE690korG5Q4nCZKrNb8TKtr8hntfHPsUf9WjMXnGiO/dlcAsTvfiV9Mi66q7lmC
	 v3+MEb7k+X65AWgMmm/p/4uBf4wt/FPLJYH4xfxg4L8oUBTPVrfGEOti3vdVhF2Zd54ZO
	 jE5w2OVye2PKsBZYxPbUbacvKmRZ7pW2dF/scN+RYnATWbn+kApj1IjnMszsZRiXEYjbw
	 QEQUwSSswGQ6F8U+RPul8lggNnRCw8kzHuXn5Sh/4ZIUcggddJUw+RX/2GMWb2i9UVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmnDy0SM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36253606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 16:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmnDy0SM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05B21F00936;
	Tue, 15 Dec 2026 16:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351962;
	bh=/IlrQFyjF1zmMpaedrDSGn2wMcbvjU+9kmBKdrLSsDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmnDy0SMxinwm9qdT78kXLJ+Azw1RiNCVkMxjC6HXdcF/dn42xNxKPn/0+XWgUo0J
	 xZbsXif2j1Zh/semYgnYBAM21J3ndHhVjgWnfPHbAJyy32FPMyOT3Y5ZQgM5gx4DNP
	 JMJCk5Z2r0fzShAa1p8vwGAH12/qmDGysZZ7AjkR2DGyvdUUoJKPLTlLN0p7/Jxy1g
	 3en51+J8LKrkk+x8cSeH/tiOZstr4cB+jGIsSA/7t+6dZfjc+EErNat+Ou8YyakZZq
	 0GQ9m1ykVkxpC1YHJNVhfKNJmIJCuLfnTgNqucLzBoeP7XSMVfBeE7+nr3r3CDh7su
	 wx6TNyRmO2kdw==
Message-ID: <sashiko-outbox-271071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add output mode control for ASUS Xonar
 U7 MKII
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFydGluIExpbmRlbMO2dw==?= <lindelowmartin@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com>
References: <20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com>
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
Date: Tue, 15 Dec 2026 16:26:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: usb-audio: snd_xonar_u7mk2_output_read() breaks resume
  cache restore
- [Medium] ALSA: usb-audio: Xonar U7 MKII button changes desync with
  resume restore
- [Medium] ALSA: usb-audio: missing mixer->lock in
  snd_xonar_u7mk2_output_get()
--

commit f3888a919c54a601cc8c67054e0cd838b1bb7cb7
Author: Martin Lindel=C3=B6w <lindelowmartin@gmail.com>

ALSA: usb-audio: Add output mode control for ASUS Xonar U7 MKII

This commit adds an "Analog Output Mode" enum mixer control for the ASUS
Xonar U7 MKII to switch between speaker and headphone outputs via vendor
control selector 8 on output terminal 7.

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 6ab868182ff5d..bca67181ed7c7 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c
> @@ -848,6 +848,116 @@ static int snd_xonar_u1_controls_create(struct usb_=
mixer_interface *mixer)

[ ... ]

> +static int snd_xonar_u7mk2_output_read(struct usb_mixer_elem_info *cval,
> +				       int *val)
> +{
> +	/* the button on the device may change it: don't use the cache */
> +	clear_bit(0, cval->cached);
> +	return snd_usb_get_cur_mix_value(cval, 0, 0, val);
> +}

[Severity: Medium]
Can clearing bit 0 of cval->cached here prevent restore_mixer_value() from
restoring the output mode on runtime-PM autoresume?

When the device is runtime-suspended, snd_usb_get_cur_mix_value() ->
request_get_ctl_v2() -> snd_usb_lock_shutdown() -> snd_usb_autoresume()
runs usb_audio_resume() -> restore_mixer_value() before the read request.

Because bit 0 of cval->cached is already clear, restore_mixer_value() skips
restoring the saved mode (such as Speakers), and the read then fetches the
power-on Headphones default and overwrites cval->cache_val[0].

If snd_usb_get_cur_mix_value() fails on a USB error, it also returns early
without re-setting bit 0, so a later resume skips restoration as well.

> +
> +static int snd_xonar_u7mk2_output_get(struct snd_kcontrol *kcontrol,
> +				      struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct usb_mixer_elem_info *cval =3D snd_kcontrol_chip(kcontrol);
> +	unsigned int i;
> +	int val, err;
> +
> +	err =3D snd_xonar_u7mk2_output_read(cval, &val);
> +	if (err < 0)
> +		return err;
> +
> +	ucontrol->value.enumerated.item[0] =3D 0;
> +	for (i =3D 0; i < ARRAY_SIZE(snd_xonar_u7mk2_output_types); i++) {
> +		if (val =3D=3D snd_xonar_u7mk2_output_types[i])
> +			ucontrol->value.enumerated.item[0] =3D i;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Should snd_xonar_u7mk2_output_get() hold cval->head.mixer->lock around
snd_xonar_u7mk2_output_read()?

snd_ctl_elem_read() only takes a shared read lock on card->controls_rwsem,
so two concurrent readers can enter snd_xonar_u7mk2_output_read() at once.
Inside snd_usb_get_cur_mix_value(), set_bit(0, cval->cached) happens before
cval->cache_val[0] is written:

CPU0                                CPU1
snd_xonar_u7mk2_output_get()        snd_xonar_u7mk2_output_get()
  snd_xonar_u7mk2_output_read()       snd_xonar_u7mk2_output_read()
    clear_bit(0, cval->cached)          clear_bit(0, cval->cached)
    snd_usb_get_cur_mix_value()
      get_cur_mix_raw()
      set_bit(0, cval->cached)
                                        snd_usb_get_cur_mix_value()
                                          test_bit(0, cval->cached) -> 1
                                          *value =3D cval->cache_val[0]
      cval->cache_val[0] =3D *value           <-- data race / reads 0

On the first read after probe, CPU1 can read the initial 0 from
cval->cache_val[0] and report Speakers while the device is in Headphones
mode, or after a button press return a stale cached value.

Taking guard(mutex)(&cval->head.mixer->lock) in snd_xonar_u7mk2_output_get()
(and snd_xonar_u7mk2_output_put(), matching mixer.c) avoids this race.

[ ... ]

> +static int snd_xonar_u7mk2_controls_create(struct usb_mixer_interface *m=
ixer)
> +{
> +	struct usb_mixer_elem_info *cval;
> +	struct snd_kcontrol *kctl;
> +
> +	cval =3D kzalloc_obj(*cval);
> +	if (!cval)
> +		return -ENOMEM;
> +
> +	snd_usb_mixer_elem_init_std(&cval->head, mixer,
> +				    XONAR_U7MK2_OUTPUT_TERM);

[Severity: Medium]
Does using restore_mixer_value() via snd_usb_mixer_elem_init_std() desync
physical button changes across suspend and resume?

If the button is pressed without an accepted standard UAC2 status interrupt
(snd_usb_mixer_interrupt() drops UAC2_INTERRUPT_DATA_MSG_VENDOR messages,
and mixer->urb is inactive while suspended), bit 0 of cval->cached keeps
the old value and restore_mixer_value() reverts the button press on resume.

Even if a standard UAC2 status interrupt arrives,
snd_usb_mixer_interrupt_v2() only clears info->cached without reading the
new value, so suspending and resetting before userspace reads the control
causes restore_mixer_value() to skip restoration and revert to Headphones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-xonar-u7mk=
2-output-v1-1-9f399baafb6d@gmail.com?part=3D1
