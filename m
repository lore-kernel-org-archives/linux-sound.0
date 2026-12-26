Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317597;
	b=oAmNLy3UZdgrI7/GgBlmR3reT22eZHjQr3Y53TLGGNRuIEC4oK+GvuSP9+SSgrU8C0VU
	 R8VcBrglq3+g7GnvIyAXaJ4XMcM4+Y1ex0UDAbM+x9UojSBEjXQQtYmLBeKaliaqfhkts
	 LsWDA/o2cerBoMy8+fDjTKwxBTHqxOMZRuKC4Mc6OhGauwsxpq6Qz9lr/2jEbKKM5I6aW
	 ssGFrxWud4cZI6o7uWOf8u67Il7ouof2bfZYm2wPH8ZlsZTrhO0/AT86l6j+Dgzd+1vzd
	 IuvUaCn/5r2y0/WcNNux1+vRb7gPE1Y8lC1eirLpI0cCTN+ENDPKFa4okYxYhZ82Z0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317597;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=Bh3kNxdGpPGKef+o+QKLbDg/lL+Rn/pRaRSy7Cq99jI=;
	b=E2Xeo3BBITJ0vofQ31Q7kEt40fW1pY8btMvyhqBBINPU+Bd6+XmShg5ZHqHeItb/c1hv
	 rDHKXiXSQ3arcC58fPw+sSjjit+msAm5n09BhlNL6F3Zj28cyiF92i0vyfk6X1nI1IbPC
	 NCYOL+FghVTg24igoKXbc/dgv1glUUzMZ4yFxt81Xcgmhy5yv+n8C4IA5DH7qVLPhhTyd
	 V7JMJDv6bFIk3RL0+qOLsg84Ic+XvvFRsUq7i/ZYduE0JH3HT6zjTK4Wp6swg77lrqu+G
	 NaKynO/7W7gK/UrUOJYfxRfHPQxfNRCGQs3kgzuQCiPfmtelrMUSQJDIv9gbvOwTK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YjZ02EJy;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDD8606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YjZ02EJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798317595; x=1798576795;
	bh=Bh3kNxdGpPGKef+o+QKLbDg/lL+Rn/pRaRSy7Cq99jI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YjZ02EJyYjW/6uuHhaWUBcCPo+zrVyrssHA3IPA4pbc7z3SP9IaXtgxtDYwvqYe4j
	 3XeIPwTX0LT2fkvPF8dLOYhnT0XcpISTWgEFNe8bzAm715MRi3VTSdNkHZ/erIcMsz
	 KVFyRr03FN+1jFEIiTnFjjtgAfPSZv9oeQasv3mx/wRwNGvBQRg7sN4jv9aHcNvDj8
	 6LeUlPSiCqefF+4zF7NeL2wF7NZ1iKnhfKuQGyz1Dpi0mWqC/RhYJObIQ373M9L/07
	 Ycs10IC+ID5AO9j1phohzx683eCuMZm/zcRAoI0fDAzhME7/7AbU8vDaZVrQExoC4x
	 07hraXZwtBycg==
Date: Sat, 26 Dec 2026 20:39:50 +0000
To: broonie@kernel.org
From: jasonfastner@protonmail.com
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Message-ID: <179831758794.7097.2428001216627084174@homeserver>
In-Reply-To: <3c56e23d-ada8-4430-be3c-895130b2aba3@sirena.org.uk>
References: <179826298169.7097.14256682018475045622@homeserver> <179826548557.7097.987343940024642911@homeserver> <3c56e23d-ada8-4430-be3c-895130b2aba3@sirena.org.uk>
Feedback-ID: 38137374:user:proton
X-Pm-Message-ID: 68faa25da95eff4a3957312b5f157366edebc36a
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------3cc2ae65989bbe307aff192984ed127e7075ec2cdb22b34346f2d822fb89a0bc"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------3cc2ae65989bbe307aff192984ed127e7075ec2cdb22b34346f2d822fb89a0bc
Content-Type: multipart/mixed;
 boundary=f71183fd5c60fd57e0f7337a8c23e57de36a7cac1d18590c27d52067f389
