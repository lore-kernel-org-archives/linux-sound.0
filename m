Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867886;
	b=wlfs17QHbwMvJxfqQX6qaJAnsYiWCTj3ifb9nc4U1BLQviadxJL1964hY+SAg6WgzP5n
	 fWFFEKVfKQtjZpAcXEXTnkcl0Gns2bDoEAP4uPNJksycmiK1ubYoC/DZwharv8HxCQUKZ
	 MgUE/pszW3T7Ia0GcO7lT8Su9hIei08SEuikYOv+Ri1PhI+hjajLsao40vZhd9+S6TsOg
	 tYaso+d4Sl2JJ2brLXDp79DMZW8/wKfZ7qE6w5H9hGjtizBfSvcS0kIUR2Q5TrLOsFbTi
	 QfNbCPyEcl0/CILCWTWOyXJFquGujIxKTG3hG+gvDcJ7Jeb8/yuNXc1147lMIhFgWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jAeg6SBiNKNQ2cjeJZzzBkcqkFKDaW0UP2uai8aWvU4=;
	b=1tHtEjGkglLctRCMJKTq5+AAbIMNbeaUP3OJocZn3vQNWwriWsOgbZJ5zScBpyHugg06
	 S8CgkyMnocnbOCjJDNVD0osak04+68XfMHPIyqFAkRE8903llBEpp7j1Swg4uCPpWhVld
	 NMO+cXGxx4d5g1ju/A0DGQvxh5k4tS7Z7zh3SG9N4TCdI4qa9/LmVlcgGMaJsr6Dr5K5q
	 xsJvCzK8lXNtSnXdVXaK40J5gFBPsHOQDIBRDzzpLCLskcxkBXBB2291PYafwc+C1xCHT
	 i3ELht0AlDKGP7Vw92pGSvjBWPd5RNuL1xb8Apx1gCj29/he0y4+82kKujGYAL79zYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JTHl//sT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4945606A31A;
	Mon, 21 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTHl//sT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DD91F000D9;
	Mon, 21 Dec 2026 15:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867886;
	bh=jAeg6SBiNKNQ2cjeJZzzBkcqkFKDaW0UP2uai8aWvU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JTHl//sTko5F2qJul2QiQl4uW1BooqiWOAtmlSsgl7TxFdbIWa6BCBldut8q0YVNM
	 Ma62inE3g+AmgCTLddTF0nRP4CusKVkB8TRH9yE0zovBBl5e7/Kac8bQi9KT+ihPUM
	 Kb5gxmYlUnbsZ19hKyFUp8cHGW861Yuq2OHaanRzm5P9bX9vY0inNPGSe4wQTMX34j
	 ESwV8Tsl5wCxPMRoNb+ifS9/yAjmIebEYwCG+OmWJVkUDS2T+XyOYhg/oIfKpvZfAv
	 o9AJbSiurpeIMznN7KIk0P//Y8zo26VYtwWcR4mFax0lPqq7iheMSH5C9Mdrb/wcti
	 H9d/gLGFsBIHg==
Message-ID: <sashiko-outbox-281893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/8] ALSA: usb: babyfacepro: add routing flags and
 varispeed pitch
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-5-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-5-ismail@ismailbahloul.com>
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
Date: Mon, 21 Dec 2026 15:44:45 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: wIndex 0x1000 masks AN1/2 link bit in
  BF_REQ_PREAMP
- [Medium] ALSA: usb: babyfacepro: bf_dim_apply() omits
  bf_preamp_commit() after 0x17
- [Medium] ALSA: usb: babyfacepro: bf_pitch_put() leaves staged DDS
  banks on error
- [Low] ALSA: usb: babyfacepro: redundant dim_saved[] and duplicated
  write helpers
- [Low] ALSA: usb: babyfacepro: multi-write controls skip hardware
  rollback on error
- [Low] ALSA: usb: babyfacepro: DIM state asymmetry and redundant
  dim_saved[]
- [Low] ALSA: usb: babyfacepro: bf_cold_init() duplicates
  bf_settings_write()
--

commit 44acaebb2669083bcd2e43251988a6727e2dc3b9
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add routing flags and varispeed pitch

