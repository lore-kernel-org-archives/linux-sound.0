Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747821;
	b=Je0MZYvnR8OeHNSKtox+DofDP4Vmt4jTWWYkra7m1uYDrjGWFexeF/S17cdHrr6fgQKq
	 WjjQshmv6aKfdtQs4DpxzJn9tTboQc/U1aqfYN8DTuQqxTF1dBQ225ttpyIBPTpbJ1Ywx
	 ka9yhNwkO5AKdSdl7sp6I05LNJ04HPzbDd5m175UthyJi+jrwMsFFizr8xnhbwIWy6/up
	 u7lylST120xclgHPZ4ewnI0Gdvrq99jFe7R6KQPAJS8IoAQKj6esCcit7XGqEE+W94HfK
	 tG68VXOi1JLyaVoNmdo3JLGnCowfc+mZuuWIlKBLygjNx+R5E6uWtPps+Ah6q9yhfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=8HP7h5xChKQ6KVJe4dux8JGHOTxz9fSVvwu93vnFBoc=;
	b=oT1dKTGeEcuGRTK9+XWbw+sNmoeqnfyOIG+cteMwZBQDzk6CDpYCg+LPq/j9lTT2KZ0g
	 ZW5MRnUrSD6VL+XNivt5CQROZOkOYEfswqxXIyT1u8CUgy2m84t7S0avEMUnQHZhy78Wk
	 MFIdKyBVE6VqbPoMxvV1WjbqlE8NjmXvliu5GnjntnikZ3agxhZgYoAkgTJLggpSrqyJE
	 QcqV1kY9dZm3vIGIYAmq+9sC8Thc1BpixzcDWaET/i+Fdl6km8Tl79JupPa9oAG59nV3a
	 crJ/f8pAQ80BlgAk02MoOk9D9e+EqEZMdyqEH2geDOp+YtA0l5iAfzM06axCvl4CxSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4er4668;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31224606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4er4668
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942FA1F00A04;
	Tue,  8 Dec 2026 16:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747821;
	bh=8HP7h5xChKQ6KVJe4dux8JGHOTxz9fSVvwu93vnFBoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S4er4668CTN1uqDyE7OJ3ck16tDc0hG11QwjBFOQ8Y9jTc1tSOBp/y1tblIMw+vof
	 YsLH5b6d69eqhahyKDRJgCMHZpI295a4NivaqGbqowIw90afCog/mI2luCSRVdR8Zv
	 fNgE/irE3Fm0D1DeMWdYdvuSuhuwflRPNmzUUM7e/sp8VmmmlB+n9cqZe6BmWjT+qD
	 FG+hhx4X1+Xge+B+3mV8aCXUXJvpopw3oA+JCUbCRz5h8XTCkBNlsPTzbyqHqRte93
	 KOw9NyNW+FUuO7pQZM0+gtTLUqoREZp65EM9MOxDd0U/YaQxJkGi55jhkNnA78Pd8g
	 4PdE8r8MfM4NA==
Date: Tue, 8 Dec 2026 16:36:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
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
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-ID: <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="kZ+aUrHxYsPUZgx6"
Content-Disposition: inline
In-Reply-To: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
X-Cookie: Vax Vobiscum


--kZ+aUrHxYsPUZgx6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:23:12PM +0100, Olivier Moysan wrote:

> Changes in v2:
> - Fix sashiko issue "kclk disabled before DMA stop"

Please submit an incremental change for this, I've already queued v1 for
CI. =20

--kZ+aUrHxYsPUZgx6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYMicACgkQJNaLcl1U
h9D3QAf+K7rz0OnJ9/BBf8CuTmdk3R0FasmFkKOgLbvCY/FU6ZPt153vM9g8lUKQ
3HqzeL0eEsDbZF7sIPk1tJfVgXCLvGDGDjBOTAsU1WOziOMR/t4I4tI4blQOxb5f
1xjhPZ/BMZ+jJAjKyKLp82aEZOMgzR9pucGffA5fEiYcKsawZLmlpt/T9pdnHY8H
uKnr7FLDLLBAc+ApGf+Sm7ElCENZZNzuCX2xT5Y7HubB0NqXkctKFxfVWa6dROe3
n9DUJ+Cm7BnGcR4GJ8Ka54drqyE0/kuFYMyS9w1qKaneTmJ+Dqc429RTKXpEQ4SU
fBGaNExoO7+Cw3ak8NF16/xqVIpYXg==
=oUPq
-----END PGP SIGNATURE-----

--kZ+aUrHxYsPUZgx6--
