Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059612;
	b=RBZVCri2ZUDbLlpsMrX2C62ZX3bnEpSnZ6/aY7JHe5i/Bun/RVjTKkysRUrawhI57/of
	 CKWKvlSTdCcjDF5cWtrouUJZdfHsL0kR2elHR7TJEZcsgukhFqw97uhSaW3phWk+cpSjD
	 v+7tCSJrCyglvb8HIGsLz/ASVCM94tt1Zd+2v6v8wyg9c7zb/Q9VTXKXe4xRs3Dm7WvP0
	 J2HtedHIsVrqMO7GpVZcMALnBFYkGBon4Z/PZTqKe6jCalDJEIKlZ50qL2DclY/OI/nkQ
	 mo7JntPCDxmIldWq+7YZqpPbJ7xnVlzx2Ajgc1+7Sa0O/iMMeC5y7knzVNr+C1CtmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=vrU03qDmNdM+jhKSeVWVXEJBfl+QpyYkCsNZSoPu2OU=;
	b=2uu6yke0HJipYOoKsnqjOH9f7A0mmVmGmDUEm+nBQmMUy8jrgzaUgFb1kEIRanyCCBFe
	 TBNxF96OA+BDrquViNk5dT34OMzVxwwmP5M3LiFyovxE/dcHUuWnVODKxCQoxDGJCfAid
	 +p+yOSQBWj7GkXQH5BfmMFIylsAUhOG821kWHlMk4l6mQSB5O9H4OzYUkA/hRgQg2P3gN
	 J3GR6MNUkEPpNK4vAYaXNik/pbmTkc3tXbPgE0/lNFtUGEzYzoOKBTsxr96MdKcGN+1CR
	 5lMEin+ny4g9Qiw2CqFSVLDWsTe4CN+TWtSEtxr7jMKZcy3Ve9PqU7GjKm+XmCJHbGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNw0mW0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A84606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 17:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNw0mW0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A541F00897;
	Mon, 30 Nov 2026 17:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059611;
	bh=vrU03qDmNdM+jhKSeVWVXEJBfl+QpyYkCsNZSoPu2OU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lNw0mW0d+s/QXoahk1NXXmsOOImh7rMZvoooK0gpJZl2VShcFxFkxwgS4oATwSgIi
	 K8yuyMi0iwfG+/NtcMk5I0bS8xMpZ2TYw+9CsEOZZlnGz3BWtO77lMvOde9ceBRfOf
	 Bhp/Q4spWMPvTFdLDuNhtjUcOUQRte4nh33UO3WO5guauXhf7CoSdnirC2rgbMerG8
	 cGKpIaT16Zo0R/RILg86jRyDZWmlaPeFkJPoww+2CuR0K907WguojavSLtv9bssA+a
	 QhT0XTuHuNW4ZS2UYD5FHX2tIa2HCBs2jSmjY25W0ifCsOENaIiQJe4iQnRolhgW6S
	 Nm8Jqt8i2y1lw==
Date: Mon, 30 Nov 2026 17:26:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Rafael Diniz <rafael@riseup.net>, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Message-ID: <a0cfee28-a634-4f02-8c4b-ee66fdc04471@sirena.org.uk>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <179605768224.253439.5326941105161680687.b4-review@b4>
 <aw2u+KhmKu9nAALH@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="K6sC7oyyhzTCuaMv"
Content-Disposition: inline
In-Reply-To: <aw2u+KhmKu9nAALH@opensource.cirrus.com>
X-Cookie: The Moral Majority is neither.


--K6sC7oyyhzTCuaMv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 05:14:32PM +0000, Charles Keepax wrote:
> On Mon, Nov 30, 2026 at 04:54:42PM +0000, Mark Brown wrote:

> > This means we'll always power both the ADC and DAC, even if only one is
> > in use.  I'm not sure any of the users of this device are likely to be
> > super power sensitive, but it's possible.

> Can we do better than that though? From user-space they are
> separate capture and playback files, so whatever one is opened
> second will find the hardware in an already powered state.
> Assuming the problem is as described the only other alternative
> would be to glitch the already open stream whilst the other
> powers up, which seems worse than increased power draw.

It does rather depend if people routinely do simultaneous playback and
capture in the first place, and for capture you'll might find the glitch
happens before the CPU starts paying attention to the incoming data.

--K6sC7oyyhzTCuaMv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNsdYACgkQJNaLcl1U
h9DALQf9E4clAOLrNjkRvT7Ld7+K7vrJh2sQXUm7WMAZT2IuPA2a4J7OBM3uGnis
S2bNr4crtNwsTDwkzjzaJaU0X3qtC3f8ji61IDPZa3rB0OhuNVlyaecmp5oEWlkA
JmWrr4V+pMhLjbawo9+xAU6h9cHRuE8BMYun94hgPRdo7KtpxeWKkJ2GK4WN8VPv
ubVxaBWZRXmVXyDmWxzXpFADezZim8C1dF+1e97a562I9/Xd1dsr/CrDIqpWBiro
EALHaFky5lti+/RHFB4eAHrLXYtpeg42kx3sc8J0UudsYammEQgDcoCOBodLMNwf
sZX7EpvPoRR+/G2oaMVQhB9EvRMwYg==
=Dz+V
-----END PGP SIGNATURE-----

--K6sC7oyyhzTCuaMv--
