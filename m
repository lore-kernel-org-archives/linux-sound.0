Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207298;
	b=xxGWXm7eV+Erb7s/lXtzmc28GLflFzgLVQ05PMRz8JmbnOo/im4k3/DMW87Pb7fXKnmQ
	 2lfsYkmAoj21XNx+hixOc9f3f/HUpRcHjTlk50pUjYoh7HT1pEm23junlahff9MjvaBw0
	 27cT6GghG0TEnDqba6rnwNGr8fCNHtZhrTKRozggIx3afAtsLGVxQoaThMPL0O9k1syAZ
	 f0elP5EIzSV4oZiTYIie30uOYBoQnhov+WklaBk1mIJKYF+0NBV3C+FTsg14o0j4q23nh
	 KdhOMc0HSH2zUwU+kZpkqHhVwF6zu81q0xky2fHIAkfyIEIt79sa8WyXkm77qvf+7UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=E/IUqI0lR/cBVAeOH8asIiwIsxPGSIKPjeH0SQZw0PY=;
	b=aHrP6wiCBjL1tFYy9eY4zJtBjJzb3XZULShJoQI044lxAF1MT0q6eBTdMPLqJHMw2FGY
	 Iq9wAW3j4wl62eVT7uqraMf3bklS7gMbZiWZzybMtswiv9wUqDmNmZUM6JMskmeyxxrRY
	 hdk5LUmrzZCSB9+5xLX91K1P5g2W/hQtw4sDeCiTvde24ySWCg43x20Pn5TD/NvGJ0Vzt
	 f4B/MoY1Ds4H4/j/CKZnSzlIy5bXCIJ4lG56KLkHnaN+JXNIYUpdgtrtGiq47aja4u1Wc
	 SdjM1qT5lJkq/5PgmCU5PFXVFAvU/GB8eekxI4nD0ctEovxHN46e2+3U9GTqI8Qa4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WWupRfn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74379606A32F;
	Wed,  2 Dec 2026 10:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWupRfn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE70F1F00A1A;
	Wed,  2 Dec 2026 10:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207297;
	bh=E/IUqI0lR/cBVAeOH8asIiwIsxPGSIKPjeH0SQZw0PY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWupRfn/BD9vEznrkqFgB+2E3NTARgZxyH3wDYPeRBNFNul94eHlNmO1DJaHhYbTG
	 ly1h7iUq3xQK1sY8H2Q48LyQKvWDnMlrtmpcL4e9YBBLzyiQne6DOnZ5AUW2B6BW66
	 p6T/YO2GEA44bUV88BLQtq6fCoMd0At/q0CfwOCDTKx/SAYC0kOR90uFXxJGzTuUnx
	 45PPguSavBadMU95god6RpO9N6idoCR7WYNpjekVkvWSXZfiW94cmDEKdJOOcMSIfO
	 6Jahf6tYRB8Mkk3yrMs8V7GqQ5gCxcuwPscaXaInRQF5qEyIsK6GOj4pyQfiN1dwuM
	 OIHI0jrmxNQlw==
Date: Wed, 2 Dec 2026 10:28:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
Message-ID: <e20ec8f8-e33a-44f2-beb2-e1198907da8a@sirena.org.uk>
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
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
	protocol="application/pgp-signature"; boundary="CcWO4XxFTppMTfDJ"
Content-Disposition: inline
In-Reply-To: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
X-Cookie: Everything you know is wrong!


--CcWO4XxFTppMTfDJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 08:31:54AM +0800, Qianhui Xu wrote:
> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--CcWO4XxFTppMTfDJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsP8rwACgkQJNaLcl1U
h9Ay1gf+JBGQg79eVzVrg7p16lzQwROhAFK511USSb3nysVtfYr1ne9zrjqXVJi4
0PySBHqCAnZgMYeXadkK47BQwCKbZb/ZxwJOXQbzA1HOIB03nDmiapvRk+ObTZ5h
N4egjDpOoZkHOyuZtvp8d0gmi0KBqt8mIBUtQKV1OB0qNmdftEijae/Wo05BjxtX
47y+S8Ac2FAp+bTRXV7ZmWsI7WSmUkCoQLHeeNbmTBzWFci2tFwpMS9uxQIKxTBk
68l7WL6g+kVhuaiCgVu4F9axH15bOBxgggAtfEkbZNgenOL94yDUGo+Vw8Nw4iTi
ASiJcF/JeDz56PPDhGxmW19hnxdhEg==
=QrmK
-----END PGP SIGNATURE-----

--CcWO4XxFTppMTfDJ--
