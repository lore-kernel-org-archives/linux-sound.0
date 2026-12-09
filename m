Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839566;
	b=QxmdDS0Ol3CJnBYUMJwbtdTCGbjHwRmMVdB+ESUcn68/6fTMXsaReH8+jij38K5ux6QZ
	 PigqYPgfFrWQxYEpVXshHZctJBypKZ/9P5k7aP7XuLuC6l44bWyEcG9/aGPSkAFC0T+2u
	 bRNjq4324SwPFJPNUIyJmCgsF7AsrvIfc9oiwjd4aMg1wvqc7+JSh80icQW+6sHXqaqQq
	 meF77GgS9BaBKPcK9FUix8ntY6XRvsyfTFXnYZwclUGJlkhQgLMkOepeW7mdXy7rWa+al
	 3D9gH1+oqmEu1VpJ+rBqodcQav2CeNyWgAowX5i2eosurhvTJ+LIfxy6VqkJFeNanOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E5Rn2NRqRPvzP5LWwKUE7Z1GvSblVhE+MVX9LyC1M4A=;
	b=EAXM+OwNixOJrTcsSoJ7OhQG0VkEkMmnyahwkkykOJqRv1utw1Br8rVYBw7kpo6yj5ji
	 sfN8JKULZe/MSZo5aoxoS4efDLgTsLO0uwy/ZwhVZwEU8DVkJwL4kTqFGCwR9Ch0wmUeU
	 UmdIePAbjrV5EzQhQxqI7S0B+NpmUcRbdxaSlS/V/qcBH52UNv1onlHWEu2Z06xBAT6M6
	 PNXnvzhLkubw21O5QRNCc+VIUkqJTlSqQ8tYPXowlIoxXnSXLpYuoG6E9dwcbDFSm0VKB
	 Sg/WMsk8TcHAOxaQtTJRVQYcy1TSIsZpo5cQY59KKJ9lB4tVT7S9Pn+vhdGIum+HINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDK60Lks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF86D606A31A;
	Wed,  9 Dec 2026 18:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDK60Lks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789D41F0092B;
	Wed,  9 Dec 2026 18:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839566;
	bh=E5Rn2NRqRPvzP5LWwKUE7Z1GvSblVhE+MVX9LyC1M4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XDK60LksuYzFU83I6rXwDZUS2jz2k+bcGKR/ju7cA7EfkVrJ6ADvDMG5sGjcrXIWO
	 smjr94nkw/dYTtvtos4CJqOy0X/fcr72CK1Zd8yitn5dkTAycGlFI6G6ZgWvZOJBFV
	 furETYDN7D/05K5s1XJ9oTa05PBXyTZk+iZfrut2DmgIJdfz7gL6f7wMHRBX0fc7Lt
	 t27NbdouD5YRIl+wGZSIfrTHTXJBB2hdm1j8Qh/YfRn+EbomAw08L0kFhnEgPUhsNf
	 jpgRDPeipPO6uGC900WGJc9IfP69l+Z40L/+w+LKT+Ol3smxubRNE21k1d080+ztiX
	 pfrLb6xsN/8OA==
Message-ID: <sashiko-outbox-259327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/8] ALSA: usb: babyfacepro: add routing flags and
 varispeed pitch
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-5-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-5-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 18:06:06 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] ALSA: babyfacepro: wIndex 0x1000 masks AN1/2 Link bit in
  BF_REQ_PREAMP
- [Medium] ALSA: babyfacepro: bf_dim_step() unmutes Phones master step 0
  when DIM is on
- [Medium] ALSA: babyfacepro: bf_apply_masters() ignores chip->dim
  during state restore
- [Medium] ALSA: babyfacepro: bf_crosspoint_clear_cross() wipes restored
  stereo width
- [Low] ALSA: babyfacepro: bf_xwidth_put() skips wire rollback on
  mid-loop USB error
- [Low] ALSA: babyfacepro: data race on chip->shutdown in
  babyface_disconnect()
- [Low] ALSA: babyfacepro: redundant dim_saved[] and duplicated write
  helpers
- [Low] ALSA: usb: babyfacepro: unlocked reads in new kcontrol get
  callbacks
--

commit cf9cd79531f18d4bd9536b4e9f4db7cffa5cafd3
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add routing flags and varispeed pitch

