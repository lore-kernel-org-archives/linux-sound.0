Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125279;
	b=0XnkcPes6k/jOabi1GhfOvnaZHTvR2O5Eo1KZwqkkWhFSNH2s42XinRjI+JLGrHqbLn9
	 Jbhc0ZxtVIEvkowmSV3Nun5x4+/oEDH+OO0n4PcUD4SJKpxFplOCZaZ6QAfD1RbWjIvSJ
	 tf+9QZrBYPBSC8Jc0K4hDpL+8k8cTCy5hEXBr12J5kDXtFT/6kekEegR3l2DO+ZmI50N2
	 yfUw/OIH6iClPEP5CYFqi++IEsznW5pSquc36xuncCOGvDfeoNLIoDoC/MlHwB8kMJ+I4
	 O4ebIYqG+VBeo6m8owqEBWQ1q2rI7CyvyDHpfStT9lROhkS507arDTu9mhadclwuuGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=SAnunKWeARi6yZMC3EOldGSb7uJTYF33Sj22aqoNMpk=;
	b=dMf4BXXcXaaWtSugCjaakCATli84TI7uAJmpCyUkt6Qur4i2zpQGOp1flhK3e9Z1PLGT
	 T2er4l15g5WBCMKQUzRUTofEVQFQw2u9oKfUuQ7/v5k0ylICCPNpFC1D629/ukSaTkrjg
	 tqzrrNNsXj8HX5hW2/ARW7R8VF8iF5JN95Egkp7S/7ydZWzKHYuE9g3FoSbbj8s7Z5xdu
	 IVl0RBvAQV9M+kal2GAfvb0yxCsmykzeJg0JFK8cWlZ4zHNXgBTWnDH+Zcl3HGWsyJAuv
	 UtTR4DbLAE6g1d+jC/TeiB/wgQAhXNVJjHi1mdz/i/mnd4n4DrT8C3tSbZbrBGJFAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKHpPw+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90343606A31A;
	Tue,  1 Dec 2026 11:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKHpPw+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0DBF1F000C1;
	Tue,  1 Dec 2026 11:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125279;
	bh=SAnunKWeARi6yZMC3EOldGSb7uJTYF33Sj22aqoNMpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mKHpPw+aQbbwM3JeR4zXJ1tFjNBXcU6Sa0dkKlxlvclPo1p41Z8lrRDgouqlZIvvp
	 b5TUYBfP71ZFS2WvqNuIF60r6qXVgf0itHixDs6YlkXr++iNjAOQTXnkSy9bVs7NLb
	 P/dzUS0QtevOpL53EJO/OjhNk+aA7aNTFYs2Hg5WB/BxFz4phGyPGKRmxRXecs+gdP
	 XvaoHtbnH2XCZMmx0antM4JRMMtAElqm7kFjJ7yzGjtduv3boOSqtRvkEluANkYFmx
	 H4LmI7UY9OnePVCuRk+w3CSufC4sIhpOTDWAeeVB5YB1t7g8VqS6jAX2zePE8Yb8VK
	 BKoWTJmh8vAZQ==
Date: Tue, 1 Dec 2026 11:41:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: phucduc.bui@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Subject: Re: [PATCH 1/3] ASoC: stm32: spdifrx: Use devm helpers and drop
 remove callback
Message-ID: <a62c6822-38c6-431a-8d3b-48cd563a6f6c@sirena.org.uk>
References: <20261127092345.12383-1-phucduc.bui@gmail.com>
 <20261127092345.12383-2-phucduc.bui@gmail.com>
 <ea11a98e-8dd3-4fce-bd29-b5cc387f78a7@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="qNwv93ODbVqkMDQD"
Content-Disposition: inline
In-Reply-To: <ea11a98e-8dd3-4fce-bd29-b5cc387f78a7@foss.st.com>
X-Cookie: Teutonic:


--qNwv93ODbVqkMDQD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 09:52:25AM +0100, Olivier MOYSAN wrote:
> Hi,
>=20
> On 11/27/26 10:23, phucduc.bui@gmail.com wrote:
> > From: bui duc phuc <phucduc.bui@gmail.com>
> >=20
> > Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
> > PCM and component registration.

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--qNwv93ODbVqkMDQD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOslkACgkQJNaLcl1U
h9B2/wf+J7qM5XZ4ywlQ9KdNKv5ti1uPacjIvSoYe0BO3+1j1f4nj1mJUjYibP55
FFplC/sDypiTjBwbqymk8/hPwyXDskpk2dLxSmk6he6+fL1eCFd3dYHUp2TJ7gWr
quuyrwydSQAt74stC5547CTmDCavTRl3yDgsMxvV0kGIRLbiS+6D9Ze8+FjD/cEJ
82eUPp+k3m+7cKZliHUEXq4JiMsyXNEWc549w7kUp0sJmUx/yBtsmzrqwkfUC6oW
3zDRJFi1CdVQWRLar+WOGCS2aiYvTOrCe61fAF3PXrJNl23dwtdBzSQbzxaL+BJC
HYUr8bWcCZ/qSKHMEk6l7wHu7Q5aFg==
=haKt
-----END PGP SIGNATURE-----

--qNwv93ODbVqkMDQD--
