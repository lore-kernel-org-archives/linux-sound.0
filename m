Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592272;
	b=l+hXwPSTnOn3ahd0uxxVtGO/nFrUtHlf2kYedF5CCcjRqvIFUizRVMDOdgmlInMo+m+y
	 5qlSshaXabPOcLQdY7tO+zDxOaBq07PZIvLLra8i6U7UJF4PF9ngrEeOF9kuPHK/EtL5l
	 8m+B55r26iybF0pQKbzdBdAgXMAjXoCFi+kTzbBr2ypy8WCbyRA7otS41gyN5PXcij4RF
	 pSMd/6uomsLLBKk0F2qtOL/+ljXlwF8yJ+lK0sL7nOMtTubz8zwNC8ABe8Q2+c7ggawYm
	 Er/J9lobB+KDWNMc+HOXQ9vhigDMbrMIeQvdwMc6FL2vGXEvpy/e+VKJ5eOrZuAKrvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bcZb0ygaazExf21q6nO2cCOZ26XLrMYGxVDlZxd2UCA=;
	b=XrdpFQC3ixrcKnFkGvzARmmwLjBrY4TJzVhLob9UPcybavcfTJcIQVqSSC/9PF0wZMYl
	 nNhM3vEip+791Ns6FYLBAAY+WawRoEsnbYk6axDMAB9Cc2s+rn2DLGo56jXyQqtuvMjOr
	 n/ENHdsUszhm4+qNS8ER+QaOL1zR/ccSinsnxeR9q74+6rbONiL6U9Tfs/V+3v9vih6Sj
	 uipHz1Oa+LKGZkxMAnQRQe0Pqh1Xk5pCeQqxfrsTMnSQ1ssUEFn4trMxYovxvug/l9vUW
	 0KWnDlgWE9wp0+iOeQqd9FWcWyCu81OhLzTCvm0lJM/jO/M2MmahTNi5GJkMHAA678Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zu+rhZTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE2E606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zu+rhZTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066661F000D9;
	Wed, 30 Dec 2026 00:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592272;
	bh=bcZb0ygaazExf21q6nO2cCOZ26XLrMYGxVDlZxd2UCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zu+rhZTU3Xo9WNhpI76WI4WJkiNyvGuF42VgtIKj2O8dv5YF4/fUdifyKrxud2GhV
	 mTw7JSP7zmJym92+8pJ3jjeJ+QCfkAmocJlik0VxHzerXWN9eOsO+nT65EWW3v6a8Y
	 XxFj/VDuvhZyCjrp9goLp3M0j5QAODR4M5HliyAnfmG6T0quHEjnfRdQO97pkzBN9Q
	 pHUtBtbhZCX/6gQ4tMiirZQZzB6knARdQDGB+uOVOXSRkJ1pQzk8HrYtTDvhXp+qpc
	 3DzYQKX9AaOcFHCgX2IYrTx6z0mAgnUgnnGJVyOopmHd+zu6/EUP2JwPGF85j00BBa
	 4BvBS59HN04Mg==
Message-ID: <sashiko-outbox-292215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ALSA: usb-audio: re-detect feedback format after an
 implausible first value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vitaly Babiy" <vbabiy86@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229-d90-feedback-v1-2-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
 <20261229-d90-feedback-v1-2-5733c06a71b6@gmail.com>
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
Date: Wed, 30 Dec 2026 00:57:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: incomplete freqshift reset in
  snd_usb_handle_sync_urb()
--

commit d820ace748cc55a5f9a9e5a65a8398262a61225c
Author: Vitaly Babiy <vbabiy86@gmail.com>

ALSA: usb-audio: re-detect feedback format after an implausible first value

This commit tracks whether ep->freqshift was just auto-detected in
snd_usb_handle_sync_urb() and resets it to INT_MIN when snap_fb_quirk
rejects that initial feedback value as implausible.

> diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
> index 1f6b2cddd0e9a..5c444fd302841 100644
> --- a/sound/usb/endpoint.c
> +++ b/sound/usb/endpoint.c

[ ... ]

> @@ -1906,6 +1907,7 @@ static void snd_usb_handle_sync_urb(struct snd_usb_=
endpoint *ep,
>  			shift--;
>  		}
>  		ep->freqshift =3D shift;
> +		detected =3D true;
>  	} else if (ep->freqshift >=3D 0)
>  		f <<=3D ep->freqshift;
>  	else
> @@ -1926,6 +1928,9 @@ static void snd_usb_handle_sync_urb(struct snd_usb_=
endpoint *ep,
>  				     ep->ep_num, f >> 16, f & 0xffff,
>  				     ep->freqn >> 16, ep->freqn & 0xffff);
>  		f =3D ep->freqm;
> +		/* the format was guessed from a bogus value: guess again */
> +		if (detected)
> +			ep->freqshift =3D INT_MIN;
>  	}
> =20
>  	if (likely(f >=3D ep->freqn - ep->freqn / 8 && f <=3D ep->freqmax)) {

[Severity: Medium]
Can ep->freqshift still stay stuck when the first bogus feedback value
shifts into the snap_fb_quirk window?

If the first packet is within +/- 1/128 of a power-of-two multiple of
ep->freqn, such as a stale feedback packet after switching between
48 kHz and 96 kHz, shifting lands f inside the plausibility window.  The
snap_fb_quirk branch is skipped and the wrong ep->freqshift stays latched.

Every later valid packet runs with detected =3D=3D false, shifts out of
range, and hits snap_fb_quirk, which replaces f with ep->freqm without
resetting ep->freqshift.  The wide range check below then always passes,
disabling clock tracking until the stream is restarted.

Resetting ep->freqshift when the pre-snap f falls outside
[ep->freqn - ep->freqn / 8, ep->freqmax] (or checking that wide range
before snapping) would let subsequent valid packets recover.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-d90-feedba=
ck-v1-0-5733c06a71b6@gmail.com?part=3D2
