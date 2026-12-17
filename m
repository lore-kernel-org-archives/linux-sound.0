Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511649;
	b=rtUiEBl/I5eXxkhtFcPQw4YoAMNIWCMuXaU6+yBzZ9LLEI6m7chBvdSVSVCyBbrY04LS
	 qTlE+h5bRk2nwS+5lrXCYOD1ECtNDi0OKsEibW14fVBuKFPms2vZUDmba035AoDXVbbTy
	 4ckh9ApZTYXFlTHyXej5Yycp8mAE6qtNnQzDWlr+rprCnZbb/3UIg8veva9Iz6DEia4IP
	 D+axakaX80zvj2rk/lyifL4Nkw5bR2rrZ/0guZ4p5QiOpTpFO50tRzVMrJhVEwbHg+y+1
	 V4CtC2LlbTeBS4KWFKyO0bv83HKIzoalPDBMbC+Y4ok8NEZ5SSZb3bpK+HYHqQLPBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=cofrl0W7SxOE8YCh2STXfNfB0CM7QQ6V4JLFydOomVk=;
	b=qal5au+dS3OFIiZKQz6Kskf7sOdjtI6KKEAv8WAr1nSCCtZGar8DAAmA3moZwrOs1XWS
	 A/MXaBjGZIooZx7DUV+oiT7vlDAmMg6Eagt2p4SIsSRhudR/gz+ZfrgHkbLD4GTgbcVy8
	 452i+xshdtUrJG7FVdCz1QmKFXadOg2zFn7lyTk74+mon9wLRef2Jk7hggpl9vyNElm2c
	 f2EcRbQ235xvSYdUIME7M4vlOXYzgGSvK5qzOHCIYHvNoGgd7o+OGrm3kH6InJr9UmXkK
	 w/bv+1DsWf8ORbWZtMw5MIpVrl8VskmbxmMGMs4M2lY0bVhTE92bsxu4eLr8BGyYxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS9xajP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB81606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS9xajP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D04B1F00936;
	Thu, 17 Dec 2026 12:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511648;
	bh=cofrl0W7SxOE8YCh2STXfNfB0CM7QQ6V4JLFydOomVk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=brS9xajPzurza/mFs+91WzOo5zFAzw604FoFOvF+9Th1IVIeKbQrBzhe0PqIv4Es1
	 kX+b03ohj6MHGafMxcN70SZASL8yHOM1QHC8ZznhOB2pivitMr48c9VTJR2kzXNiVT
	 LOCFVZCW+uIzolw8oaFbPAHsUoRl+swp5gPmr7Y2kehwliPDvsNZXX/Bm/AzRbql7A
	 P6VeH/gAwSwIFjEcG5KjkLeMliXvr1ucPSo2rBbEGiHdpQITgAfqB3PdDWJ3HeQ6j5
	 /JXPJZ0C9SvHRS5G/tTtHCttIQeMlEl4t+qiHWMAN81hnZxE6H7PylZ137/qhIhfYS
	 GhqEgcyij2o3A==
Date: Thu, 17 Dec 2026 12:47:23 +0000
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource
 handling
Message-ID: <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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
	protocol="application/pgp-signature"; boundary="OAIPaYHcsLit2KN2"
Content-Disposition: inline
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
X-Cookie: You are magnetic in your bearing.


--OAIPaYHcsLit2KN2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 07:10:45AM +0700, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> Hi all,
>=20
> Fix several runtime PM and clock handling issues in the
> MICFIL driver, simplify probe error handling.

This doesn't apply against current code, please check and resend.

--OAIPaYHcsLit2KN2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj2doACgkQJNaLcl1U
h9DxYgf9H7iWl420fr/UoRf7WER3Cchx9oVmmwJi3Jk6GrZgO7iUmxTlMnKKSF0E
Zw97Y5JegR8FThbVLImCDAdsraz6VwUkIrKze8F+b/cJoazLZIZnH4dm4xhrYFYL
PcIRpjwi9ClePwB2Wlvsd7I+STBsz6+ZxvyEq1CsSW+036OeFCW+iVioloVvmJBf
oJs8kc9Ma6QH1h5ZM6uOPzAwu9GkvECr4RYB8esQlRzYKrHONwWAxoNUQQ1ra7I+
RvxPdcdSGNCrgsNsKZOHRKsgDq93KCqblILA2JKiVHl+H3+8I746ulZSf+X+fde5
Czum+a98/y/Q5AIyCCMH75s85cOXRA==
=+2tt
-----END PGP SIGNATURE-----

--OAIPaYHcsLit2KN2--
