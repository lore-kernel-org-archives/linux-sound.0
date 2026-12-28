Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467935;
	b=1f/248vFkDypAWDR/sdlZUT0zCt3GU53QcaHutqqWNyjwsp5F6bH/mNYA8ZlyRBFKGKi
	 jkYDWgP3Xu/KEqsyb1GjKqGilX3i4220nmsdONeOltd6nbbMo2xgHgWzxdpIdwucDtHg2
	 cXVpIvbsZWoUCqBYpgAz/UnIsP9pkxAEgfhrM8Bj5cYq/VWlCFmnu26CYd0oGKqBOwnhY
	 jTdHEEz7UHT7KH9Rb8hdnLNMkHI/RWIULoYPVHADCb5w2DAH9nlztZthRBfoJSnA06vHK
	 S+ZsfU90II3qR680xFoRcHIwkMcOj6zpgrUidZiwRRkZpIuDS/qKPrfiIhsX7xDR+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467935;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=HBs9DBbk7rh6yZw4+90GZj8XAwKTi51mwQXYDZr1djY=;
	b=zH+aErXaxYr0nu3/oyKFqoDN/CaY+RgbcisHf5kZr5yt0jd09ZshOdXFKTfKqKogUAVG
	 g/2PSJbpAV9F1zzfvleblcQu2fdnwfrSREAfIDrJEsDBZ8jB26hFpvN9c9h85tlKYrHfo
	 QUwA5EoyCqBNvVOIOFiyKyEMDEpvHPHf4n8Ar5pEdAHrqXAXlWHc0ysvZEDYY4VU3BzM0
	 OniCzRXPvFUKgSZ4ixJyhPyiuW5hpcgz/bRV/gCVU5GRqIQw2kP1abSIGagLP2kzq1Wop
	 pYeEfpoJC2JUBUSMAuzr/d3SZgVzsmfy5bHVJtSyeLZh2zxpJRMqac5btSfvxLGtf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2CTWexo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF57D606A6A4
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2CTWexo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7271F000DA;
	Mon, 28 Dec 2026 14:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467935;
	bh=HBs9DBbk7rh6yZw4+90GZj8XAwKTi51mwQXYDZr1djY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2CTWexo+M/pfOeDlGYQ6ZNvEHBJ4n1/TFEyqooud1gJz+KWczbmuzw45JQEPd1Gt
	 7qfjsQFFy3XTRqSxPdnYATRMlmJyEnX81ZML+IbFpoLs83L11CgNhzjcCdEHNUEB29
	 TphVXarvqrQkTng9cwsbb7LkYGEFw8VvmrC7h9OetoPklo1Ldq+LU8j2botHK2iINo
	 kBBEaJMzvZAsUhPpBCrv/6wpe9D18IEMVxneEEGR9QBMJ0tWDV5Yyfo5M7zWNUy2IZ
	 WOoyWF5wgyzY+Qkcmde6oX50CL+jGBUxoOQCtjInxuQP2bNRLyocqm9Bc5N+DmXacT
	 +qM450U8htevg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 466044279579; Mon, 28 Dec 2026 14:25:09 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:25:09 +0000
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM
 clock management
Message-ID: <acfe5914-e330-4ec5-92cf-f594edc72a1b@sirena.org.uk>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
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
	protocol="application/pgp-signature"; boundary="D6IBAADAV6JdBN8Y"
Content-Disposition: inline
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Cookie: Phasers locked on target, Captain.


--D6IBAADAV6JdBN8Y
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 06:14:23PM +0700, phucduc.bui@gmail.com wrote:

> Link v2:=20
> https://lore.kernel.org/all/20261223125105.4862-1-phucduc.bui@gmail.com/
> Changes since v2:=20
>  - Add Heiko Stuebner's Reviewed-by tag.
>  - Add a blank line between the two clk_prepare_enable() calls.

I already have v2 in my CI queue, please send an incremental change for
the blank line.

--D6IBAADAV6JdBN8Y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJxRAAKCRAv73Ows9A4
iSytAQDhSoLVQ1Tl3XjM3aYa6VjBueA/CIEk6UAzguLPoVTDzwEAh33w4tO+hdmf
ZSpndcUz9qszsip54yqy7y1QOZlxMQw=
=NM4e
-----END PGP SIGNATURE-----

--D6IBAADAV6JdBN8Y--
