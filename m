Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577718;
	b=e9lQ0gtSFw5bX3e5vmG/BJJwuoZZAdXZ/bA0nx17GsetjCU5N9Eqkh0XdN9f9ub374th
	 xTtYwBwOO8EAh3mIjYeH/ua7t6asE35t2Cm85AncbD69filw21ufcDYRst6gMuTD4o7dE
	 xRjjv6MlCpK0PRo5ZJ6SrLQige1zBXgZ1vUVX0X0as6/epNlOaaCuqqpFgKeTcocmyZ9W
	 H1P2fX8H0Ta+ohNXkpzYXDZQX692awiaOARAXHUQYhOqDq+kqs8xoigquBLdEA1FY0EeC
	 KSQ/+7iRevNGXIXmByaIF/1HXUPs7VbZ1dTv/aCoqA+deRNsWC/FRNs0k4SXeZpPz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SyQuC5Ys3SoOm/fcIDXzKVisHCzUijRTYJAFwVPHAqM=;
	b=y2NXoUys6JIZTjGZTa7btDajq8lClO19HMGGHQDmbiL+VYwvlbhfEKog2nSa4hGiCHQG
	 l5PUL4MmaUBvLrzxSNUlgYpPI61r49ANg6FkvfBNDW77YMoNsNM8o+J++7LmJW2pii52Q
	 /HiDvjJcAag74Z9ItjoT3I3bLWrAsiWAeU4zBELKVynGIFlDE0pWOH/9B8iLVzCX64T+0
	 W+0l/QVIYs5CNfxDTrILWa4Aw4ZmuHTrNwDyLW9wWbNNM1YeCb78xveUQRnX5HDoYb/JK
	 /KjMHT1i/G+may4kJkRl8ey+hibchkEEOh0LOyGZQJsH1pG4iQvkfQ4tYdx+ucQsFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8aYAkZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964C4606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8aYAkZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F961F0092B;
	Sun,  6 Dec 2026 17:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577717;
	bh=SyQuC5Ys3SoOm/fcIDXzKVisHCzUijRTYJAFwVPHAqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8aYAkZfJVQ8c0or7sTTE9/D/ETVq7yjo5C8bURSLWfOVZBlORJKuAv+WohALWYt3
	 aqjBo+hM67zMvUPfjS5U84EbBY1shW69LPDZdUQovU6z0PIWDFpQWAu5Rqo4Ws56/e
	 sfkWn48jtG7CcX+3fot8oQNuKPvhNrC8e9IDlrwBxy8dooj39zPZ9U0d4NqrQ9+Vq4
	 uLfsmlRMlafxxERRLgoA/0E0vLQmVSI6TcFJcznxsbtCRSo02v5CQGXOVrdsflhBNP
	 liDszaEnEPz2TzreJYeiJkuIRzxRyrTKeqidOv/LPMz/hdCfJZaE1Xm1AWOcfDFDSx
	 ZVGTsFtWwuRvg==
Message-ID: <sashiko-outbox-252629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/21] ALSA: mixer_audient: Add a step size to
 integer controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-17-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-17-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:21:57 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: mixer_audient: misleading comment for res =3D=3D 0 in
  snd_audient_ctrl_type
--

commit f138d657f03b57f8062a636cec8658e357341cf6
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Add a step size to integer controls

This commit adds an optional step size (res) to integer control types in
mixer_audient so that controls can expose stepped ranges from 0 instead of
raw device values.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index 56a9b9c04b369..12b430ebed9e3 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c
> @@ -53,6 +53,7 @@ static const struct snd_audient_ctrl_type {
>  		long integer;
>  	} max;		/* for booleans holds physical int value for true */
>  	u32 init;	/* hardware and cache are initialized to this value */
> +	unsigned int res;	/* integers: device units per control step, 0 =3D 1 */
>  	const unsigned int *tlv;
>  	u8 unit;
>  	u8 sel;

[Severity: Low]
Is "0 =3D 1" accurate in this comment?

When res is 0, snd_audient_int_min() and snd_audient_int_max() expose
[min.integer, max.integer], while res =3D=3D 1 shifts the range to
[0, max.integer - min.integer].  For controls with a non-zero min.integer
(such as SND_AUDIENT_TYPE_MIXER), res =3D 0 and res =3D 1 behave differentl=
y.

Documenting 0 as "raw device value" (matching the comment above
snd_audient_int_max()) would avoid misleading future control definitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D16
