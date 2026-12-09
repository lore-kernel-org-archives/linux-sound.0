Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816956;
	b=yBxRdmekDVdfzP+OyBBmlug31rXiDFRwrzwv6sA/vsyjcTUMT+XR+XopzscehaP2ezWQ
	 YPYZsqB6wDWHb87DZRVm5mXnrsbkms+RG1c18v9FaYOoccu2cZa8BETcmiSW1XwrlJoCR
	 h2J/QTsr6I9G1446pbS48Lx2dm2FDqaeo3sYlw8LNSbDu6kKPntEBjyz5tVW7yCLzkfXa
	 JgXZKbQGAImRGRLZ/HboUG0am8bSqX8DlAvj1nEWWvyURJ+hSVN8J34Ci3mfMrn5c/m0g
	 bFYI1T+9wiKOJzkQKHfxKXOBat4fky6OrNBjhhrgvrXMW2Wn7syyZn66LEwFYLFbYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Bic6IsmlQ2LFTDdaTs3Kk5fmEefps5hRo0cHP5n0BeY=;
	b=mJzt3McLKrhLQWgUaJHPAQbURNekU3a48U/nwcGOV8C6UCJElJzpklLl0Ya+prdAHHqP
	 DtJISGJNUHXfKtswhC0y3nWpFC9WtnK/NBxQWYR6uY5DPwBsbPDsqwqa9SU7S5kBtdOF2
	 YIhUCpwR7WDckHdt10ryZkdpEs9uNmt1BBh2PDG1EDpR9U4lWxYK0PTx9NCmm6bviZJ/e
	 MDmGKqZwNARbSA4hnlnjntlhbTbivB0A3kMYPgVDqgXK1VVkmL3Ga1KF4epActxysL+Vr
	 qf5cy9ZyhuMd1JbPO/vMPYp77YZK822faEA/ADTXCB46p82SaC5ao/gdcEVrJKakQsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7KxApfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF86606A31D;
	Wed,  9 Dec 2026 11:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7KxApfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464A21F00936;
	Wed,  9 Dec 2026 11:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816956;
	bh=Bic6IsmlQ2LFTDdaTs3Kk5fmEefps5hRo0cHP5n0BeY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T7KxApfyijiESkgKi5eOw6RPQsq2QyyuTxdL6fQ4a3EjeyyiFqlehmpCH+2WLdA6N
	 FWZFs6Z+LV78ZgGgV3L5Vc6pIZcHrOHjI4x4yaeeLAkcnxIMuYG0yYMF+z1dATPCX0
	 J0nQOLEVwrL6i+oFzUrUV2Ss8SwnRkD0momgtYPMNsg69koBdxiwz6nEXHnOqJnQED
	 e684scpzM8y13ydktsspR7rtcVF+KR8D1SQq3rIug1fS0Bxn7uxIT2kvkkKSzw8xbY
	 0WkWuZKL7p+3RkJ1UUywJ4p6yUFonoqCaSJpgOtLJR+X98XIVKNkWJRHpnX4b8gUsI
	 XCCXvehVvxY2A==
Date: Wed, 9 Dec 2026 11:49:08 +0000
From: Mark Brown <broonie@kernel.org>
To: Bui Duc Phuc <phucduc.bui@gmail.com>
Cc: Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net, Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Message-ID: <f29f1c76-4e35-4915-a4cf-bd5a86fe7f86@sirena.org.uk>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
 <20261208111315.58981-4-phucduc.bui@gmail.com>
 <179673440060.6344.15255639697635349480.b4-review@b4>
 <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="pdZO6L3o6Nk43Gvh"
Content-Disposition: inline
In-Reply-To: <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
X-Cookie: glibido:


--pdZO6L3o6Nk43Gvh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 12:06:15PM +0700, Bui Duc Phuc wrote:

> Unlike wm8962, there's no IRQ path here, so checking the return value
> of pm_runtime_set_active() and disabling the supplies on failure looks
> sufficient to avoid leaking the regulators.

> Does that sound reasonable to you for v3?

Probably, yes.

--pdZO6L3o6Nk43Gvh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZQDQACgkQJNaLcl1U
h9DYIAf/eTEcIJUhV/ggPEotwz6y0S22QvmBInyy/Qlp4KE6qsYWtBJCuEkduj6M
dPu1EkvnV3wYUWK0rqyvJHuLsedqG2CsxfcUBWdn+VEwi9SsUagHdfIYdt06F3NJ
gSVCcycV4rZJpsapfxvU+oGIBL2kMh8MErMfTQzWunIRTT3YYytDz+5GUOlJArQA
mLfGgDeaMTFxWq7Cm8NTeKxOtEBDoky5/zjaCQW0ohLlCqwzLqHaHXtCT/55ijE2
u6IIV6qANjLxuEnzlmnRor/NFgqFYTnoDFMR4wH6RemBWHmYigGLLbjvyJgWHu8/
NKY/nBjpYdAPQWLZmRj6fb29Ast9jQ==
=SJYu
-----END PGP SIGNATURE-----

--pdZO6L3o6Nk43Gvh--
