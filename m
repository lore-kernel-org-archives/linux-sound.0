Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737464;
	b=K+HGyRnkFyRHwJyEeDm6cZRiKvYhQPp/2UI2XxpSG18xRqhRxes7Ouf1I0Mg5l6VLwYi
	 dxF8gY3JTxxMBN4JUv1ppelpQtkCgCuZ0IXaymBbRGiOP8mV3xQC0C9X9b9AcZVAd6cYO
	 ggXuDddv9PJyrw03jS42fVseGNkhba+OrJZFjhxbr7XbxU/o2aRbTHCqHgXxqDAuxsVc+
	 IdhJSbp2r6wv2mCL8TRjEao1EhrmfNcxN0WlLbg0tGK5CMDZ9++6LCz5RwzOqmlzyq2CH
	 Ss1p0g3Uy0aKXGsfy7E6xgepfoUbehsrHXFF4IPUWXOTeIaapaI+CSfshfnpS+MTjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=07YadsSuIayiPRQnEtcZ00FaU8iqZU9DMt8KzaQ1y/M=;
	b=BScwk6zQsAPMnx5FUhprI796kd/eZneFYfsaVb1fVMGMWfO6Y+1c+qeOj/rjoiIZfNWy
	 iyoabF3hlS/RE9mHLEdlGI2ihtdqA5nLR7vJSlOI2oTB+M9OjnExsY86wsXOZuXIsYp3F
	 U2wSlg/MMfxbEeij5yhL1bb07v34pKTc5cVtjYB5tRK9HC//IWpSFRUkdwq//4Podn1rd
	 rUDRWqaQcBxbf8CsCC0O2gDxoHHTNr2rvp2g+AjwkBZUSUVLAtKFC1nrbpGwJYmYDEZy+
	 7YpMZrFdOEJAGyYFAeoq2TtM2uexvBrR/FSTiymMl1WAwav835eBycid5/Vt/z+XpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfWRfWdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0A9606A31D;
	Tue,  8 Dec 2026 13:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfWRfWdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9271F0092B;
	Tue,  8 Dec 2026 13:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737463;
	bh=07YadsSuIayiPRQnEtcZ00FaU8iqZU9DMt8KzaQ1y/M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XfWRfWdAy6vyAZfqTaQao7CLHh4ipllUIoiy+S+aK70lczTr3/etv0/zie69stgoe
	 EYX75B2/ECU17KbW6UtOx2wjKDH3+zJ0CthhCJl2i8bUB7Hq/voqUyHnHDLDCVV0nx
	 bh8O9MAKkS0mj60Z4X61tMIBgRWyr+5lTY/cpBzTmQ6Pv6WHnAOA1DUu87eawDrcab
	 8djiI7GJMlUrK3WE6IC54i68jA4ZaASCK92Z8EtgoSpOsKzlg921nZH0bLh8Qs8nKb
	 B576Z2/V9c33Oeu3EJrQS2aCGsY/YyFEiZWIPLn3Y9V8R89cZ3bYbT00RODKVTSvb+
	 PqtPBvUr2fZ6Q==
Date: Tue, 8 Dec 2026 13:44:18 +0000
From: Mark Brown <broonie@kernel.org>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
	tiwai@suse.com, cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
	baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com,
	v-hampiholi@ti.com
Subject: Re: [PATCH v2 2/2] ASoC: tac5xx2-sdw: use raw regmap for ACPI
 init-table writes
Message-ID: <7837e629-f290-4fbc-8739-01916e36f2ab@sirena.org.uk>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
 <20261208125316.1322-2-niranjan.hy@ti.com>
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
	protocol="application/pgp-signature"; boundary="9hCq5Q+prHdO2BSq"
Content-Disposition: inline
In-Reply-To: <20261208125316.1322-2-niranjan.hy@ti.com>
X-Cookie: Vax Vobiscum


--9hCq5Q+prHdO2BSq
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 06:23:16PM +0530, Niranjan H Y wrote:
> The ACPI function init-table uses paired 8-bit entries: a write to
> SDW_SDCA_MBQ_CTL(reg) for the high byte followed by a write to reg
> for the low byte. Using the MBQ regmap for these writes corrupts the
> high byte because the second (low-byte) entry triggers MBQ sequencing
> which overwrites MBQ_CTL with (u8_val >> 8) =3D 0x00.

>  };
> =20
> +/* Raw 8-bit regmap for ACPI init-table writes =E2=80=94 bypasses MBQ se=
quencing */
> +static const struct regmap_config tac_raw_regmap =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 8,
> +	.max_register =3D 0x47FFFFFF,
> +	.use_single_read =3D true,
> +	.use_single_write =3D true,
> +};

Should this add a .name?  It looks like you end up with two regmaps for
the same device which will try to create two debugfs directories using
it's name.

>  	dev_set_drvdata(dev, tac_dev);
> =20
> +	tac_dev->raw_regmap =3D devm_regmap_init_sdw(peripheral, &tac_raw_regma=
p);
> +	if (IS_ERR(tac_dev->raw_regmap))
> +		return dev_err_probe(dev, PTR_ERR(tac_dev->raw_regmap),
> +				     "Failed to init raw regmap");
> +

You need to add a select of REGMAP_SOUNDWIRE.

--9hCq5Q+prHdO2BSq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYCbEACgkQJNaLcl1U
h9AE7Af8C2cJ+scBB32IInMBpWfs/5X+tx6zZi/0rsH3q+RTfXkLg83kwSh8tgwd
iGBLEO9lxDk9XA9WMuKufZPRwKqbDCjDnIgd3BcomWqadPUegC+UsH1PmWla5o4z
Bo6KeHSEN1iVABSkgYVjcFr4AI5GVxWR8pNKt42oxd+m3MPGTBWz7e1WVOeK+g73
q4Rr6ZC3jWX8I8guY1vj7U4T2ayawZmwRH5hJc6XrVQEECoZzWieiqwtvlVbeB0m
psracHcN1O0R8mjxlZcmZKsSK+y5dvse+ZaNegDp9I1se6FN4Tq5YTKcHeICGzPG
epjCS1hrWEXRXEyF50HEIMv+5tKAMA==
=3Gan
-----END PGP SIGNATURE-----

--9hCq5Q+prHdO2BSq--
