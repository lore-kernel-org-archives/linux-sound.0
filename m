Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049345;
	b=T4JjXsZv50FbnJInYQssIuWJCGia+6e5EN4xQx/GDIh++jzIUCKO9ojOg48nLp4LoCxw
	 Zgk6KYhdAkPkKQPamICaAfTPKrzwKWraSrizLD510MdhInI7Rh1FXCMNyID47DSX1UcQr
	 vRAJ8/FamNOWXMoUTqy8APmCeSFajka611Mc8WRYNwoInQgrpkNLpsDvYo9xOKxqHzfqi
	 R0NrBpTdBMC4UIzYbXRMxnQCIqyaR39opQy/KIQRlFXaC9RgRzFffFa8rNWbdUK7KYIHE
	 ZesPto+6RpP0WE9V1kEQHzjC+Pj1Ygt7K9SG1uK6hb7fJ8rQNKLsNa+gI7fLEhyi29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=GESXwsCcF6Uu35ZVD6l59krRqlXbrPBMwLiHpct7Pvk=;
	b=diirOfni+7lzpA0DSSKs87wS252hbxYW2Noz4VZi+zfFPMZYwNrJBUQQ/VXo+ugCqWuk
	 /9fjTy0PwtrmAS0gU12zBpxFK4tAgnhrLJ+6UTld7i4q/TCxeWb7iJ8pD43FXdXc49q8q
	 KUNwza51U6MLNwJ5tseg2f14EqUyQInBPAPfOmeuEMOOTgdMtJSI7Nc755W61zVhe0RXv
	 Wqnf1YZgoyva5X0pnVAtMbn/jgR0K3c0TqU/y8dk6p+HGplp/HgW63WijUe/ui8jwF4sz
	 Oj15yrZNsfxaeMDu1Y5CjhHcXv+Ixz1ML3SLiocgljzbxRkgFmZR2pFdlpA3oytAg4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM6P74Cj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAF8606A31C;
	Mon, 30 Nov 2026 14:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM6P74Cj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF751F00896;
	Mon, 30 Nov 2026 14:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049345;
	bh=GESXwsCcF6Uu35ZVD6l59krRqlXbrPBMwLiHpct7Pvk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bM6P74CjsWN+IfUIVdZz2mMe4TiU4bbwj7OoJg57A6Z36DallFoVohNCUo7vjVDx4
	 JVR8j+KLwZeqDrLSX1S0TY0cw4Fh1qJQQWZR+/s9RhvMUBIbmuszPUbDhndHJ4BDtB
	 S2w9Z1P1y0Ggi9JC0hq49uBa7pcUwuIzcFPkc2jbNkO0/OmX9ydaTn1WutKZHVaRP2
	 35NRysA+wOAyPEBQdBsvu7/cHbSyEPaZ1plF40lbOszc+zkoPV/Aaicu7nemvCp3I7
	 AnvK289KhrPj8PnQR8HxS3TY8pQsAtbyaUzamxhSloiLDDY6eHfMmubtvVc+tnyyyY
	 Ow4RzGfsxEqCA==
Date: Mon, 30 Nov 2026 14:35:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
	Maciej Strozek <mstrozek@opensource.cirrus.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver
 properties
Message-ID: <17ab3fd0-288e-4cc6-8980-a41f33ffba97@sirena.org.uk>
References: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="//+XkQk+qHnpfEED"
Content-Disposition: inline
In-Reply-To: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
X-Cookie: One planet is all you get.


--//+XkQk+qHnpfEED
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 12:17:02PM +0000, Srinivas Kandagatla wrote:
> sdca_asoc_set_constraints() installed channel and format masks via
> snd_pcm_hw_constraint_*() from .startup(). dpcm_be_dai_startup()
> aliases be_substream->runtime to fe_substream->runtime, so those
> rules leak onto the FE's hw_refine() and the FE wrongly inherits
> BE-only limits. On Qualcomm LPASS, the WCD9378 headset mic is
> single-channel on DP2 but exposed as stereo by the FE, and arecord
> -c 2 fails with "Slave PCM not usable".

This doesn't apply against current code, please check and resend.

--//+XkQk+qHnpfEED
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNibwACgkQJNaLcl1U
h9DtOgf/Sa2gkhl7QkP+06ln149vlbidMuauTRH/JTNmhymRL2vAMRjzUdr6uQRV
TC7gWaOKpoQdC0i/jFPtzcwGAKPiSKW7qsUZlYO0/ixoOfP2nL7yR3qizy5BSnQ8
OtOTjTzJRhnLEmfcEZyXZYHE5JxLO8RsU2GFh77H8+Tfshaxulfc4SX/FkCE0KDZ
4Wz1Cj/joWUhdV+64L13I3pcP/whR2V9E7xYSZnUiiQkP6nM48hFQiiadNx8Z1HR
S7Z9WidCJJyfMFcdZWdZH0576T+3sPqI3wv8J9cjInWZ8LZU+2PE5PYR8BTYPyTQ
s1wuX0u0KYDooP7aXphdF4zQNmi9rw==
=KBez
-----END PGP SIGNATURE-----

--//+XkQk+qHnpfEED--