This commit adds ALSA mixer controls for varispeed pitch, loopback, AN 1>2,
sample clock source, optical output format, AN1/2 input link, MS processor,
DIM, stereo source width, and FX send, along with state replay in
bf_state_apply_flags() and composed host settings writes in
bf_settings_write().

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index 095d577f074b5..8335b10a7bd58 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> @@ -307,6 +313,34 @@ static int bf_master_get(struct snd_kcontrol *kctl,
>  	return 0;
>  }
> =20
> +/* DIM takes 20 dB off the current level, as TotalMix does: with the
> + * Phones master at -10 dB it writes the -30 dB pair (0xb7 / 0x0103),
> + * at -21.8 dB the -41.8 dB pair.  It never mutes: a level within 20 dB
> + * of the bottom goes to the bottom step.
> + */
> +static u16 bf_dim_step(u16 step)
> +{
> +	return step > BF_DIM_STEPS ? step - BF_DIM_STEPS : 1;
> +}
> +
> +/* The two master registers to put on the wire.  The cache keeps the
> + * real volume and every writer derives the wire value from it the same
> + * way: mute wins, then DIM.
> + */
> +static u8 bf_out_reg8(bool muted, bool dim, u16 step)
> +{
> +	if (muted)
> +		return BF_MASTER_MUTE;
> +	return bf_master_reg8(dim ? bf_dim_step(step) : step);
> +}

[Severity: Medium]
Does bf_dim_step() unmute the Phones output when its master volume is at
step 0?

Step 0 represents fader mute (bf_master_reg8(0) returns BF_MASTER_MUTE and
bf_master_reg16(0) returns 0), while step 1 is the unmuted minimum level
(BF_MASTER_8_MIN).  When PH3/4 Playback Switch is unmuted and PH3/4 Playback
Volume is at 0, engaging DIM passes 0 through bf_dim_step(), which returns 1
and unmutes the headphones; lowering the volume to 0 while DIM is active
likewise fails to mute it.  Returning 0 when step =3D=3D 0 preserves fader =
mute.

[ ... ]

> @@ -502,15 +539,38 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, =
int out, int src,
>  	const struct bf_source *s =3D &bf_sources[src];
>  	u16 base_l =3D BF_REG_XPOINT_BASE_L + BF_REG_XPOINT_STRIDE * out;
>  	u16 base_r =3D BF_REG_XPOINT_BASE_R + BF_REG_XPOINT_STRIDE * out;
> -	int ret;
> +	int w, ret;
> =20
> -	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> -			      bf_mono_cell(chip, out, src, l, true),
> +	if (src < BF_SRC_STEREO) {
> +		ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +				      bf_mono_cell(chip, out, src, l, true),
> +				      base_l + s->idx_l);
> +		if (ret < 0)
> +			return ret;
> +		return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> +				       bf_mono_cell(chip, out, src, r, false),
> +				       base_r + s->idx_r);
> +	}
> +
> +	/* A stereo source's width, as TotalMix FX writes it: each output
> +	 * side takes that side's level, (1 + w) / 2 of it from the source's
> +	 * own channel and (1 - w) / 2 from the other one.  At +1.00 the
> +	 * cross terms are 0.  In the order TotalMix sends them.
> +	 */
> +	w =3D chip->xwidth[src];
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(l, w),
>  			      base_l + s->idx_l);
>  	if (ret < 0)
>  		return ret;
> -	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
> -			       bf_mono_cell(chip, out, src, r, false),
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(r, -w),
> +			      base_r + s->idx_l);
> +	if (ret < 0)
> +		return ret;
> +	ret =3D bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(l, -w),
> +			      base_l + s->idx_r);
> +	if (ret < 0)
> +		return ret;
> +	return bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(r, w),
>  			       base_r + s->idx_r);
>  }

[Severity: Medium]
Does babyface_restore_state() wipe out restored stereo widths by calling
bf_crosspoint_clear_cross() right after bf_xpoint_write()?

bf_xpoint_write() now programs all four cells for stereo sources
(src >=3D BF_SRC_STEREO), including the cross-channel registers
(base_r + s->idx_l and base_l + s->idx_r).  Immediately after the src loop
in babyface_restore_state(), bf_crosspoint_clear_cross() zeroes those exact
20 cross-channel registers per output, discarding any non-default stereo
width on restore (mono width 0 drops to -6 dB stereo, and swapped width -100
is silenced).

In babyface_write_default_mixer(), bf_xpoint_write() already writes 0 to the
cross registers at BF_WIDTH_STEREO, so calling bf_crosspoint_clear_cross()
there also sends 120 redundant USB control transfers on every probe.

[ ... ]

