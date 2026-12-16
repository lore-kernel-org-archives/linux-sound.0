Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422588;
	b=NQQzj554nX//uA9YUv5R6VDS8POGbCQRCvM+RkMVw2npNA8KyN+6fFVoJD2mfGLe8x5Y
	 CZOO07x5tcR72V0aGFSuSG/wxfxLk5JzZK4T3Avqt1v+FqB4Ztsr4aKGtZUYZPzKBewOJ
	 OPjmagJqf+79dSEFgshSCxeDAAUnxUFY7mfhmo8Lr9uhkCQRNs4qhs2BTQRGha5x49NxV
	 lpkQP/B5h41nRHTVyczaCkP4fo9G0UPC/78S81D53KHVQnvJRmdrshvLlDVcWOwrZ9wo1
	 Q/r95p8mAwqaNGXaYy2yS3fESeEIR+lM4Uq51dWozMWzqy4sLZBfEI1yYzEy+NiJdrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422588;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Si32mwcirJg5pN4JsGTw8VBm8638/FIV3D+Z9QaJdDk=;
	b=N1D9d40ePlrrjAf1BjXG2Gsan2jY4DVavpDuYm+awSoWgTwYJgB8R5h8BhJ6wOk9igSs
	 gD5C3FurVowJVW5BuANAC+rJQJ1W284lxIzmc0Mgqqq+4Y9R6CWtPSvrwmGL7TSozTNnr
	 VErR36wdTd4GvqF7RdjR+N988Ra+9HPx5Kv0IQOmOSK21phk/punNPC5W7WkTzcTZWelZ
	 kpr7e5akdqgYhm5Cd8lafZN0y4NYSQWqRqzZngshMTUrjVElmBdtQ+aUeYLBscXy5xlRM
	 7J18e3wNbQ7lKxtwg4rrEHKnzg8BIIZ9XzQCwG6Shr6DSe0VbFZ2YkJwslf7XquNiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBHc5ben;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C08C606A31D;
	Wed, 16 Dec 2026 12:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBHc5ben
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1AC1F00936;
	Wed, 16 Dec 2026 12:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422588;
	bh=Si32mwcirJg5pN4JsGTw8VBm8638/FIV3D+Z9QaJdDk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBHc5benWfTSfeC4prgxkffcV/74CQo7OSrIf4vsk1/30MDvnycsEqRrtxEXb4nQW
	 qrR1GqZXRlWfwrUlWfmrKPtbpkKO/DOgiDq6ENziS0zZqDt7M1oidBXSb19LZaCuET
	 baQ/kdpYztTjZO/C56u1plcX9MRwvKEDTuhiIalAXzqnKJPklqx8PL9s9XMdu+sJUg
	 XB/YFSK89Y0M8AtWR9npmP0At6dGjS48yjdJ+3RkH9NuorFlTG2o3VdbOM3W3mAUDQ
	 VlLsq0Kf8nWA2Z5qVYWXkk86w39Y/OI63KtUREBSE02e77kj+VcgnzgYB9S1tXzUaW
	 aFmnN/tHx0stg==
Date: Wed, 16 Dec 2026 12:03:02 +0000
From: Mark Brown <broonie@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Message-ID: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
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
	protocol="application/pgp-signature"; boundary="DD9gsmErsfIPqidT"
Content-Disposition: inline
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
X-Cookie: Auction:


--DD9gsmErsfIPqidT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
> This series is the 2nd part of the initial RFC [1] proposed to add audio
> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
> has recently been merged, this one adds the audio input path itself.

This doesn't apply against current code, please check and resend.

--DD9gsmErsfIPqidT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiffUACgkQJNaLcl1U
h9CFZgf/ehooB4pIrDG0bSlINAqkfPSMX34K865EXs80QhLo75GwDPH0/iLCuOU9
07V9NSD6vtMotEvkiFSQm8L4618hB224K9y9CDyRxBs7TPgsOCaZJXgqjLm2znR3
zR9nX8wtxKRexxjmsUAP/MoEQW4YzVeELObBkW9sxqOPYxpDNKv4/ccu6XJwNoBP
uqNbyisnV7QdkqG0g4ttFoDRyuHjvjy8g+VMqHopc1xm6DjipVzCxY5F4GXyWpFP
4YJkx740I+KSp6BYuXd6AKj2bu43Si1IQppyipRaxxKEAHRq3lzi0mjcIrfht9SB
VM8E1vfUo5G4BwmQ2DXBk70Ck5TiLA==
=xN0g
-----END PGP SIGNATURE-----

--DD9gsmErsfIPqidT--
