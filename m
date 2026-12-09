Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856553;
	b=BvB2Izj65lSBT7ropX/yCykHhNg7vRhCqsIe3pE1qH6Fwngcu2EkMTfUPeWNwP/N6NV1
	 EczTXztIeFelr5uBlWvbmtdg1LxPt2XE7mwV5fy/s5rgx+rVfFa5vRUB4oWhsiz8qf4kD
	 4Ds5VFaJQdCEoOn40giTjSCgeL6jbD/nej1GcEfkbDiflGBmguwfFZeXwSKCWq5ObGBhS
	 6cDSXunZtoubD58zYEZwr5VelE+87bgQQerPA5aFTNMmno8uPVdU4eDuRG5X3UB9tT9bb
	 9giMrPdniecgYZoe74yN6bmPCIjoJKEmD5S+DUImXLroDHpbcnJ2x69b0kunbdrwUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856553;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=65yuH+/C53fODWumekcUJmNSBVR75HgJSrDFuiLIItw=;
	b=E8B0gduTPd8HvFmlPA3hPRxidaPmzH9VAvSzHeT+A8QIQwPmgoOT6gql5nTTZY2dL98a
	 rQu94SImEExwLUPX5LjwIwFVNB5JCi/OV+udJimYXyO8tugWStnjh0V366yejQMLW9hbe
	 7zrjWi9UnCHoTyd/tF45X/caMPFUVEcsX8h3CwFkQ6Nines6aKr6afZWh0gNxxG9BaZn7
	 3fA4C8HS1jNSwRphZ51EuklQCqiDXBtUppDFjc/kRt2hLg0L7yGH6Rz0qsTSJS4avcE7x
	 zkF4yrSLTykbmrlzQqnT3PxkfCA4vAAk3CMXLjf0fCI0/AVAglvXAiB7/+ri5mMaD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEfI+Zf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CF3606A31D;
	Wed,  9 Dec 2026 22:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEfI+Zf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38BC1F00936;
	Wed,  9 Dec 2026 22:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856552;
	bh=65yuH+/C53fODWumekcUJmNSBVR75HgJSrDFuiLIItw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TEfI+Zf2n+Qf4oU5rjevoJQyfYB8BYUXQ2+a10oJgUxL/nigzaECypo+7F8TYtefo
	 ZM+RzYHxaWN6DgE6zqrxIsFi+rBa7iZNWCsHM1rOZwP30AEV46o5TyQbxB7RRLGLtq
	 BlV44n0w4y4r5JYezc59fKafaqZ5/xWfcsQPRYx+BPzcaJBuQ9OVYcGnLxJrEnnI15
	 q2BLA6uDaN40FPJiGjB9ZXoxQ16KskCmHbv7X1fI8uSAoBMqxCFSSgItsHjt76J63a
	 JHqrssxxm0QdARWRuM/bZk3MLk4521031pk89TzcOj689CsHguGY822kNuSnOHr7XS
	 UVAdPazJSpOvA==
Date: Wed, 9 Dec 2026 22:49:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Cc: David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] ASoC: cs35l45: Adds support for Auxiliary Noise Gate
Message-ID: <1d278cc6-1147-4a44-9472-9c56775e9379@sirena.org.uk>
References: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
 <d3eaf174-a1e8-4c17-aeb5-9df7ec1e7c09@sirena.org.uk>
 <a0de5d7e-ecd1-4223-bbfd-8a94b503d5f0@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="1KJrHME0r0Puz2k+"
Content-Disposition: inline
In-Reply-To: <a0de5d7e-ecd1-4223-bbfd-8a94b503d5f0@opensource.cirrus.com>
X-Cookie: glibido:


--1KJrHME0r0Puz2k+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 04:46:26PM -0600, Ricardo Rivera-Matos wrote:
> On 12/9/26 4:29 PM, Mark Brown wrote:

> > I see you have changed your signing key for patch submissions, is this
> > deliberate?  The DKIM for Cirrus looks good.

> Good eye, this is likely because this came from a new Linux container I spun
> up. I'm doing some end of year process improvements and am moving some stuff
> around :)

> In the future I'll migrate the GPG key.

OK, no problem.  b4 was warning about it.

--1KJrHME0r0Puz2k+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZ2uIACgkQJNaLcl1U
h9CvHgf/WE8LGmbkVt7NaYxrTf40QCZrruHb/eQdFSjHoaTRUAY3Zc0foCYrukxu
UAwfHU0GVDC8P+k1PqPLwF2jxj4z2QOYMRR54Wh7XhUuISHM8P6FqiXlH2JqQHSf
H8lNTCxYD6duCZwNh6iKocx0EFfgMtK8Ym/SZLx8uEO5Mh2jMIHZfyrGXKA1ornT
8lvIUgJ1A8/eUP0RiUkW/zN7plp8Vq0Qp1aWqyfBm9+RqaAWRL8iTNEbdFcSV03q
NWRUOBP7mi7O3IMRqrD44/1dPNHFwFq9DX02x6BgGs6LuupHqTGYi+aPnWj4jDrr
/0ZPb4wZ+edXT0A/zGHx2ayTmpJIXA==
=v8J/
-----END PGP SIGNATURE-----

--1KJrHME0r0Puz2k+--