> +static int bf_pitch_put(struct snd_kcontrol *kctl,
> +			struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	long np =3D ucontrol->value.integer.value[0];
> +	int p, ret =3D 0;
> +
> +	if (np < -50 || np > 50)
> +		return -EINVAL;
> +	p =3D np;
> +
> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;

[Severity: Low]
Can chip->shutdown race between the control put handlers and
babyface_disconnect()?

The new put handlers all read chip->shutdown under chip->mutex, while
babyface_disconnect() reads and writes it outside the mutex:

sound/usb/babyfacepro/babyfacepro.c:babyface_disconnect() {
    ...
	if (chip->shutdown)
		return;

	chip->shutdown =3D true;
	scoped_guard(mutex, &chip->mutex) {
    ...
}

This is a plain data race during USB disconnect concurrent with a mixer
control write.  Moving the chip->shutdown check and assignment inside
scoped_guard(mutex, &chip->mutex) in babyface_disconnect() serializes all
accesses.

[ ... ]

> +static int bf_loopback_get(struct snd_kcontrol *kctl,
> +			   struct snd_ctl_elem_value *ucontrol)
> +{
> +	struct snd_usb_babyface *chip =3D snd_kcontrol_chip(kctl);
> +	int out =3D kctl->private_value;
> +
> +	ucontrol->value.integer.value[0] =3D chip->loopback[out];
> +	return 0;
> +}

[Severity: Low]
Should the new kcontrol get callbacks serialize reads with chip->mutex?

Native ALSA snd_ctl_elem_read() holds only a read lock on
card->controls_rwsem, and OSS mixer emulation
(snd_mixer_oss_put_volume1_vol() and snd_mixer_oss_put_volume1_sw()) also
invokes kctl->put() under a read lock on card->controls_rwsem.  If a control
is mapped via /proc/asound/cardX/oss_mixer, a concurrent OSS write can race
with an ALSA read:

CPU0                                  CPU1
snd_mixer_oss_put_volume1_sw()        snd_ctl_elem_read()
  down_read(&card->controls_rwsem)      down_read(&card->controls_rwsem)
  bf_loopback_put()                     bf_loopback_get()
    mutex_lock(&chip->mutex)
    memset(chip->loopback, 0, ...)
                                          read chip->loopback[out]
                                            <-- data race / transient 0
    chip->loopback[out] =3D on
    mutex_unlock(&chip->mutex)

All ten new get callbacks read cached fields without chip->mutex, while
bf_ms_put(), bf_dim_apply(), bf_xwidth_put(), bf_clock_put(), and
bf_optical_put() also overwrite cached fields before sleeping USB transfers
and roll them back on error, exposing uncommitted state to readers.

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
> +	ret =3D bf_preamp_commit(chip);
> +	if (ret < 0)
> +		return ret;
> +	chip->linked =3D linked;
> +	return 1;
> +}

[Severity: Medium]
Does passing wIndex =3D 0x1000 mask out the AN1/2 Link bit (0x0400) on the
wire?

On vendor request 0x17 (BF_REQ_PREAMP), wIndex is a per-bit write-enable
mask selecting which bits from wValue the hardware updates, as confirmed by
snd_bbfpro_ctl_update() in sound/usb/mixer_quirks.c and the other
BF_REQ_PREAMP writes in this driver (0x003f in bf_preamp_state_write() and
0x2000 in bf_dim_apply()).

bf_link_put(), bf_an12_put(), and bf_state_apply_flags() all pack bit 10
(0x0400) alongside bit 12 (0x1000) in wValue while passing wIndex =3D 0x100=
0,
so toggling AN1/2 Link Switch or replaying flags fails to update bit 10 on
the hardware and leaves the cache out of sync.  Passing 0x1400 as wIndex
(or 0x0400 for link alone) would allow bit 10 to take effect.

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

[Severity: Low]
Is chip->dim_saved[] needed when chip->master[1][] already keeps the
un-dimmed Phones volume?

bf_dim_apply() never modifies chip->master[1][], and bf_master_put() copies
chip->master[1][] into chip->dim_saved[] whenever chip->dim is set, so
dim_saved[] always mirrors chip->master[1][] and can be removed.

The four-register output master write sequence is also duplicated across
bf_master_put(), bf_mute_put(), bf_dim_apply(), and bf_apply_masters(),
where a shared helper would keep them in sync; similarly, bf_cold_init()
duplicates the clock_optical and optical_spdif bit composition from
bf_settings_write().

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

[Severity: Low]
If a USB write fails partway through the loop in bf_xwidth_put(), should the
already-updated outputs be rolled back on the wire?

On error, bf_xwidth_put() restores chip->xwidth[src] =3D old in memory and
returns without rewriting the earlier outputs, leaving the hardware and
cache out of sync so a subsequent write of old returns 0 early without
fixing the device.  Sibling multi-output modifiers such as bf_ms_put()
rewrite the previous state back on error.

[ ... ]

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index d1c11517e1fa0..a7c33ebb4e71b 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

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

[Severity: Medium]
Does bf_apply_masters() restore Phones at its full un-dimmed volume before
bf_state_apply_flags() re-applies DIM?

bf_master_put() and bf_mute_put() were converted to use bf_out_reg8() and
bf_out_reg16(), but bf_apply_masters() still calls bf_master_reg8() and
bf_master_reg16() directly without checking out =3D=3D 1 && chip->dim.  Dur=
ing
state restore with DIM active, Phones is driven +20 dB louder across all
the crosspoint, clock, pitch, loopback, preamp, and FX send USB transfers
until bf_dim_apply(chip, true) runs here, and stays un-dimmed if an
intermediate transfer fails.  Updating bf_apply_masters() to use
bf_out_reg8() and bf_out_reg16() avoids the transient.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D4
