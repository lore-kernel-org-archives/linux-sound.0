Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818821;
	b=pPBl6ZwSp27029CM/lix3pu13YR+3F7fvpySTDVMSHU+tBct50425prXDZekUxe8jALn
	 N8U6+ulL9p8eyZss9DLOzQ6NqTaKo43EI4HVbV5ZlaScprIFNuNUlkQg43nElP2KweaKH
	 bsbECqOjXxUg42YcMjl6U/nErS8F+igablPn7OXJBiQoH/aax3qzBsshdrYvRFufp2KSP
	 H7DJEAZJb8C4H8QIiGWsgDAhn5z/OxiG2+4oRY+HJVKIVoDqFzfglQk+SlN9E7MBr7hzD
	 5DK4kAw82BwudxCAMAlD2Hxg6wm1RHP7qDqU+WI6nW0bAIw5sH9yclJvgTD+zIuUXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=KqIIGcmMPwGAmAh57xUhht897dS+aBjMmlrcIypCjBw=;
	b=Sqz7zeezjn+RMKks4+FpfqjZs5drOV5BPNvdRAu8Em7J+/vheYEvXGYPPbkPXzByKjSy
	 Vdhdz9Mwd/1SPFeX5m0SA0Or/dpFUFkWvr2JBVHJsuXgwApNLwJeLxAwSCJuf1slY2kFs
	 kDmMDT3I/mad2ycIJSAKgj0wahv/mXH2FEFKeQdDdAJ/vFvdqYhai2gN9f739lKR9k+Z1
	 4tuK5jDrjZQDUCXQE9jbj38K1tV7iP3+k3+i9HTQZ92lMWP2uHBhqBd6GnqiXysI1qTiY
	 oSGQOEQ+f+Aig9//N6bYjpaNmkEPnR9rEEn2gzUd4t3xZUG/qDS+C/93CkxZwNke+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9SilYRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1F7606A32D;
	Wed,  9 Dec 2026 12:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9SilYRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD361F0092B;
	Wed,  9 Dec 2026 12:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818821;
	bh=KqIIGcmMPwGAmAh57xUhht897dS+aBjMmlrcIypCjBw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U9SilYRVHDcDcWjfCqPFtce9P+40cvmt11WDZJ75tX+TppzcLPuaEOwvE52iR65Hn
	 ULHtaVJDk2TssuVV9JfcGPBS0kijWeqrIiWfLfOrmzdYm6O7L0fHxSgthBbmMo6LSg
	 txlKOki8Hx8hgapR+S5AF4/QgvQIB+J+LLJ6prQzJgZ3MVDERRivW1X0Zu0UFuC61h
	 B/4B+3EKCo6L0gFOUPJj+2g9d2Joldnaa700b/DvvkkDBw6pFaaSTMjXeO4mApAL/H
	 BzTKFr9oTxw+A1RczEEC+1PY/J+9xQzbaJmV9qJguOVoAy3moRmECveL8owAlFBLlU
	 UgoUTQx/bk6Tw==
Date: Wed, 9 Dec 2026 12:20:17 +0000
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: rafael@riseup.net, lgirdwood@gmail.com, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Message-ID: <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <axlCcWKwd2vSnWhe@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="LyusRVl9LBdQDKMG"
Content-Disposition: inline
In-Reply-To: <axlCcWKwd2vSnWhe@opensource.cirrus.com>
X-Cookie: glibido:


--LyusRVl9LBdQDKMG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:58:41AM +0000, Charles Keepax wrote:

> Probably a bit of a question if one wants the converters to power
> up in that case as well, since I guess it might well make sense
> to start a capture from the line bypass case.

> In which case the Converters Power widget probably needs linked
> to Output Mixer too. But let me know what you think.

I don't super care but the capture and bypass case does sound like a
plausible thing you might want to do (record and monitor).

--LyusRVl9LBdQDKMG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZR4AACgkQJNaLcl1U
h9Ap5gf/Uk7XrZxjkvjXSzgZN/NlKfee2bB2LnexkUFWUrLC0oyMjwEXCGZiWNDb
Vnm80BTpPKMUlauWaWEUV2n1jZtToaPdTjSorQHTFf4yHC/Q/ubctwJOXBSGVnHh
VrxFnRYON9U7ep6pASNmSgbK1btCGMrP2R08TaMvbo1BA9JOWlssx3dmvUEJqu7M
yTuWJxJYTa7MNuU8Lpl7ur4UHfHWIfKwkTkIN188anCJCIDXhyvpH3k4wu8y9Kjz
AihQ7yfWefwPf6TEsJSq+vWtg3yU51xAxjUzLGWtmxfvnW3oByi2hukjipNT15TG
ki6ixE6pUalOPH7lbnA3W8FTn/rJhg==
=gvQF
-----END PGP SIGNATURE-----

--LyusRVl9LBdQDKMG--
