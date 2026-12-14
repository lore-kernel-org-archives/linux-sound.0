Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209367;
	b=bk3HUw7Fq4XEcuQNZKoQo5f73lssodKeWp4rZLE7YyyDRZuaN5yqnh176GWbUxI5rv+o
	 o7Ocvp26SHRmdjPUlw0n6zPObiXKUZe0wHnIdP/9t7a4HDrXGX0VrH57sntaASiqgCqYT
	 fE0nTQoGpvaFUzqp0k3RGe6IMlSGojDATA8Ryy1/mb4Ju/bvOgV8uHTpw+3aLtz750huI
	 2W5GK94idXOY7Bqj3VmOUDJH4+M+cgfhenUn9+JvsZsk5v2QScFVP2kpmfcauzohtHUq3
	 YXyKX9RnIC5nB8ylbkab4SnVihRdUFZvFKoi16oMfvYuredC8SivpZyDdBLUsh9O+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209367;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=DPbYzbNLeJ54NdFjqrB2dqtMccpghZ1IbzgMl9O8fFY=;
	b=Pkm5dbG24TJiQKa4StVD6O25uNPwgyxQFnMwCXSVhZcEHOw8fdvhQz/BoKpadgFEsZMQ
	 NeaZSce6qDuYRJmdRXstrojlGQ5fvTLMHnQ2H6Z06Ewc86FO39ZroaqpvTChXLmCCmjf7
	 EdBcvhSYajczDZA22FvoCVnZNP8iJ604HGircbplIRVuxHhPHY6R1VKz3BNPP2KSHLHxN
	 BkZKq2vID9wL6yro/ZJRvqzYUWG9z1uCEU151LEXNialIeHXPiN5UCfqy398jOEVWW9Ng
	 pBpw4FnIEDBf8hwS3clQ3RoTjjXO/juX/gtaJxNXVW6Xam4+0Zyy0WmRN8UF+/7nnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=letuVOko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB15606A31D;
	Mon, 14 Dec 2026 00:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=letuVOko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D061F01563;
	Mon, 14 Dec 2026 00:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209367;
	bh=DPbYzbNLeJ54NdFjqrB2dqtMccpghZ1IbzgMl9O8fFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=letuVOko5aDGMlTEg1hGINms+pP4DfiO/249zKcwISVHU3b+JWoSz+YxgBQM9Ka3z
	 rN/zySzybFn+FBOuRv6f4Xq2TMzxlJclJfVqOBSdOIzmMQ/WMwdu6zU+drzH4xWr/u
	 d/oh2f+loLROxx/fyhZzEyUCeg5q243Ch+1Iie9UQFJpdArVjPhWQ1yBa3Zs1xR79Z
	 NS9f4ctrdoB9aXB2pwkowleRI+voCbIoNb+NoqGPel9nrexxLkrIfAs912FR8sS6i+
	 YNqtBO+Uzrd7L0DHbqCbSW1WRPccw45tQ08iH4NVsy2PXMDlE7ao8uIgVFdt7ZdCmN
	 zE4OmvviJy1VA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 2E1E337FF910; Mon, 14 Dec 2026 00:49:23 +0000 (GMT)
Date: Mon, 14 Dec 2026 00:49:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Pavel Pisa <ppisa@pikron.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Shen Xiaopeng <doloers@hotmail.com>, Takashi Iwai <tiwai@suse.de>,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2] ASoC: codecs: wcd934x: correct
 wcd934x_slim_set_hw_params mapping
Message-ID: <e1518cc6-15da-409f-af08-13111972d3f9@sirena.org.uk>
References: <20261212163340.9419-1-ppisa@pikron.com>
 <3c4c2077-bcaa-4185-b7dd-9097de1ba2ad@sirena.org.uk>
 <202612131153.59022.ppisa@pikron.com>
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
	protocol="application/pgp-signature"; boundary="a0Ly5TW6sZE2CVHh"
Content-Disposition: inline
In-Reply-To: <202612131153.59022.ppisa@pikron.com>
X-Cookie: snafu = Situation Normal All F%$*ed up


--a0Ly5TW6sZE2CVHh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 11:53:58AM +0100, Pavel Pisa wrote:

> > This doesn't apply against current code, please check and resend.

> Please specify, which repository and branch is preferred base.
> My usual areas of work are quite different than the sound
> subsystem. I have guessed next repository

> git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git

The ASoC tree in MAINTAINERS; in general you should pick the most
specfic tree in there.

--a0Ly5TW6sZE2CVHh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax89DwAKCRAv73Ows9A4
iVXuAQCrLoSbCmFMvwKQM/8249S4umbTNgWknCrpuT5PoMZxoAEAgistcUeFU3cX
fJawCkbqUeGWYHRiHRa92kZOOwz75QU=
=RdUK
-----END PGP SIGNATURE-----

--a0Ly5TW6sZE2CVHh--
