Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387849;
	b=vjubP1esfoBED1JIUnt3pM0CnsIHolKePUkyBDsO85D86VnVrJqTAB/30PJ7XBDd2Z7r
	 Nrm/OdO6dfu55/KUlGV58MoW0DdFsTNaGKt5Hp0VUvPAOaBDvrHN9+L7R1bhz/HFmCxZX
	 r9xxDUHltin6nDnIGq5xs05TnkZcJmLXHyxxhslzn81L629njDbXpZufEPPEV/9PXJjQL
	 MipM5mEZQ4GFICCbChEpfpJCWNbBxS+zaSrfAcEQg42c0vM+1cz+6M9cH9vGXvEj5TcqR
	 yHCCsutnGNnfFynNea1qXeUkxUjwde0nI+hRXc7eQp8LfJdJW2TDCz5an7jHM6lmcqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387849;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Hq+cCKMR0NjgA2CG4Nj62IojXtNJCj/ycHRGNXQgoE4=;
	b=JNKogxctXdQKMHEr7kH+EB7+C0iRxpSKL9/3+eYTIqqpXLC9kff/44ZjghszWd9t4W2l
	 kDxJeZK7IIecMrX+vrNEv2tiVd95rdyAL+1nvh/0Km6vqgKTWXU0d40mTjMvR8noNNZjZ
	 5jkbAYke7vsTJBYhQ00+rUNIVOLZy1wIMz4vt4Ob/O/b+G6tmZWJW3/dp/aiQApepn5vw
	 MJyCanX9MvixBlzep9FBLdr00bkCwgXXKUaMpDKK5qpcMxeJkoJn/6cYnMlktYsyoOflM
	 nzGRfh/yUd2qDf/mWIP8qb1ZtZCWKL+HPXlx5jJKLl2tMkunABeALcA8Pbz7gkK0k1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQolzEiF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E490B606A333
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQolzEiF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2CD1F00897;
	Fri,  4 Dec 2026 12:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387848;
	bh=Hq+cCKMR0NjgA2CG4Nj62IojXtNJCj/ycHRGNXQgoE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eQolzEiFrGeU9WMRZXpH+FXHgSy7Lfcf05u+AZ/5THs1JzAbOtdBrJdNvGlsinw1W
	 zEdXIVWLFu2r6dlj3vUYYBLrO90SmLgY3TKIEetQRIwFCK8J6InAcfuPEk/LRIVttK
	 urwvbf0Q3WFyAt6dbF5h0ptmw/WgWMawEF4JcRjUc42deZkQbXi0BgXhRF4viB6Gya
	 ddBeo+rOmXAAC3d4tk1cVIB8SVrWoHi48kYOjcQe0RQQFQFpwrF9d0n9S1xjDu7Uq1
	 2zGp5JjL/f60bhpvIfGCwmD4IyJkYaQ22A4fPmW419fXeMlN9+cL+toM7+umjjr8Pa
	 FfrKbJfGfgW3g==
Date: Fri, 4 Dec 2026 12:37:24 +0000
From: Mark Brown <broonie@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 11/11] ASoC: samsung: i2s: Allow untainted use of
 driver_override
Message-ID: <48a9390b-2733-4c60-a46b-5e9ea924ad83@sirena.org.uk>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <557514c4897e4c4f4dd58dbb8a4ce777175bef7e.1796376468.git.u.kleine-koenig@baylibre.com>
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
	protocol="application/pgp-signature"; boundary="p2HBcS0Vgg3VHZtt"
Content-Disposition: inline
In-Reply-To: <557514c4897e4c4f4dd58dbb8a4ce777175bef7e.1796376468.git.u.kleine-koenig@baylibre.com>
X-Cookie: Even a hawk is an eagle among crows.


--p2HBcS0Vgg3VHZtt
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 11:47:29AM +0100, Uwe Kleine-K=F6nig wrote:
> The driver is expected to be bound to devices using a driver
> override---see the respective use of device_set_driver_override()---and
> so should be allowed to match via that mechanism.

Acked-by: Mark Brown <broonie@kernel.org>

--p2HBcS0Vgg3VHZtt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsStAMACgkQJNaLcl1U
h9A/UQf/WiIQ6Y9h2c737JLvRtuHnJYPDQgJURl6IRBCRudfnNa2xUtIe0GQiQUR
d+9yJVWWl8VEcnHf1/tokqTChyhemLNpYmj2ljWIMansG5q2GY4t7HZCZ5XdvMzj
iLXq6whyx9n3zcohbx/iLYQKlOoS0II+2nRSgz0cD6HVIvBWtOfbymeIW6VAVhhM
JRjPNANghL0faoZcze+fr8Yt3GXR/Iqtp5GrgT9DO/X6RF/a9//TUTZbQB9O0We3
1GilInVc8lSxkrVry0CaBe5zvPP4jkSbqvFFpH0AdYrniI5xjIlu2RcUNaTbCm+i
pS/tjFbQp1xxZp8UsVcxwIYgAvKI/g==
=2Qp1
-----END PGP SIGNATURE-----

--p2HBcS0Vgg3VHZtt--
