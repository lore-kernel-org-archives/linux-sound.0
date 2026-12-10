Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905802;
	b=IrbtzU8TjELlfVHjv7jTxyJCr9Zi5X4nj6pjJKDA8Ocm+Z/erx8V3hRIjOkNYdUgPdJO
	 qgC0YINOpTgaxHvMaZQ8lAGshFBAzVrgTJIf83fsnuTiQ2MMv6EzmorE2gdoIkGLbS92w
	 y4yNrAQKWtAjCkhDEH6U+tvh5Io40ucqqwnfEQFnZ3X7ziZTSSXpID+SU0q31lRtQa95j
	 xdk9KsKTJbFXD30z9hBWPAQizRwT8uFOB3Pg3IXCs8kw2wJ9AKliLsrKPs8VDIqOku8hv
	 YjFZoJAvleUL3CWzu1isf/vXmZqRxSmYGatugU0YVi4vWjfA2Wb2W2lLKcG8/MUtYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905802;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=OSzWUk4Iw8TJHZr8nmTZRAyaQBucqLDeXTcrPbYkTXg=;
	b=wOs807prdLrarF0CXjlVub+Gir5X4KdORH3rDXhFwrtf083xzYWlITfV+5F9E7SG8dB3
	 Yzaio9fOCuNNWg3m7a0BF3u9a8JapXUZZS23nyrKYbr90TuxSoI1CVP6uU9ydxZmlwEjb
	 nwFDyfB+0KCM+0p0mLC2l5ck92AuPXuTiAdxZxRPb0p8L8cZAGchryJfhgGN0k8Z9t57f
	 uIWFLNFDQOe+gLd1813LhNAdx8VdtwBBuet+wiGy292fgge4en2gCde/ignDcgPh8PCvv
	 p+dBmbGehm4dUDZ0XL5TDUsV//24u691yHvG7Nlxr6ChRd1qeHiJrtO+UG0COqT6veQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CmN1U/rB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D3C606A335;
	Thu, 10 Dec 2026 12:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmN1U/rB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5861F00A17;
	Thu, 10 Dec 2026 12:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905801;
	bh=OSzWUk4Iw8TJHZr8nmTZRAyaQBucqLDeXTcrPbYkTXg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CmN1U/rB+dQsc2AySvO6wHXhAtEtIdG2aqa2jZN3txdSqhCGV0QH3yi/rTG9ecR3Q
	 9Bk+VPh6yeFNu5ZEELHk8Zj4NdMyKlFZK3xJmgCbpzMpgsnia1awlOTzFlvFY/H1q+
	 QB4wwyZj9CJWy6sJR/G8qeDhFfDQvhk+DQvtdiBElkygSWdUeTHBQihPiNStQ2lS4V
	 4Tf1H1T4b+NkI1aE5kgq2lo+GG8zNu9f4UcVi6d7o31DDBwKNO4EW3hXcOfy1GEmHb
	 y61sWgBB3P6ox9SXGvr3vjcvyhMsWZoAnxYPQKBUxm0qboT5yTcZakNR3Ox2LXWeCL
	 26UEUnLiifz2Q==
Date: Thu, 10 Dec 2026 12:29:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org,
	Charles Keepax <ckeepax@opensource.cirrus.com>
Subject: Re: [PATCH] ASoC: cs42l43: Cancel jack works after the interrupts
 are freed
Message-ID: <4e232f69-3afc-49f9-bf2f-d3325f1d1e30@sirena.org.uk>
References: <20261210080313.1650-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="m0eOr2cRs7sjXrwg"
Content-Disposition: inline
In-Reply-To: <20261210080313.1650-1-yuanfuxie@stu.pku.edu.cn>
X-Cookie: Check your local listings.


--m0eOr2cRs7sjXrwg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 04:03:12PM +0800, Yuanfu Xie wrote:
> cs42l43_codec_probe() registers its devm threaded interrupts,
> including two handled by cs42l43_tip_sense(), before it registers the
> component with devm_snd_soc_register_component(). On unbind the devres
> list is released in LIFO order, so cs42l43_component_remove() runs
> first, the interrupts are freed afterwards, and priv is freed last.

This doesn't apply against current code, please check and resend.

--m0eOr2cRs7sjXrwg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsam0QACgkQJNaLcl1U
h9B8Kwf/Ys6VEUV4x+UGHXZnPPOwzuTaIUKDxz5ux4WpV86VVrvGAsmuqu9cmv2P
AwAhflYXFyLXN5YG3ON51WGiHV/LNr73vp6jj5dnOfRjqGp4NZrM/iMq8tisbbfo
L9j0LISzjpsJCJum/VuCA0mqYwqkw5d6vmXr2/7FpokskUH0KYur0yPYd00cywwS
zJI3wd1wg63zUNZq/TNuyN3+Hv+XuRw5MsjghrjTBL/1FHrlZY1w+SE1oG4OZOwW
NpZcKONG09UUef7K3SIzRsIOtoCPDz6cLqo2GqxAtEX1oKC1j5Mt8xmDxrRv3Fps
19Z7bfzWazhzsjd3bQgnAGxT9LmfQg==
=n8cc
-----END PGP SIGNATURE-----

--m0eOr2cRs7sjXrwg--
