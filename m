Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311549;
	b=vZjKIBZSCIXptlkkiEeN6D0YIhHkIvbW2MWnx6fCKTEVT8WlSJBhMjSTOJO0VgBIpEOv
	 1a9aor0UN6paHASL+x/ehMK/2mgTIlvX+XHZmDWUrRX921KjaLJvQHmwDl8zZbp3LXUrs
	 sJ9PC7m/UjOzV1jgbkBPbykQaCShbZujwTSTOO0u4OUez0598RDqVtxp0vxB9oKWs5OVf
	 EJFJI2s98Vf/MhgHSs9pWzOCzLsMb3567bHxuMp3Ihz04K0yXJ+6apgaTTE+dUe9AFVXi
	 la0iV9KtHEWW/UFe88fbRdRqj3gq78isOab5wPUQukL0mqsN4DQ2QPh2KPNoiB87atQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311549;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=HHAyGoYQm9VcA+9KUccSoLOYWDTb4gmemWir4rvFjd0=;
	b=d/HJj02rlSmhx/CgrJ0N8rp7YMEUKRK2R6uPWXDHH7kdv/KxP1YusBIbVV/UDLs0C/6x
	 AjsY0f2JE76SvrAcqgC15JtOvRb7bCpVF3ThPz/CtnIfMdsv39JrYNl8H5V6HvDi2s3vM
	 OGou6yEJSqWmQijQZuS9BpTAut/QDpucZfj9Vp95dKmebx1LefOr4Q0X3hRxo61DZ32sv
	 RcTFHPbCDV20FGF+F89bGVVoE+TjIWAD+He1CucCoi1gpwG+olC7uhGvUd1OhfV4qvcPT
	 0VhK3bA0l3cLAgKfjSaXaTZAkF/5IOQN7ezB/xd9VyDUf9L1OTrBVBM2bb8dfUnVljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzmqCpqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF930606A334;
	Thu,  3 Dec 2026 15:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzmqCpqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BECF1F0089B;
	Thu,  3 Dec 2026 15:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311549;
	bh=HHAyGoYQm9VcA+9KUccSoLOYWDTb4gmemWir4rvFjd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzmqCpqnZAduKWmwJZ1lCaMbHefwi0xzrGsWdMwj4wN4iS4+YVuGoCOAW9sgcLGBP
	 aVEKs8HWc8k+pWoBlandoM8GY7GvGFAsMlG9VmpJTHXBc25uoTfenJYfuAllgIQcj7
	 XXxrqqnyN3udD7RBRrsmTME0vQp1u8jcOLyF9g0RXmYbfZTyKhWtGEUoemwgdUjvsE
	 H+x7cuxV2rbk7o2bg7whof1HXPB6aoD4XFnnt4kyCJPXGKE61aCHU53/mHiwaaX6O2
	 K1dL8WT/Vy+FsdelEJaekoHlyvJCkj65/O+2i+XGehuqv+5G6Gk51KoZoHkzcqPxcI
	 X/+oBY+sU8rFA==
Date: Thu, 3 Dec 2026 15:25:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Stefan Binding <sbinding@opensource.cirrus.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: Re: [PATCH v3 2/8] ASoC: cs35l41: Prevent software reset when using
 SPI
Message-ID: <8683c82f-934a-432d-bec2-e786ecffd811@sirena.org.uk>
References: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
 <20261203141359.150688-3-sbinding@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="tQRZcFdmEKvJj/Vh"
Content-Disposition: inline
In-Reply-To: <20261203141359.150688-3-sbinding@opensource.cirrus.com>
X-Cookie: Great minds run in great circles.


--tQRZcFdmEKvJj/Vh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 02:13:04PM +0000, Stefan Binding wrote:
> If there is any SPI Bus activity during a software reset, even if the
> chip select is not set for that Amp, the amp may not boot.
>=20
> This affects both CS35L41 ASoC and HDA drivers. For HDA this also
> affects system resume.

> +static bool cs35l41_is_spi_regmap(struct regmap *regmap)
> +{
> +	struct device *dev =3D regmap_get_device(regmap);
> +
> +	if (!dev) {
> +		dev_err(dev, "Failed to get device from regmap\n");

Probably dev_err() isn't the best choice here...  otherwise

Acked-by: Mark Brown <broonie@kernel.org>

--tQRZcFdmEKvJj/Vh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRifgACgkQJNaLcl1U
h9AR5wf/WI9hFfmYh8rr53CfOiqqbxjn9CyUFY9sqvzpCVfmodGCwSczwlJfNPVH
ejz+gi5jYPkwTrN4ZhJwWT5XSMDdQHY37M8rPIkvyKLMs07Y9KUxHBjkaAxwDsE8
VUcabJfr8m9KO1wov6XwdZAdc/1t/XIXNio67Ctk5akAGRsfuL5DciuEKn7WPsqz
us/OpogdnN+/Nwr3h4xJhIGyVcDgzCS5Z777pmSWN9KeYLY6x8sqdhrMyKkbcoTa
DZzqtel6FwFRmXbzBHOlmfrO/N4xSSPmiyMZ8+6ORUNhQx7llqvC5W/ts0qZrIB4
ks9Vb328fRXCnCNekPpuFxmHlyUKVQ==
=uWWw
-----END PGP SIGNATURE-----

--tQRZcFdmEKvJj/Vh--