This commit adds ALSA mixer controls for loopback, AN 1>2, sample clock
source, optical output format, AN1/2 input link, MS processor, DIM, stereo
source width, FX send, and varispeed pitch on the RME Babyface Pro, along
with state replay in bf_state_apply_flags().

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index 4809c31ce87da..d3151cbd53c21 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> @@ -1153,3 +1247,704 @@ int babyface_create_preamp(struct snd_usb_babyfac=
e *chip)

[ ... ]

> +	/* The DDS quad is a ratio on top of the family rate, the same at
> +	 * every sample rate; bf_pitch_write() sends it with the settings
> +	 * keepalive that commits it.
> +	 */
> +	ret =3D bf_pitch_write(chip, p);
> +	if (ret < 0)
> +		return ret;
> +	chip->pitch =3D p;
> +	return 1;
> +}

[Severity: Medium]
Can a mid-sequence USB error here leave staged DDS banks in hardware?

bf_pitch_write() writes DDS banks 0..3 before calling bf_settings_write()
to commit them.  If bank 3 or bf_settings_write() fails after bank 2 is
written, chip->pitch stays at the old value while the next unrelated
bf_settings_write() (such as a clock-source change) commits the rejected
pitch, and re-applying the cached pitch becomes a no-op.  Re-sending
bf_pitch_write(chip, chip->pitch) on failure would keep hardware and cache
in sync.

[ ... ]

> +static int bf_link_put(struct snd_kcontrol *kctl,
> +		       struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	bool linked =3D ucontrol->value.integer.value[0];
> +	u16 v;
> +	int ret =3D 0;
> +
> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;
> +	if (linked =3D=3D chip->linked)
> +		return 0;
> +	v =3D (linked ? 0x0400 : 0x0000) | (chip->an12 ? 0x1000 : 0x0000);
> +	ret =3D bf_vendor_write(chip, BF_REQ_PREAMP, v, 0x1000);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Does passing wIndex 0x1000 mask out the AN1/2 link bit (0x0400) on the
hardware?

As in snd_bbfpro_ctl_update() in sound/usb/mixer_quirks.c, vendor request
0x17 uses wIndex as a per-bit write-enable mask, so bit 10 is never updated
when wIndex is 0x1000.  bf_an12_put() and bf_state_apply_flags() use the
same 0x1000 mask, preventing AN1/2 Link Switch toggles and state restore
from taking effect while chip->linked diverges from the device.  Passing
0x1400 (or 0x0400 when writing link alone) would enable bit 10.

[ ... ]

> +int bf_dim_apply(struct snd_usb_babyface *chip, bool on)
> +{
> +	bool old =3D chip->dim;
> +	bool muted =3D chip->muted[1];
> +	u16 step_l, step_r;
> +	int ret;
> +
> +	lockdep_assert_held(&chip->mutex);
> +	if (on) {
> +		chip->dim_saved[0] =3D chip->master[1][0];
> +		chip->dim_saved[1] =3D chip->master[1][1];
> +	}
> +	chip->dim =3D on;
> +	step_l =3D on ? chip->master[1][0] : chip->dim_saved[0];
> +	step_r =3D on ? chip->master[1][1] : chip->dim_saved[1];
> +	ret =3D bf_vendor_write(chip, BF_REQ_GAIN,
> +			      bf_out_reg8(muted, on, step_l),
> +			      BF_REG_MASTER_8 + 2 * 1);
> +	if (ret < 0)
> +		goto out;
> +	ret =3D bf_vendor_write(chip, BF_REQ_GAIN,
> +			      bf_out_reg8(muted, on, step_r),
> +			      BF_REG_MASTER_8 + 2 * 1 + 1);
> +	if (ret < 0)
> +		goto out;
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +			      bf_out_reg16(muted, on, step_l),
> +			      BF_REG_MASTER_16 + 2 * 1);
> +	if (ret < 0)
> +		goto out;
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +			      bf_out_reg16(muted, on, step_r),
> +			      BF_REG_MASTER_16 + 2 * 1 + 1);
> +	if (ret < 0)
> +		goto out;

