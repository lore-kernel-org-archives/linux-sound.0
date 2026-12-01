Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126426;
	b=Z7izP/k/qzOxPcCUUQYu9R4QjiKXGJWUD8IPpx5uqNNR6VgQHmblQn3t8he4aKWnDDhw
	 YGxMmMbcz8W9us8UGNi6Zxpgj7TevB+LV9GjvHnI7tBCi4YjOYzVvF9CgL/STaysssdkl
	 QdEEDuqlJuVE5h5DC+J67ZWlzmuBoigTYrJQw1Kz7kymMC2K9jxD40eIaU58e0/JbQTPP
	 +f2wuXJ0LKzVNDnOE6qdfqmURa8njcAHYgA/C1qC0DGg8yZ1lcaTDe5xaBSPQbR598bqc
	 qrVfX8GR6ATbLcZdq+mSvUIlU3vfwjmbtaCG5Q7GzNLLRBLkbrEWrfmIe9JZZxhoiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=nupozUrybYhcQBHo1JD0HQB/NPuVQHsizY//+0ZW2ts=;
	b=TNuiA2dBmmZyhgOtce9wJ7SVaK0FrrlZfN50Z0j+J9HAf4AR95H7zF0l+8b/mjMWc5cM
	 l6O3vMpY7GU6W4npKmgs299LwvyB1iRJw2gdLwYqEFnJY6O11OC2OR+dcK99suu2773sK
	 TNLA1Bcr0O1YnkdKWSTdX81Iv3dbqDYPDFW/dMgCMNcYc/ss6uVM60j4IU+9+7241nq8o
	 BUFFzqp7yDH7QlBa7znwqLzFwMeXikaz1T6zI+wQHnja88snEKq5VS4cQELK00qBAXVbW
	 tyiAnSYED6RonSJjRbeTvZ8cjEtqWHqEVtnFRcYbV166lzgnnIDQs7d/3YEcvNoifJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ivr7ZzT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA49606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ivr7ZzT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F861F00897;
	Tue,  1 Dec 2026 12:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126426;
	bh=nupozUrybYhcQBHo1JD0HQB/NPuVQHsizY//+0ZW2ts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ivr7ZzT5LoakYVyL4gS5CrdcbdvzL1rduIunOvlevmR+elZyO5RiKJ+WFE4TYoAAO
	 Gg5Pcl81RUn6S848zWQtWex4yNcxtSGiPOk9WDXkpseoSsemixgWP2n/nREjO6Ym/a
	 0qJeJNejMmkDLGHaakZMDXqXjG3xa3hJih69yGXIWs1FDB5+BVla7cRHQLxxn4FF+7
	 CwZLv8ijXP3Vezw3XFwfsMvHfip5LSn9jO35YrGGQrwW0BJ9snPcffy8Tjpp/QYHEH
	 ma6hYAXCI+AlIWVVySX8iu+lxLMxnwc+kFCpXjgEfTy3633UAqB3BNCY3riO1yq4rU
	 CXeefMp5SzrHw==
Date: Tue, 1 Dec 2026 12:00:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Rafael Diniz <rafael@riseup.net>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v4 2/2] ASoC: wm8731: use one sample width for both
 directions
Message-ID: <a39cecc1-278c-4938-908e-8e66be98a926@sirena.org.uk>
References: <20261130201710.3737693-1-rafael@riseup.net>
 <20261130201710.3737693-3-rafael@riseup.net>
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
	protocol="application/pgp-signature"; boundary="zkdYdi4PbWxTh087"
Content-Disposition: inline
In-Reply-To: <20261130201710.3737693-3-rafael@riseup.net>
X-Cookie: Teutonic:


--zkdYdi4PbWxTh087
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 08:17:09PM +0000, Rafael Diniz wrote:
> Playback and capture share one interface format register (IFACE), whose
> IWL field sets the word length for both directions, as SRATE sets one
> sample rate for both.  symmetric_rate already makes a second stream use
> the rate of the running one, but a second stream at a different width
> rewrites IWL under the running stream, which then carries samples of the
> wrong length.

Please do not submit new versions of already applied patches, please
submit incremental updates to the existing code.  Modifying existing
commits creates problems for other users building on top of those
commits so it's best practice to only change pubished git commits if
absolutely essential.

--zkdYdi4PbWxTh087
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOttUACgkQJNaLcl1U
h9D6Igf+MpbmWjrSIrqn30lpNsT6y1MnioYFWSodBMc5vHEPQKMqp0tYiimSgRPf
2y/LsDiOmFYmOkhIwSmHBiOvcXa5Y9g/HCEH4f/UpftqzTkKkyojVYLCg485793J
aemhdB3A/EVW/SODNGy3EMJAzJKYXBHEUZqwCJlHDtnU/9R5zk/e/DHNuQ4xWqK/
aRofOMQpesFo+4p0GMySuL7YjlNvMWNvrOB9weQ5Wpm9NHy3WfZm9nsKiVfG3t/Q
AcKfO6M7tLyEQsLgi4mlBZ39eEc2Ekjg2jVp0kUPdSxYETrtfUUhHes+wvYJUR5y
z8GvIq3HiHm4NmMLZepaFuaMSfRTWg==
=PVnx
-----END PGP SIGNATURE-----

--zkdYdi4PbWxTh087--
