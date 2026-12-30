Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592225;
	b=NThYYzzni0DM9Vn8+S90dt+T9+QmTLD0NzU66sac6oLB42tpIOaxj6bN3uODdnYWfE85
	 gMM7eU4TzdKAUA8BD6elLUGOc1bmtJ25pG1i/NHliC0Ui9jh5Ad2hOK8T7FD2MaUiVHYq
	 4dxSqFqO1IlM5NYnSHXIqzUfP8Vx9+yiwltTkL0jkulascPGZWVpi9Ym8RUTT3EZ2un1A
	 m88/uEGDcD+Fsv3T7D+NoJJl/gxIJ36z9aFBPFqQlNGusLvKe7ehINGrqCkmPsKtP0jl4
	 SfduuUEy8Nn9sTBuPoOWR0XgOScYvoeGwoFwZlTWx3EJwnj4QBOLZd8lUmSW6DkaS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UC7anZY1cjO803RJH4zxt4d9IknyQlhoC+JzqqFbcT4=;
	b=roZXoWIc1NCt5c25XYh+JCrC0/CuuVD1SfkHzEBsaYuVOkI/BBDKGOUFDEMZtDF/o2UA
	 yyXmVzeVPRep5Bex76/3OrayjmZku7AxW98qZhBbv/Q15AGWD/2yTQ/BC565zeuEawo+6
	 HJ6O1CriDFX6PuqEUxJ2n7CWCrGDoK4YrcA46EPzPzke876fF5lHGBoli6Q9r+mHYVgA0
	 bjcXrCODoAZjve3Fe6fiJdke1bTg6StZk/L7R/83h09QafD7/W7z0ZVdcc+vMypL2yz2B
	 Mwteke3Sf4er3R8fhso9/ASUF1I5OxvyiQBGzl76/GnZ3Ywo77+PrfNpK6f107INWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJTxuMhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3F1606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJTxuMhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E241F000D9;
	Wed, 30 Dec 2026 00:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592224;
	bh=UC7anZY1cjO803RJH4zxt4d9IknyQlhoC+JzqqFbcT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fJTxuMhruFJlRvQa67DmenXA1I3vr3Ib3E8qv3mRHFDmeSIMwp9q1zZ1zi5FKsrJ/
	 pRG8VWpYkD/eA6+gMrXTXPZpc9bQI9kWowLszdqG2WMsQfkfMTDk3rzd+4kDTO0Evv
	 p6ESlZxcLHrpAta5Zlny9WLdEHpgDFMV3KosfdTzxQ27bsBDs0hvndvHpia0AqcVhM
	 5a4X+fI2pWb1AxmPZrq0b3im5hrd4SPUtshReS4n/kHemvkiDkY5ZDDMRorcALjlfS
	 rCpVo9lSJfr+OGOQFK0/J0bgXCwyPSm00PW09rV1GA0jpJYhNu96YI58KQoDgkTp1d
	 hCuxbY0exuSeg==
Message-ID: <sashiko-outbox-292214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ALSA: usb-audio: add snap_fb_quirk for the Topping
 D90 III Discrete
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Babiy" <vbabiy86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229-d90-feedback-v1-3-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
 <20261229-d90-feedback-v1-3-5733c06a71b6@gmail.com>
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
Date: Wed, 30 Dec 2026 00:57:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: snap_fb_quirk wedges freqshift in
  snd_usb_handle_sync_urb()
--

commit 3af021d8f67e6e2d409179ec81f7773d40cf8d10
Author: Vitaly Babiy <vbabiy86@gmail.com>

ALSA: usb-audio: add snap_fb_quirk for the Topping D90 III Discrete

This commit enables snap_fb_quirk on the sync endpoint of the Topping
D90 III Discrete (152a:8750) to ignore bogus zero-integer-part feedback
values returned after HID PEQ reports.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index 23b79cbb95a50..2e7a6baae38f5 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2211,8 +2211,13 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_e=
ndpoint *ep)
>  	 * feedback can get stuck at nominal+1 sample per frame, causing
>  	 * pops every 1-2 sec until stream restart.  Snap implausible
>  	 * feedback to the last accepted rate.
> +	 *
> +	 * Topping D90 III Discrete: for ~12 ms after each HID output
> +	 * report (its PEQ control), the feedback endpoint returns values
> +	 * with a zero integer part, e.g. 0x0.d15b instead of 0x6.0000.
>  	 */
> -	if (ep->chip->usb_id =3D=3D USB_ID(0x0493, 0x4170) &&
> +	if ((ep->chip->usb_id =3D=3D USB_ID(0x0493, 0x4170) ||
> +	     ep->chip->usb_id =3D=3D USB_ID(0x152a, 0x8750)) &&
>  	    ep->type =3D=3D SND_USB_ENDPOINT_TYPE_SYNC)
>  		ep->snap_fb_quirk =3D 1;
>  }

[Severity: Medium]
Can enabling snap_fb_quirk for this device permanently wedge ep->freqshift
in snd_usb_handle_sync_urb()?

If the first feedback URB after snd_usb_endpoint_set_params() arrives
during the ~12 ms post-HID-report window, ep->freqshift is INT_MIN and
snd_usb_handle_sync_urb() left-shifts the zero-integer-part value into
[0.75 * freqn, 1.5 * freqn].

If that shifted value lands inside the +/-1/128 snap_fb_quirk window (for
example, 0x0.c100 << 3 =3D 0x6.0800 at 48 kHz where nominal is 0x6.0000),
the quirk check does not trigger, leaving ep->freqshift latched at the
bogus shift and ep->freqm latched at the off-nominal rate.

Once valid 0x6.0000 packets resume, they are shifted by the latched
ep->freqshift with detected =3D=3D false:

sound/usb/endpoint.c:snd_usb_handle_sync_urb() {
	...
	if (unlikely(sender->snap_fb_quirk) &&
	    (f < ep->freqn - ep->freqn / 128 ||
	     f > ep->freqn + ep->freqn / 128)) {
		...
		f =3D ep->freqm;
		/* the format was guessed from a bogus value: guess again */
		if (detected)
			ep->freqshift =3D INT_MIN;
	}

	if (likely(f >=3D ep->freqn - ep->freqn / 8 && f <=3D ep->freqmax)) {
		guard(spinlock_irqsave)(&ep->lock);
		ep->freqm =3D f;
	} else {
		ep->freqshift =3D INT_MIN;
	}
}

Every valid packet is then rejected and replaced with the in-range
ep->freqm, making the else recovery branch unreachable.  Playback stays up
to +/-0.78% off nominal with ongoing glitches and warnings, surviving XRUN
and suspend/resume until snd_usb_endpoint_set_params() runs again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-d90-feedba=
ck-v1-0-5733c06a71b6@gmail.com?part=3D3
