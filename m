Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840709;
	b=5cKWdEgl/9AvLdFP6fE8RubwAsiV0iqgBRcSA75IJL2uO1EUOBVHo29N+zhGxs5ky2pG
	 eeFvixYIDfi0rNSRoifajtQIBCO03gGCTo96EEeAfnbilJAxc0OniJLj2Hp0WC18MVLbP
	 fp/Tse2jDQuvWwVdHppuhK7hIiCorTbwIl/hJ6mShx+jxJ9Mlffy5KlC9SWewfFEvcWvT
	 JgnRJsoJyX099Aw2ZaQT5nvUaOq9ldAdTtQmt3gYpxOzFkmndKcqzvG5j+k6RP9W/AmKo
	 DyU/ZzoA11AymQ/5AP8hCeuVeElVZvkrwkd49CPzz2YUHuRvECJ30oqWsZ78unDe8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2wY4C6GbaJoFvMAIARpLG/qC+sLVomOC/EdLOImhl3s=;
	b=PaESc0QM6ZYjBnQ32EIIqhSriaActuB2Ucq01YFQ7ofMMi2sDvZuZvvyh5a0/CULvAcX
	 EcTTwmkeWRRDXbV2lh4/4bVeB08xw0KtKNvNtMxB3CGvIiGVkP/2JUS/ePdwveHUOLt+L
	 r1wYFxR6RlIZiD+XjwGhghRROsugt29JtYvoJbyCwFpKU7Cx/gUqyE4zeJt1M3HUGJVn5
	 MZj5RD3lTjJv/9GoC8MwIR7MfodhWH3hZqAB0pit9WK9h4mi79b+6NRbWCLa4gK9pHoq6
	 pNKJIqBHBuk8YCNJX8nD1sX0bxzIxz80O/IZFva90vl1Qs6MLvBk/PzHLhdOVq/AmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ak0amChd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E849606A31A;
	Wed,  9 Dec 2026 18:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ak0amChd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3951F0092B;
	Wed,  9 Dec 2026 18:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840708;
	bh=2wY4C6GbaJoFvMAIARpLG/qC+sLVomOC/EdLOImhl3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ak0amChdWNlUOVlztcF9haXWlFoohJGHJYMBq7Z86N54v4FzbHdkX3Qm5JNOMF9qY
	 vV2jciBwrZi1gEq8ogoP+qoKQXbjLUe2T64BtpzVwMT8isS8eGeXwRVinMTc09fW3K
	 uwbhOdXMXhz1iYANIA8JAGqdOhv+52afzuUdfQRmnc/3HnO1rGqsQbTT2i7mol4OFE
	 Btc5mOXRR9AGv5m9m9QNZKG2KteVq3vWQxqZX4HVHT7kHUM50Vp2OkuXRRoBkiVZTJ
	 hL5/am4h0iBhjLHOc8HotbwAyzn2FTzzYkipht3oU4yfq4zdBACTXtTMQfE8LOPoLg
	 1GG8V+pd0/yvw==
Message-ID: <sashiko-outbox-259359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/8] ALSA: usb: babyfacepro: add the hardware DSP EQ
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209172901.61994-8-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
 <20261209172901.61994-8-ismail@ismailbahloul.com>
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
Date: Wed, 09 Dec 2026 18:25:08 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ALSA: usb: babyfacepro: left shift of negative signed integer
  in bf_exp2()
- [Medium] ALSA: usb: babyfacepro: signed 32-bit Q27 overflow in
  bf_eq_cascade()
- [Medium] ALSA: usb: babyfacepro: missing DC and Nyquist guards in
  bf_eq_band_words()
- [Medium] ALSA: usb: babyfacepro: rate committed before
  bf_eq_reupload() fails
- [Medium] ALSA: usb: babyfacepro uses unclaimed, unvalidated interface
  1 ep 0x0A
- [Low] ALSA: usb: babyfacepro: unnecessary non-static linkage for
  bf_eq_band_words()
- [Low] ALSA: usb: babyfacepro: plain data race on chip->shutdown in
  disconnect
--

commit 90abff8ed76f12e2800bb5634ac1368c953172e1
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add the hardware DSP EQ

