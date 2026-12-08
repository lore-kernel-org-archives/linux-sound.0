Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760204;
	b=BGkx2tQo2kJq4JqY5wlBPd0FT3rWe4Zv195F+050yjp/erepDwvhV4DlKLAAg/PaeUQR
	 0frZMYL69/wCFL5Z/y/hCIhcf2LfzfX0n+UDtMNi0DNqgwPpg7/WAtLICwZeoMiPsMFBt
	 d/LKcO5H9uUbotmpODUmGWBJ2rsYE93v1Gna11vRCFtLAgTFqq35Td/toGk+jjc2SOJL3
	 AiKk2k+PIGnAFO/0/3OkRZQH+Ii60Rf9RLNJX3sNDtfTOKn3NVCvEIgwoK+s0f3VmS3Cp
	 oPg5wDLL/Zb8Z/HOiW0cHkqqLZaQwKBkHfqZkkHF9bwZSGaB3Bbq8GwsOI82wSi0vlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=PpjHeTy+oIq6ufTwcZxFMsucLNjlVurvphi/s9/plME=;
	b=MZz8DdIocSRYKJ7PXVgj0UWCzULGGj1laHBJDbBVN2VE2CHDxJZKNpi6bTJk0Ob0PZWd
	 vb6/BQaDDlOZ5bIbmsxH55oRciaDZrxGoN3Dh3MeIVEwp/4vITrl6d89ESO3qokrlbOkv
	 k/V9lqZ/W7BqnnNeiniiNafbwmtULE6qy6NTrlcZbMUP/8Nd6ORZnoousRGF2blZA7qXu
	 YwiVwLb6mo0kVD2S5YpFQ8qk7yKmLoqGet5L1XG5eyUzwH4AAALw7wrmtgAUT+/iStyH6
	 z52yQYMWJ80rUGD7faCmT5L5BwfQr0JogJPchh5ZH8o86XIHpKYsDvmNoRCicUJlrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzD2x3ly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A2A606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 20:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzD2x3ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC1B1F0092B;
	Tue,  8 Dec 2026 20:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760204;
	bh=PpjHeTy+oIq6ufTwcZxFMsucLNjlVurvphi/s9/plME=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JzD2x3lykekk5mL76pz/tkKSh9AV1pVb0flr+UtvbALCu/U+Lu+gDXjtYs/Nebka/
	 NnJDY1jcXzIDMjxKTe7MMwcZr5xJ3ICdI1q/WrYfC6AbclJFzGB9Miec1lJiuMIWHU
	 j4FkTEmMxRfCEkwrtikg2uQ4coDCCXZSkge72ZXHUhf8CduHDtLVKM0GG+cF9yix6b
	 oB+qIPznB/CxqOiDI0ikEy2OKH4zpLrREZLFLpXQ35RLaz8/3+EfLQzWIQ57CvWk3G
	 y4I41gLfH/dgYnSr+fr3HUuHOPG4yjFnUb4U2TqgWPE/f9bFJDNFvzHo0aujFL+rc3
	 tq76IQBxsr/wg==
Date: Tue, 8 Dec 2026 20:03:19 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	phucduc.bui@gmail.com, olivier moysan <olivier.moysan@st.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before disabling
 kclk
Message-ID: <3bbef3e8-2392-4361-9371-b5a2a4f1f68f@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
 <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
 <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
 <daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="ajuJgorzrKGiKULO"
Content-Disposition: inline
In-Reply-To: <daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com>
X-Cookie: Vax Vobiscum


--ajuJgorzrKGiKULO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 06:44:15PM +0100, Olivier MOYSAN wrote:
> The control capture path can start DMA before kclk is enabled and
> release kclk before the transfer has stopped. Sashiko flagged the
> teardown ordering.

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--ajuJgorzrKGiKULO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYYoYACgkQJNaLcl1U
h9CXTAf9HmP1yzOF7HiNj9banni2dzgFX5J23K4/Hj/AvPUMRgdcmLfN6e0Z8Cj4
ZB/fwY1F62NKznxhm5gPrVM3gSjsb62lSSmMcjuqVihYwOQvOENWMiElmmTeSPRu
vsXMa0klhQxB4VThgS1G+cVHPZo5waK1tKF2ZigSKKj1m7V9CR9H01bImG7tikQH
M5lbz4uB+cgT1YuSO22HO/htZT8X0QkP3WuyZS6gwY6vlY23Zg4yGgjbbW0Q0awF
z9W39t9sTxEgQrhLUmi3rLjf3PvXQ7kFx8qUCbYgOQxGkWmRIExkPW/pSXp4XknG
9jYjoNUz5IEceZKmdbelf43CCMufow==
=DHkF
-----END PGP SIGNATURE-----

--ajuJgorzrKGiKULO--
