Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749059;
	b=0SaR5ZR9yKggm8jOct3riEScIOafzsenqdT6LMoFgotDeHjwQPlK7ggYCgkkEPOphsJX
	 w1AYWHeK8TmE72BiB6JAuQfz2FG8eI9GUg/1pNzzgocD/2rQ7bNdn+5y9U6Yy9EgU5656
	 YiNnHm2HIvfYyg2Sr8C5ekUD3Jzs0WLM0o/TG3MK1AG0QgJjf0Ykb0TUEvE3M/33ikxr9
	 qIqHCj/fH4hgxLQGM0okNBh3SSk9dbi18FmhRAf7jYOGJ2rSlq4lkRbmnVFv0W8vGEDvU
	 vqMdJ0NNcJaI7L598JMD3UWYlUILd2Ay5jiRtfiPFayYnbgcrz2BQ9ZH9/v9iEEp/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=1bZKj6e0ORwhm3+20kuNBZd8WwXpddR0IV0tHoPtglY=;
	b=BpbwdXgBUma1vbAmwChQuted47ntJ66HqVaCIjwWaGoU6M+daq1DhNrMYsS1EGGJ6u7a
	 uzZ1ialg/GW1IsOGR6qJpzE2mhu9MWVZRSVvl6SQuORP25bimO25Wb2cFi8qkKa2FUyQA
	 CP9rFbaPaurDR3Sex+WkefjM8N2K07kmhIM9ruChbCmiTJNTTIhaGtgY/p+OqI0d/QQ6h
	 GZyAdzz8QRflXh5RdBSwrZg4LprkXBLwGgb+4MS+a3VNn+jYoM/4Y7KKI02H2kzljdVX7
	 qMUi3/mIGKnFZGQPYLv/ZE/9lkCDbP7bstd7/ryn7C7dLTSrM/+k4ulD5+/oQNcjo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlE65NoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E3606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlE65NoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8761F00A06;
	Tue,  8 Dec 2026 16:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749059;
	bh=1bZKj6e0ORwhm3+20kuNBZd8WwXpddR0IV0tHoPtglY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SlE65NoZ7jsr5J+KSwjAqFsh18T8rHoqe4/BfYL/SqnDh2HPvWj5cJ9Z5XFEC+zqm
	 mENj72L7bh9nK0BNijpPcJr5N69aq8FCDbVxNUOG4+ZB0GUqg/x5aQD1b8cZK1M8bk
	 2IhEf+fqog/A0BV+oK9slRvfcO68xgYcA78Z0DQXlAssQ3fZsBgaYo78oUVuH46hGZ
	 cCaLDY9UO6QeTN8nq164DeeAfAIkCFoD8Yju6xOJ4RuWd3IgP4Ghhgfw5R4Tc1UA8G
	 clrEkIMztVD5DQC2QnAzoiu1tSH3/HofianuVWBYalAwdEdg7FiSaOZyPbjjFtDcM6
	 Ln+ACntTo3LxQ==
Date: Tue, 8 Dec 2026 16:57:34 +0000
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
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-ID: <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
 <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="5Xmc4aVRelpglpBU"
Content-Disposition: inline
In-Reply-To: <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
X-Cookie: Vax Vobiscum


--5Xmc4aVRelpglpBU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 05:53:31PM +0100, Olivier MOYSAN wrote:

> I can send an incremental change on v1. However, I can see that sashiko
> reported two additional issues on v2:

> - [Medium] ASoC: stm32: spdifrx: refcount leak on trigger start sync
>   failure
> - [Low] ASoC: stm32: stm32_spdifrx_trigger() leaks refcount on
>   start_sync() error

> So, incremental change on v1 won't be enough.

> How would you like me to handle this?

Whatever you send should be sent against v1 since that's what's in my
queue.  If additional fixes that apply to v1 were found with v2 then fix
those with patches on top of v1.

--5Xmc4aVRelpglpBU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYNv0ACgkQJNaLcl1U
h9C6BAf8Dey6bf2R5cs2YCjQxM/AW9irLTeaCyVAv7BWmbY+SuvtzLQu+yl5IfMM
iCDxnnT9zi0+OBQYq19ZteqUcc69l+jy7Fmf0FJfx3A4rl/ldeXyZxE3vFBN0+vC
kZ8TAemytgL1HgtXDzGAuTZ779RtYZZQpQoUjzhbSZKcFJ2rV/SeV49PXq2Qg6sW
1jGMQGYwdgu2C6+P98ZYMWCSD7jeZsUvKWru72rcYFPzoMNq6qf67fTr2zSnwe/3
xGWMEdSfI+KFXNknw8SiYjfAX/CgHxxlu0u9LZrVvLGMteQZ/ZHRCvol6wBm7IMP
hnbC+lp2WQXmEv/tWQMsguM9rsRRyw==
=KcgS
-----END PGP SIGNATURE-----

--5Xmc4aVRelpglpBU--
