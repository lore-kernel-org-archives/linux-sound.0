Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830718;
	b=ChUswc3PsJtiNlSs3NYSTNEgaZW61OlB4trh7MHtSZb3TrApTVXNkHXtdEbumiZsOG/d
	 AYPxyI9EzxlkLNBsIbp+MDQ8eYenjYPCRKZAdFxbpzZE+zHKJwHK2qdPm9DUa+VYXEKD2
	 N3bFyGwq7EimnTN3Ssfy1r/tluKvb/mMfJbyOXOWf/wcNFMTV3bjU1eADzUtQjy/7IrTP
	 OGIQ7Qy/68YOmOq9BwgHgQfWeIcTn06eM5Rm8f4O/XiINhPO0amhsKF+5Rxfqmj5Q+RXr
	 vtc7c2D+3frB7q3UGnpNkWZHELmkJwGLJPWZXpcQ+yDPGQxIDIOW/AqkZutT1LpjITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iiz2gqfjN2hSPKXiFBeY/UEzVDV9GBpMF74IJdlaf+g=;
	b=zouGryEXCyKm2UTzQm1QVd22caZIqRQWyIpDWjMn3UOqU34GcLBRs2kysZdRV9edxSpK
	 pI6QVW6ck7+KR0KQcr8SuPBjNaCixJsiCK0NsjUQFsZIGuKc+boRe8WpeiU/HEZ6wNEbW
	 5p5bIzR8Hd6erWZu09rFgrYrHrtNTAmk1+qlxyUqR+6W8otkn95kPz4qo+Bi0hhtJQeJx
	 A+pdnYfzH41W2YS02p6RGm1sx++BB0AGFmPzatQwSG3CXWOTZVxC0Ky5raklUEVcixXME
	 D3Cnjlga6FOFO3odQviGipeMZ2mMWBO3YHw3Kxh4+jYoGXqH8ssmyaM/3CeWxpyJ8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAwVRkwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B07606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 19:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAwVRkwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EFF81F000C4;
	Fri,  1 Jan 2027 19:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830717;
	bh=iiz2gqfjN2hSPKXiFBeY/UEzVDV9GBpMF74IJdlaf+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OAwVRkwrZaYaV8lOzA63Xa8MWn2WA2Xt+U044n0950fSMU0szmPbzLvlrmwOqvWIR
	 xoTHPgpuinX8m9cwU6Rw7tarnZYx4B7IiHWLpaNCIKtWZEsATpgByu5spfhQDDvBny
	 Eooe+52YqpEdnjFGqdqpeCFBzrX3PwhXrIhw9LHmmWwtZFUfhIwXato94Dn2QmCxpT
	 29sgNkudl3aEOwnWJfTEagBzZhKm5GrpXVaoujkz3Ed8Byv8OdR60sO+7cjafuz9Jn
	 9xR3FFOsOVPaMR3+IGxLk12fhoux4voZLn8B2Iq/PEt0wgBRU2Ul9kYw1nt3bnGlU6
	 yqXneKeN5n8ig==
Message-ID: <sashiko-outbox-294964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ALSA: usb-audio: add snap_fb_quirk for the
 Topping D90 III Discrete
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Babiy" <vbabiy86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-d90-feedback-v2-3-72a424a36c8a@gmail.com>
References: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
 <20270101-d90-feedback-v2-3-72a424a36c8a@gmail.com>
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
Date: Fri, 01 Jan 2027 19:11:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: snap_fb_quirk mishandles zero-integer
  feedback bursts
--

commit cf506e6ce79a3a309b53e5640962a1d8f2d5aa9f
Author: Vitaly Babiy <vbabiy86@gmail.com>

ALSA: usb-audio: add snap_fb_quirk for the Topping D90 III Discrete

This commit enables snap_fb_quirk on the sync endpoint for the Topping
D90 III Discrete (152a:8750) to ignore bogus zero-integer-part feedback
values returned after HID PEQ output reports.

> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
> index 580db7c9f524f..b7f02940d86d5 100644
> --- a/sound/usb/quirks.c
> +++ b/sound/usb/quirks.c
> @@ -2211,8 +2211,13 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_e=
ndpoint *ep)
>  	 * feedback can get stuck at nominal+1 sample per frame, causing
>  	 * pops every 1-2 sec until stream restart.  Ignore implausible
>  	 * feedback and keep the last accepted rate.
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
Does enabling snap_fb_quirk actually prevent bogus feedback from
corrupting ep->freqshift and ep->freqm during a zero-integer burst?

In snd_usb_handle_sync_urb(), the first 0x0.xxxx packet after a HID PEQ
report falls below ep->freqn - ep->freqn / 8 and resets ep->freqshift to
INT_MIN before snap_fb_quirk runs.  The next bogus packet then commits a
bogus shift before any range check:

sound/usb/endpoint.c:snd_usb_handle_sync_urb() {
	...
		ep->freqshift =3D shift;
	...
	if (unlikely(f < ep->freqn - ep->freqn / 8 || f > ep->freqmax)) {
		ep->freqshift =3D INT_MIN;
		return;
	}

	if (unlikely(sender->snap_fb_quirk) &&
	    (f < ep->freqn - ep->freqn / 128 ||
	     f > ep->freqn + ep->freqn / 128)) {
		dev_warn_ratelimited(...);
		return;
	}

	guard(spinlock_irqsave)(&ep->lock);
	ep->freqm =3D f;
}

When a shifted bogus value lands within +/-1/128 of ep->freqn, it passes
snap_fb_quirk and overwrites ep->freqm with a playback rate up to 0.78%
off nominal, which remains pinned while subsequent rejected packets
return early during continuous EQ drags.

When snap_fb_quirk rejects a shifted value (such as 0x0.d15b << 3 =3D
0x6.8ad8 at 48 kHz), it logs the artificially shifted garbage as a
warning and returns without clearing ep->freqshift.

That stale shift causes proc_dump_ep_status() to report a wrong Feedback
Format in /proc/asound/cardX/stream0 and forces the first valid packet
after the burst to be discarded just to reset ep->freqshift.

Should snd_usb_handle_sync_urb() avoid committing a newly autodetected
ep->freqshift until all checks including snap_fb_quirk pass, and avoid
resetting an already-valid ep->freqshift on transient bogus bursts?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-d90-feedba=
ck-v2-0-72a424a36c8a@gmail.com?part=3D3
