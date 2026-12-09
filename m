Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855361;
	b=iixI0caoAc9E7I5spY4Pe/bp/a8xULQANbX6haLY7NRC7ARMoI+FBw5EQb4jqGL6OTQy
	 4eja5j1uoift7vIpSZsCeDjmQXd9izcT4owcOJsRACBBfNOs1/wR121OTW2vnTZoUIKGE
	 NUmM1GjD2dF5hL3p3peEw9ektc/416Sj+jf73Y6BgXLpPE/iP0c7HH2N8dfzNsmUhiiwQ
	 6JVhHn6pMgGinEtM2b+TFqvo/89e0QVGsHtoDJVPhhpw3G5FPWkmNpg5JIeitkgYLkIMq
	 Km0lunmp2VahEcmmhUNWi2cDyN8M3xtGCcSkOWRHLiAJ421TlfU+X6X0be8feJ3ZVpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5uMUwRCt+GP9dJVLWxP9Zipg2K8DYuAWHcJCjVQxIrY=;
	b=AfK1pB8HBESy4t+IU0cmJmBvIpi7qhzrXWBAIUTt8t4smzL8G8tFLCAP/qNTxwmU9VPG
	 MudbFygG8XI1J/AF8zhiNhsinm2WHZx0uegQKa8O8Aal6KcuhORBAeL8SRKzDpHkkO8RJ
	 pHR7cWRKX1KVJVVCBCrprml70uzbeURkQEeT6ZDJImeBABUJmG8KoOPh6nVwqFswPMRgL
	 K/xpM0/CY3LG/7dMsGCAyBGxa03foqFSKkuIC/zGTB/Vy3AsR6Pflg7+krXVrcD12SVT4
	 A/keLCBBHXwHpslW5XAL+TR+D5GsOsEqG71tX+OIF6+KOk9CZrwAauA1rGFWvARXBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlX4iWYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF65A606A325;
	Wed,  9 Dec 2026 22:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlX4iWYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36761F00A06;
	Wed,  9 Dec 2026 22:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855361;
	bh=5uMUwRCt+GP9dJVLWxP9Zipg2K8DYuAWHcJCjVQxIrY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JlX4iWYueSZa6uREG3vmD95kv67dhCTakL8ygCJ+ivr3d0huEhkmSpYXxt53yL3Ku
	 cENWc1MUgLZBeMAakk9jdc6hYSqPi6kzEGyrEt0isXfHWqJCPnFLyQ/21/+8/I/6SW
	 WYZSzOnd2tPs1WmTCnXqSNXKeimwZymY5Fv4XVGWAlXwpfaIn/lslx4Ja9RW+Hgl8C
	 8MC1X+ZlXB1bs2EGcxSxK69Qpk7t28HP3rPqr8tyj0gHZ68xOpZ3/KHAXD5B0zisia
	 iVmpXRCOC5DQOWAWsXRm7pUMXQBzkDiT9qm3v6OJprNNo6JMTINWOEqFdBfGal7vRK
	 IbCgrXqw6EB5w==
Date: Wed, 9 Dec 2026 22:29:16 +0000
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
Message-ID: <d3eaf174-a1e8-4c17-aeb5-9df7ec1e7c09@sirena.org.uk>
References: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="V89WEoKIdmvq/3ko"
Content-Disposition: inline
In-Reply-To: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
X-Cookie: glibido:


--V89WEoKIdmvq/3ko
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 03:50:58PM -0600, Ricardo Rivera-Matos wrote:
> The CS35L45 has a two-channel noise gate circuit that can issue an
> interrupt to the DSP to enter a low power mode when engaged. The
> auxiliary noise gate monitors the signals routed to its two input
> channels. If both of the reference signals fall below their
> respective configured threshold for a configured hold time, the
> noise gate engages.

I see you have changed your signing key for patch submissions, is this
deliberate?  The DKIM for Cirrus looks good.

--V89WEoKIdmvq/3ko
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZ1jsACgkQJNaLcl1U
h9CDRQf8ClcOBJXSXD7lELvZG8ILII3swjmxANsGTZpgBuKv6v1J9+pZ76F8Wlz0
GkNXjYBuVOkJdkVfESxLFWar1mxamyII/4S5BsWr2xC1Nn/40EJlDPzkbREjZUvA
fEvCRJjTNMB/Rele0Y4ZZ+YPpP5YxFFhULoFYIIe716ht3YNf5J1oDFJFlJ+7HUK
njPfFhb0kVcrPwXX1dJ044kOZsXURyRX4rbDL2erj20qWKWe9zdhWpyvN+jnXZN3
org1mraCJ/JyGspBPxQASY+ZyeMEaoBj+c1gWDA/Qq8JS01O6v0XCbfpBou1MouN
gn1CrCDHuczBNFtT0/TU7wYAXXrrjg==
=bDNb
-----END PGP SIGNATURE-----

--V89WEoKIdmvq/3ko--
