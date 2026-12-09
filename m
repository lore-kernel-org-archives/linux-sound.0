Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817327;
	b=pb/8NXtoG9ZTxHdD9cSrtrU9fY5bY9DsHpWqAgxeHPBMUVP+Rc6jrNZhYLZC6Eu4lNNx
	 PXo3mZvOAeFoggz/zx97/DlqJtLqyiqGyrbS4i3j2OCV3/s29RJ48zxgvAgqiC91u3O7I
	 fPXRgzWpjFbt+G4FAjFn3JSRKN7tzg6lJihEG2jKKUTNiG3r3o/OPjLvmQFUmx8qeZhuB
	 qrXAzyURoj7Uu9sft8DOXDfL38s5J92wf4F2GFBgth8ii3WauSxmUtWjLnX8o/KN+7muL
	 1yMkcyRaD3aWykSl3nDgeLCtFpyuKVEeMgTrOPKYiQ5wyl5UwtLnf9/XcMTcOXJyyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=A/upa4Q3w91gANyoLpAcd0dVTCA4zWwSh1nvmbuUlcs=;
	b=mVHCGM/2pE/yjfmPCuDEbjuJgqJscbyrtWOszTyj31fE8f58AZ9jAmtPzakV7zYlbW3j
	 XFV6Lwyjo1o5gi08onEiTbt9sF3gPaax0qkpvBlrIm/5CzUy4BlGzZFdFsltd274Oq0L+
	 xazts+uMW9/jl5W6l/U4HovxHXedQ/g6+iYcm8d6mWTiJFEh1CzDLrfm2Xa04BXFu0Qfc
	 86ZyMk4UBKOS6n3gAv+Cjz7xH+AbC2i2DpqiCAHd7rmxXH2sAy6T814zcx9lB7iRmtB/E
	 f3013k2ZBEuOMAkYfBI9RiRvWWlDCw6ngJBIxi6xz66qh37efLBwT5TGHYha5wicEvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOpaH6uZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDA6606A31D;
	Wed,  9 Dec 2026 11:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOpaH6uZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7677F1F0092B;
	Wed,  9 Dec 2026 11:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817327;
	bh=A/upa4Q3w91gANyoLpAcd0dVTCA4zWwSh1nvmbuUlcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bOpaH6uZJPYk52pwmUO/ZKRq917cNb2HxucKsGi0rJZrBGbEH5mwYWCso6LDD18rL
	 2QBlYlDkhVsO8I3Wwthww2QjBnS24a08HscstxrUTpDZwXmo6MrlLSp8F3M/SbCZ4U
	 pPPlFB/h0ux5wMWF9kPVmGWywVanx2hBdRzLFuKTQiOxudDZr3ioZzDXLWixTfNtfy
	 tJjDN/1GpQP/VElsYZKUBOigxsd9+61+KSXocRg9ENLpGZ3yjGvf9mYC6YnN3zC1Eu
	 /jdcCKBKOAsW7VQTciJJD486gEYSqsiaLFMjzF04abzcyd4Qedihmawx7hFeryIMSy
	 39ycfKS20rt4Q==
Date: Wed, 9 Dec 2026 11:55:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Mann <leepaulmann@gmail.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	Niranjan H Y <niranjan.hy@ti.com>, Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>, Sen Wang <sen@ti.com>,
	Kevin Lu <kevin-lu@ti.com>, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: tas2783-sdw: keep the volume settings across
 resets
Message-ID: <d66262cc-15ac-4c1f-87e7-c9c895c1a704@sirena.org.uk>
References: <c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev>
 <20261209104014.24485-1-leepaulmann@gmail.com>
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
	protocol="application/pgp-signature"; boundary="5ef8No2EQffhGG0g"
Content-Disposition: inline
In-Reply-To: <20261209104014.24485-1-leepaulmann@gmail.com>
X-Cookie: glibido:


--5ef8No2EQffhGG0g
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 10:40:14AM +0000, Lee Mann wrote:
> On Sun, 25 Oct 2026 at 21:54, Pierre-Louis Bossart wrote:
> > let's move all the TI folks in the To: list to ask for feedback...
> >
> > My guess is that this inconsistency comes from the commit a3b0cd6 "ASoC:
> > tas2783A: use custom firmware", which suggests the use of the same
> > firmware as Windows - but guess what there's no regmap in Windows, is
> > there? By allowing firmware to set volume levels by bypassing regmap,
> > there's now an inconsistent state with what regmap and userspace think
> > is the valid volume.
> >
> > Possible fixes:
> > - make all registers touched by firmware volatile.
> > - use regmap_write instead of sdw_nwrite_no_pm for configuration
> > registers managed by regmap.
> > - add checks to make sure sdw_write_no_pm is only used for e.g. memories
> > supposed to contain DSP firmware.
>=20
> Gentle ping on this one. The volume loss is unchanged in broonie/sound

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

--5ef8No2EQffhGG0g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZQakACgkQJNaLcl1U
h9CGcAf+OOEGfxVlbooFAquI0qsmZSgr8t4gRcsx0ntF40UV2dJaQgszPqwktF4V
Vo74MwZoM+Pk8GkW8wBtGqJnvFg5WRPaYsuqrpU93OX9ZeOuDoYPUmU9gwYEWIzO
Y8FYNs7DpwhCJsJAfrS9UJW1iWN3CyzMPqwNRUnChU88wlG90stVlVoj2KkrkDGM
9CGSiKokVvWsRH0evFJPewWjzwRJRGjVTB6ImcEoXe6mPuFptB/aDLpvUNoQWm/v
8Q2IUnt+1q4sADXj57cA0VZT50mp2vowLMcf8kHVCLlFWQOcYPMVbOFDBs8NXMTM
UrtpHrqhQCKh0+jAl58FOA3jveLMoA==
=pF3g
-----END PGP SIGNATURE-----

--5ef8No2EQffhGG0g--
