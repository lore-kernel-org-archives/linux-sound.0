Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046527;
	b=BAhtI3d8HQNG2lEYpn44G3RNUDbRZjlsoqD4gNeAr1Na1KuSAJRm+RyCsdKmWPenQ0cK
	 PF13F9mWYj8czMfiTdz8Q+WnFg0u/BwlG6fLkZrlm98ottKEWFmgPumL+zWfxUL3JoHNL
	 DLExb1cwYJ7qP4KlJ2d0A77BCNa0mXCK5jd0g0A9/FkbE3HCnCGDCzFxQSbtBmVfUU5bj
	 nOfIt/ByHcX0ampoCkPygYXQ7gZvZQX0csRXiBfESkjR4NNFD3E14jGbwXKlq+2/m6lFb
	 EywZX+GTSiwTn8EQetq4vEY53EBGm/speP3o5BaJBNhGHrhH4u2QJsPI5JkHJLRaBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046527;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=zmcih7RWp/5wIHxz7LUTc8TsoR5F8QHEmYeVyRDDEmo=;
	b=GjdCLzoIo6CEjf918WN6IjWhZ4le4ci1/N1lrvtFpU4smj+tOarc9n1Fl4BFI5y4B4/7
	 WdT56gq74+TCvL3AfLyz97A/W6++AFqKkvCJeaoJ+ESLDFmxwm0YmbrC+jIPUMdfghjsw
	 2wBaVMhAeC4rW4C4PQzgrY5x2KvXVKBnhnrCnVMNRla9B080Fhea7F4C4dc3YMFPKmEd9
	 Ct5brhCVPYWWcP/X/4OUdtbms82O4ItECbxI+qJIA/hOYPnpy45jZ9mDx0TCeInbDtEd1
	 9MUCwhiNFSc0lglJVvQRhWCjOlvdbOExTqGo98doEz9WYYNHdQWvTXh+3rdIULck7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfbwxExN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53632606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfbwxExN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0711F0089C;
	Mon, 30 Nov 2026 13:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046527;
	bh=zmcih7RWp/5wIHxz7LUTc8TsoR5F8QHEmYeVyRDDEmo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lfbwxExNOkAf0rL7Z4ia0qobOF2IhwDDcM/SkPuSrX/cnyl9/ypF08+CU5rS4l4aC
	 WQo9kDlbs6wOI1x75+KYgfWz05Y+VNuUUynPddpIaS8r6OyIQ12vzYMJegzU0JBNdZ
	 z55MgS/IK4xdnZ0jlG7+U2YQkb/P0YOp92fmyRPtDlvqJXWTHpNupIA+ce5WdZ4dnj
	 CI+tx5McTqsPPXAwJSG0+xxnODhsszZpFjXkSB76gsD4oe2/iKIocrSIerbwagitFa
	 D0DEA6RQzdkIlqESKEDdZzZCjOEiZHYkzTVVhBYTvCZv3Ov+pY0AwNVtAi0vfTNB33
	 shOp3rwLUgO9g==
Date: Mon, 30 Nov 2026 13:48:42 +0000
From: Mark Brown <broonie@kernel.org>
To: Felicia <gelukkig@halserug.nl>
Cc: linux-sound@vger.kernel.org, perex@perex.cz, tiwai@suse.com,
	Vijendar.Mukunda@amd.com, Syed.SabaKareem@amd.com,
	Casper Brokerhof <radartoren@icloud.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R 15.6 inch G10
Message-ID: <32b14ce1-4cae-4312-8aa3-9a1af083a17c@sirena.org.uk>
References: <e1c20999-1904-4964-a5c5-6055205aea10@halserug.nl>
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
	protocol="application/pgp-signature"; boundary="/GtosUci6jMXOlT/"
Content-Disposition: inline
In-Reply-To: <e1c20999-1904-4964-a5c5-6055205aea10@halserug.nl>
X-Cookie: One planet is all you get.


--/GtosUci6jMXOlT/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 03:49:34PM +0100, Felicia wrote:
> From ace786b2b47074b88a42fbaeb01c7c839e85b06c Mon Sep 17 00:00:00 2001
> From: Casper Brokerhof <radartoren@icloud.com>
> Date: Sun, 29 Nov 2026 14:44:36 +0100
> Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R 15.6 inch G10
>=20
> Add DMI quirk for HP 255R 15.6 inch G10 (board 8D22) to enable
> the internal DMIC.
>=20
> Signed-off-by: Felicia Brokerhof <gelukkig@halserug.nl>
> ---

This doesn't apply against current code, please check and resend.  Also
you've not provided a Signed-off-by for this from the author so I can't
do anything with it, please see
Documentation/process/submitting-patches.rst for details on what this is
and why it's important.

--/GtosUci6jMXOlT/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNfrkACgkQJNaLcl1U
h9D6HAf7B+TGar0LQJG9xMS2d3VpAegBX38jTt30AQ8fXtgqnfEVln1jjGkBWL5G
MYVg/7xzQkKJ+Y2pEpfFGGd2uE/VQQ5tl/BdYpsnZ/VBlsgjCkYrcrksspX6HvST
jstAv3DB+SVDImsJ81FD3tsR0letk3+WyBKLgYqNNNDROqIMNcQ7FHPrW+0goJTP
FyTE+FFTLApp4AqYL7wfxUUwm68+ibnlsTP/q3Vq0SQcGqwybpkPxyQhrqF/t42p
4+gTw9Fb67i7A2xVMd9mKGZfH//LIWzkABfaSi0WJsgtpRWBxdw7WQfsoa9Z4tZg
fpMCWAjTY43Uq5w9YzXzs7L2qajKZg==
=W56m
-----END PGP SIGNATURE-----

--/GtosUci6jMXOlT/--