This commit adds support for the 4-strip 3-band plus low-cut hardware DSP EQ
on the RME Babyface Pro, including fixed-point Q27 biquad coefficient math,
64-byte bulk uploads to endpoint 0x0A, ALSA controls, and re-uploads on rate
changes and resume.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index ca2c5a34631d2..aa3ae6618f1a5 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> +/* 2^u for u in Q27, u in [-2, 2] (gain-amplitude range). */
> +static s64 bf_exp2(s64 u)
> +{
> +	s64 n =3D u >> 27;
> +	s64 r =3D u - (n << 27);

[Severity: Medium]
Does n << 27 left-shift a negative signed integer here?

Any negative band gain (-240..-1) passes a negative exponent u from
bf_eq_band_words() into bf_exp2(), so n is -1 or -2.  Left-shifting a
negative s64 is undefined behavior and triggers a UBSAN shift-out-of-bounds
warning (or trap under CONFIG_UBSAN_TRAP) on kernels with
CONFIG_UBSAN_SHIFT=3Dy.  Using n * BF_EQ_Q27 or r =3D u & (BF_EQ_Q27 - 1)
avoids the signed left shift.

[ ... ]

> +static s32 bf_eq_cascade(s32 acc, s32 band_c4)
> +{
> +	return (s32)(((s64)acc * band_c4 + (1 << 26)) >> 27);
> +}

[Severity: Medium]
Can this cast to s32 overflow when multiple bands on a strip boost?

Signed 32-bit Q27 tops out at S32_MAX / 2^27 (about 16.0, or +24.08 dB),
while bf_eq_put() allows up to +24.0 dB on each of the three bands.  Two
+15.0 dB high-shelf bands already produce a cascaded product above S32_MAX,
wrapping the shared output gain c4 to a negative s32 and inverting audio
polarity or corrupting output levels.  Accumulating in s64 and clamping to
[0, S32_MAX] before narrowing to s32 would prevent wrap-around.

[ ... ]

> +void bf_eq_band_words(s32 *w, int type, s32 freq_hz, s32 q100,
> +		      s32 gain_x10, s32 fs)

[Severity: Low]
bf_eq_band_words() is only called from bf_eq_update_strip() in this file,
so it can be marked static and its prototype removed from babyfacepro.h.

> +{
> +	s64 f =3D freq_hz;
> +	s64 w0, c, s, u, su, cu, alpha, A, sq;
> +	s64 b0, b1, b2, a0, a1, a2;
> +	s64 pi =3D 0x1921FB54;	/* pi, Q27 */
> +	s64 hpi =3D 0xC90FDAA;	/* pi/2, Q27 */
> +	s64 t;
> +	int both =3D 0, cflip =3D 0;
> +
> +	if (type =3D=3D 0 || gain_x10 =3D=3D 0 || q100 <=3D 0) {

[ ... ]

> +	/* w0 =3D 2.pi.f/fs (Q27), reduced to [0, pi/2]. */
> +	w0 =3D div_s64(f * BF_EQ_Q27, fs);
> +	w0 =3D (w0 * 0x3243F6A9) >> 27;	/* x 2.pi */
> +	t =3D w0;
> +	if (t > pi) {
> +		t -=3D pi;
> +		both =3D 1;
> +	}

[Severity: Medium]
Should bf_eq_band_words() guard against freq_hz <=3D 0 and freq_hz >=3D fs =
/ 2?

bf_eq_defaults() leaves band_freq[] at 0 Hz and bf_eq_put() accepts 0 Hz,
so setting a band's type and gain before its frequency reaches the biquad
math with w0 =3D 0 and alpha near 0, uploading a double pole on (or outside)
the unit circle at DC.

At fs =3D 32000 Hz (supported in bf_rates[]), band frequencies up to 20000 =
Hz
are also allowed: 16000 Hz places a pole on the unit circle at z =3D -1, and
16001..20000 Hz folds across pi and aliases down to fs - freq_hz.  Treating
freq_hz <=3D 0 as inactive and clamping or bypassing freq_hz >=3D fs / 2 av=
oids
unstable filters and Nyquist aliasing.

[ ... ]

> +	guard(mutex)(&chip->mutex);
> +	if (chip->shutdown)
> +		return -ENODEV;

[Severity: Low]
Is there a data race on chip->shutdown between bf_eq_put() and
babyface_disconnect()?

babyface_disconnect() sets chip->shutdown =3D true as a plain store just
before taking chip->mutex:

sound/usb/babyfacepro/babyfacepro.c:babyface_disconnect() {
    ...
	chip->shutdown =3D true;
	scoped_guard(mutex, &chip->mutex) {
    ...
}

Because bf_eq_put() reads chip->shutdown under chip->mutex (and
babyface_panel_work() reads it unlocked), a concurrent disconnect triggers
a KCSAN data race.  Moving the store inside chip->mutex and using
WRITE_ONCE()/READ_ONCE() for lockless readers avoids the race.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index bdb0e6d71e8ad..3f6a925e8a6a9 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c
> @@ -1242,6 +1242,10 @@ static int babyface_pcm_hw_params(struct snd_pcm_s=
ubstream *subs,
>  		new_rate =3D true;
>  		chip->alt =3D r->alt;
>  		chip->frame_bytes =3D r->frame_bytes;
> +		/* The DSP EQ coefficients depend on fs: re-upload. */
> +		ret =3D bf_eq_reupload(chip);
> +		if (ret < 0)
> +			return ret;
>  		dev_dbg(&chip->dev->dev, "rate %u Hz (alt %u)\n",
>  			chip->rate, chip->alt);
>  	}

[Severity: Medium]
What happens on a retry if bf_eq_reupload() fails after chip->rate,
chip->alt, and chip->frame_bytes have already been updated?

Because those fields are committed before bf_eq_reupload() runs and are not
rolled back on error, a subsequent hw_params retry at the same rate sees
r->rate =3D=3D chip->rate and skips the rate-change block.  The failed EQ
strips stay computed for the old rate, and new_rate stays false, which can
also skip the URB geometry recalculation below and leave chip->urb_frames
smaller than the new altsetting packet size, causing -EOVERFLOW errors.

[ ... ]

> @@ -1860,6 +1867,28 @@ static int babyface_probe(struct usb_interface *in=
tf,
>  	 */
>  	chip->panel_start =3D jiffies;
> =20
> +	/* The DSP coefficient stream (EQ, bulk ep 0x0A) lives on interface
> +	 * 1, which has a single altsetting (alt 0) already active in the
> +	 * default configuration - the endpoint is scheduled, no
> +	 * SET_INTERFACE or interface claim is needed (the earlier
> +	 * -EAGAIN was the on-stack transfer buffer, and SET_INTERFACE on
> +	 * interface 1 wedged the iface-5 audio stream - playback URBs
> +	 * never completed).
> +	 */
> +	err =3D babyface_create_eq(chip);
> +	if (err < 0) {
> +		dev_err(&intf->dev, "EQ control creation failed: %d\n", err);
> +		goto error;
> +	}
> +	/* bf_cold_init() does not clear the DSP EQ, so a reload would leave
> +	 * the previous filters running while the controls read Off.  Send
> +	 * the four strips as they now are (off), as a rate change does.
> +	 */
> +	scoped_guard(mutex, &chip->mutex)
> +		err =3D bf_eq_reupload(chip);
> +	if (err < 0)
> +		dev_warn(&intf->dev, "EQ reset failed: %d\n", err);

[Severity: Medium]
Should probe claim interface 1 via usb_driver_claim_interface() and
validate bulk OUT endpoint 0x0A instead of using it unclaimed?

usb_driver_claim_interface() only binds the driver in software without
sending SET_INTERFACE on the bus, and usb_unbind_interface() also skips
SET_INTERFACE when bAlternateSetting is 0, so claiming interface 1 will not
wedge interface 5 streaming.

Leaving interface 1 unclaimed lets usbfs claim it concurrently and issue
competing transfers or SET_INTERFACE, and leaves in-flight EQ bulk URBs
uncancelled when interface 5 is unbound.  Skipping endpoint validation also
lets a device without bulk OUT ep 0x0A pass probe with only a warning, only
to fail every later rate change in babyface_pcm_hw_params() and every
resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172901.6199=
4-1-ismail@ismailbahloul.com?part=3D7