From: jasonfastner@protonmail.com
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] ASoC: dwc-i2s: restore stream config on prepare and trigger
Date: Sat, 26 Dec 2026 21:39:47 +0100
Message-ID: <179831758794.7097.2428001216627084174@homeserver>
In-Reply-To: <3c56e23d-ada8-4430-be3c-895130b2aba3@sirena.org.uk>
References: <179826548557.7097.987343940024642911@homeserver>
 <3c56e23d-ada8-4430-be3c-895130b2aba3@sirena.org.uk>
MIME-Version: 1.0

--f71183fd5c60fd57e0f7337a8c23e57de36a7cac1d18590c27d52067f389
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry about that, and thanks for pointing it out. I have resent v2 as a new=
 thread.

Jason-Marshall

--f71183fd5c60fd57e0f7337a8c23e57de36a7cac1d18590c27d52067f389
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"; name="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"
Content-Type: application/pgp-keys; filename="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"; name="publickey -
 jasonfastner@protonmail.com - 0x41E6995E.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0dHBzOi8vZ29w
ZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuMTAuMAoKeGpNRVl3b2JpUllKS3dZQkJBSGFS
dzhCQVFkQXk3OW1FdmtUQUtnYTFYMDc5aXRqVis1M0FTSGF6dElmYlZnVApLcE91bExYTk9XcGhj
Mjl1Wm1GemRHNWxja0J3Y205MGIyNXRZV2xzTG1OdmJTQThhbUZ6YjI1bVlYTjBibVZ5ClFIQnli
M1J2Ym0xaGFXd3VZMjl0UHNLUEJCQVdDZ0FnQlFKakNodUpCZ3NKQndnREFnUVZDQW9DQkJZQ0FR
QUMKR1FFQ0d3TUNIZ0VBSVFrUTJlc2pjZzFoTDFzV0lRUkI1cGxlS3ByblhNb3NDei9aNnlOeURX
RXZXOVpUQVFEMwpjdW5MYmRtalZFV0d3VS9CZVhFL1JRYkZ2Y0ZqcUR4aTFHRUpmYkJvUXdEK09N
dW1lT1Vmc3JJSGNDM0dmclIrCmROSGJobTFLQUpEaFNKSXFxdllMSVFUT09BUmpDaHVKRWdvckJn
RUVBWmRWQVFVQkFRZEFJeEFkMFVSMzRzbFcKdWpxNzIvSFlVcTdrWWNWSzVsWFltaVhvUEtuTkFU
VURBUWdId25nRUdCWUlBQWtGQW1NS0c0a0NHd3dBSVFrUQoyZXNqY2cxaEwxc1dJUVJCNXBsZUtw
cm5YTW9zQ3ovWjZ5TnlEV0V2VzQ3SEFQMGZWNnVCQU0xWU4rNkYvM1BlCjlDallBcVBCUlp0M1V0
MDlJelp6TmxDZDhnRC9ZSmVLcEQrRDJkdzFqL3d1UXdIaWpjbSt4Nk51Mm1JR3pYNjIKcG9kUjRB
ST0KPXJTY0oKLS0tLS1FTkQgUEdQIFBVQkxJQyBLRVkgQkxPQ0stLS0tLQ==
--f71183fd5c60fd57e0f7337a8c23e57de36a7cac1d18590c27d52067f389--

--------3cc2ae65989bbe307aff192984ed127e7075ec2cdb22b34346f2d822fb89a0bc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmswJhYJENnrI3INYS9bNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdx5y/PLL12v760d1Pzl1cjFiEEQeaZXiqa51zK
LAs/2esjcg1hL1sAAKL0AP48wyPXJ9zzVds1mj4jLNvrs2VdrYJWLhd5RGZX
jYDmhQEA462R/JNPAmzLZ/2p9G/sKCwcyjSfqMPWafCBNX4NqAc=
=7kUy
-----END PGP SIGNATURE-----


--------3cc2ae65989bbe307aff192984ed127e7075ec2cdb22b34346f2d822fb89a0bc--

