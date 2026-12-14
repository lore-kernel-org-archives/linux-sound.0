Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249111;
	b=1IUe8ywsoYrbquVinEEw9/yG6OEleI9f4U+fhBUAY4fKQjf9ibzcI7Mxx2imhIibb+vU
	 pTkUbNInux6dgnw+gWqCPmEXt02DlrSb3Uo34Y1PyhfDt8gYKinsn74pGEkRfZtSUIxtd
	 ZPZoM3jFC84WMwQBzJTIxpI8LjiA6gFQLTAkY7weOXfcSQsiF/FtfHXzRGAyjhEL3fK/D
	 mNe5lsbPgPzNPDEyPDgscOpODYuHL0PPf5GPvZGaZqjGUBBO4bkd//av/tJcHxZgG2JxP
	 2qKUMjPnPSgl2NfT9b8srOhLgoy66ALiFpMyEClqev5TvnzLr5CFGIrTchXA3YGW8hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=ZJr1fuei57GnDiZXyyve8vEtOutgKTr6dHc5E1voYQQ=;
	b=b5bh22kQAclNGoznr8uNqPPbDafRLlfDczdPYJhtiU1zfkS+FpYRdOW3Z1fP4qvjf9DG
	 gxRyR2DFhlS5c1QmzxciTuDlsmcCEYx0ti0FsHFh62Kk6FRlcX0IQ0F7ujJCAw2/e7A0W
	 fm1ghh8VRCxYnsqdfJVFnGLD+wHGxPZnMtCZGDHjcxdn7EuCRmO/sUQfMFypMfDGPbCVc
	 dsq0+WxipIqDRH1CgbNNYSrs/JqRQvmvCMm2UnZUyayJgkDSnQ3QxIk84Y6/IUQWFZDHi
	 VMZlIjBkFQLVJuw5G25AWHqNyxpk2fxB1K60e6jOz4k9RHhtXT2QRGCPmmkcU4yDPzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="do/H+wIb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A39606A31D;
	Mon, 14 Dec 2026 11:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=do/H+wIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1128D1F00936;
	Mon, 14 Dec 2026 11:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249111;
	bh=ZJr1fuei57GnDiZXyyve8vEtOutgKTr6dHc5E1voYQQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=do/H+wIblV1cs2VlzsprRVEWv8Kw4PQc12g9PYGbgXY+/A0FzBT6khYqpg1KcLajj
	 yKrF7DnV6X3aTuHdqWnx5ABr58KaP9Npr2T37GbSYL0uR9ae8pQJgQWzjH32sCWYCC
	 GP3gMNRgEUzDJ/gEd0CAGsndrL18lp8cTONiQiRofRoggW2DpyyBedS04TIw4Z4x41
	 MnoGFcemM2Ytxqa3YydtyNOgcAeb/2o3Cnf0hWfTiQFQZXHJECFINErv7PGo4lgwUp
	 +1ncMF6Vr2RxqMxcJZrk3JvlBuhQoAhaWdFbXJwSoHkah4GLteBwRiVlzA9qFxRNbY
	 7+lQght65d4HA==
Date: Mon, 14 Dec 2026 11:51:40 +0000
From: Mark Brown <broonie@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>,
	Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [PATCH v2] ASoC: uda1380: cancel the flush work on remove
Message-ID: <bd384a04-fb1a-47de-8195-957e0fa3d357@sirena.org.uk>
References: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
 <20261213141624.3543623-1-haojiang@stu.pku.edu.cn>
 <20261214-piquant-generous-dingo-c52dfd@quoll>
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
	protocol="application/pgp-signature"; boundary="OIZ1xZGLJ0D8aNAw"
Content-Disposition: inline
In-Reply-To: <20261214-piquant-generous-dingo-c52dfd@quoll>
X-Cookie: You buttered your bread, now lie in it.


--OIZ1xZGLJ0D8aNAw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 10:07:52AM +0100, Krzysztof Kozlowski wrote:
> On Sun, 13 Dec 2026 22:16:24 +0800, Hao Jiang wrote:

> > uda1380_i2c_probe() allocates struct uda1380_priv with devm_kzalloc_flex(),
> > and uda1380_probe() initializes uda1380->work with INIT_WORK().  The DAI
> > trigger uda1380_trigger() queues that work with schedule_work() on PCM

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--OIZ1xZGLJ0D8aNAw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf2EsACgkQJNaLcl1U
h9Dl9Qf/beXWJNWPw/Tk+9n7YdURTXTFMo83p8tbtyDaN0swqam19wxh3izWZc72
h39u79TBAz40lAB3Jlhgz9ku80kFRUyCn70cUNUgv0VA6bfQiBG0H50qxWYjD4FH
ssNdO+O64Q8r0u8WYDXVvChUafryW8LoluOfMbycLefEmMGQ/Xt4CCJXgTfrCbg9
bMUsz6DHhwe6Qo5+diKGJBbf1MhXU1Vpe+9d+3qB8lme3nddpqqwBsdBvAyS1t6B
3+ImJg3DNhq4sXOg8UPeIAUJ+9l5TSGnyAJItDmB7v/5tV0uKi+8SH2XRXAEGaEu
JnB9VdQNaSIDh7fuLG8Mr+o/GEKRfg==
=yeFF
-----END PGP SIGNATURE-----

--OIZ1xZGLJ0D8aNAw--