[Severity: Low]
Is chip->dim_saved[] redundant with chip->master[1][]?  Every Phones master
writer already keeps the un-dimmed level in chip->master[1][] and mirrors
updates into chip->dim_saved[] when DIM is active, so bf_dim_apply() could
read chip->master[1][] directly and reuse bf_master_write(chip, 1, ...)
instead of duplicating the four register writes inline.

> +	ret =3D bf_vendor_write(chip, BF_REQ_PREAMP,
> +			      on ? 0x2000 : 0x0000, 0x2000);
> +	if (ret < 0)
> +		goto out;
> +	return 0;
> +out:
> +	chip->dim =3D old;
> +	return ret;
> +}

[Severity: Medium]
Should bf_dim_apply() call bf_preamp_commit(chip) after this BF_REQ_PREAMP
(0x17) write?

Every other 0x17 writer in the driver follows with bf_preamp_commit()
because the 0x21 commit value for IN3/IN4 Boost is not persisted.  Omitting
it when toggling Dim Switch or resuming with DIM active can silently
degrade Boost to -10dBV while chip->ref_level[] still reports Boost.

[ ... ]

> +	old =3D chip->xwidth[src];
> +	chip->xwidth[src] =3D w;
> +	for (out =3D 0; out < 6; out++) {
> +		ret =3D bf_xpoint_write(chip, out, src, chip->xpoint[out][src][0],
> +				      chip->xpoint[out][src][1]);
> +		if (ret < 0) {
> +			chip->xwidth[src] =3D old;
> +			return ret;
> +		}
> +	}
> +	return 1;
> +}

[Severity: Low]
If bf_xpoint_write() fails partway through the six outputs, does returning
without rewriting the earlier outputs leave hardware and cache out of sync?

Because the device has no readback and writing the cached value back
short-circuits as a no-op, partial USB errors in bf_xwidth_put(),
bf_dim_apply(), bf_fx_send_put(), bf_loopback_put(), bf_an12_put(), and
bf_link_put() leave torn register state on the device, unlike
bf_master_put(), bf_mute_put(), and bf_ms_put() which roll back on error.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index f27860fae64e0..e474e56b3c6e2 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> @@ -225,8 +238,12 @@ int bf_cold_init(struct snd_usb_babyface *chip)
>  	r =3D bf_rate_lookup(chip->rate);
>  	if (!r)
>  		return -EINVAL;
> -	ret =3D bf_vendor_write(chip, BF_REQ_KEEPALIVE,
> -			      (bf_rate_family(r) << 4) | BF_SETTINGS_CLOCK_INTERNAL,
> +	w =3D (bf_rate_family(r) << 4) |
> +	    (chip->clock_optical ? BF_SETTINGS_CLOCK_OPTICAL :
> +				   BF_SETTINGS_CLOCK_INTERNAL);
> +	if (chip->optical_spdif)
> +		w |=3D BF_SETTINGS_OPTICAL_SPDIF;
> +	ret =3D bf_vendor_write(chip, BF_REQ_KEEPALIVE, w,
>  			      BF_REG_KEEPALIVE_INIT);

[Severity: Low]
Could bf_cold_init() share a small settings-word helper with
bf_settings_write() instead of duplicating the clock_optical and
optical_spdif bit composition inline?  Otherwise a future flag added to
bf_settings_write() will be silently omitted from bf_cold_init().

> @@ -297,6 +314,63 @@ int babyface_restore_state(struct snd_usb_babyface *=
chip)

[ ... ]

> +	/* Re-apply an engaged DIM.  bf_dim_apply() rebuilds dim_saved
> +	 * from the Phones master, which is still zero on a fresh chip,
> +	 * and keeps the mute state on top of the -20 dB step.
> +	 */
> +	if (chip->dim) {
> +		ret =3D bf_dim_apply(chip, true);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should bf_state_apply_flags() also clear the hardware DIM flag
(BF_REQ_PREAMP, wIndex 0x2000) when chip->dim is false, as it does for
loopback, AN 1>2, AN1/2 link, and FX send?  Also, the comment says the
Phones master is still zero on a fresh chip, which contradicts
babyface_probe() calling babyface_write_default_mixer() beforehand.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D4
