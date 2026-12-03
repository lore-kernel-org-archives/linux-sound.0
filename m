Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294895;
	b=gGGKl8qX/a1I7CdhrAq89S+2xU7+1sx+WyQA0Nn88mxstklG7vC2N3T22v803ZEuQOC6
	 tN9OLP5hJp+eh7GXqP43EH0pH2ZnR/IG/mnS+OEemtCa01ybW8LKOXsmodjjmyoMVsOab
	 stMNLiZBwTYWD5/+vapvXQnK1y03MmdDxyYPNnFpBacPphtUKT6Xnv+7zHoFjWlezcNpM
	 x/sVQPZs8whdNmMxda/XsPUJyaYIxsKkUsYtbezkVSYWIWTX3exZ7uD//I56R4sSdV+gs
	 g/rktgBKw/tTCC9NXz6Hk/7yDDxoIQzNsteGEFVD6uFQVOyctYLof0dfwhN5mPWjjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294895;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=QgH3Z5a39d1bYPAKXni1FwDpUkSreFHnNSQoDVJmYvM=;
	b=gOvC8wJ/dZ6QN0eSTOeLxQcp7TeYJ/++GCo4kbYxYDh8F4Bj27XEWryGWIIw+xTGYoej
	 1bkXLDpi107JVBfSdzVhm1JDt2EuwgTL0sOOfjwlgoVUrVPWRJ0Dka7WaaLweOWi78RPR
	 R03TChPQSJqMn2akDPDhGk6PR0sDxGpIKifEAWWeNA6jYMm5NDwCimWjj4x6Kedtp90Ko
	 U/CuygFONmpO6unjCXFVNTm4QgBV8XYwX2TxytSRuTV5z3F/0/AFk2NAkgRsXicea25zs
	 QsG/WUdqISm7GBguCqt0F4OFzh23f8QE8hA+/Gi7PbHsV4Fi/falxDe4m3HWd/9NYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOjwLyZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D00606A322;
	Thu,  3 Dec 2026 10:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOjwLyZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9DF1F00893;
	Thu,  3 Dec 2026 10:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294895;
	bh=QgH3Z5a39d1bYPAKXni1FwDpUkSreFHnNSQoDVJmYvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mOjwLyZAPMd+pBoENVPx98xV6GADK0Zo3WnxR9iz3ixlwBDBM4EBgQb1KwkEMWejZ
	 Z0Coc03Qh6SGQbkyrV0EX0uz1n8g9x8UGZ+g7jq79vh7BHDtPOnRq4KZcsdzb8aiff
	 yssKTfdqinHZdLpph4C4Y/iFm/+yVNOPvwUmWsjzzEkNtnawgKh1lGGHsp2V+3SofU
	 bmQpfTL7UDXnApJlAjtnApS979e/c74U8jpN5QnDJTXfLQVYIAIBng//oS3AED4Oy9
	 bt0gbM98XHfSLgfD1lDVgcPiY4XVAE+cYtEdHqnj58eB1oy1DDjq/qFf+w2MfN/xzj
	 gUeZG1io+9F1A==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 6F3FD35949DD; Thu, 03 Dec 2026 10:48:01 +0000 (GMT)
Date: Thu, 3 Dec 2026 10:48:01 +0000
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v2 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC
 is wired
Message-ID: <405ef1f4-9103-4820-a910-bfc446913cc3@sirena.org.uk>
References: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="3HW8NUPc5UDeDAUk"
Content-Disposition: inline
In-Reply-To: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
X-Cookie: A watched clock never boils.


--3HW8NUPc5UDeDAUk
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 02:15:17PM -0600, =E9=99=B3=E3=83=81=E3=82=A7=E3=83=
=B3 wrote:
> The ACP6x function is present on every Yellow Carp platform, including
> boards where nothing is wired behind it: no DMIC array, no I2S codec and
> no SoundWire peripheral.  Firmware does not say so.  The ACPI node
> carries no consumer description, and the _WOV method on some boards is a
> template that unconditionally returns 1, so the driver cannot tell
> "present" from "used".

This doesn't apply against current code, please check and resend.

--3HW8NUPc5UDeDAUk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaxFI3QAKCRAv73Ows9A4
if+4AQCA+J0Whb78/I1W/10I+JFXQZTjpnZFST/8GtpR440LxAD/f2t9cBgKQBAU
/EWwVRf9XLF4P2tpMZaWMkuX+WceXQU=
=7kyk
-----END PGP SIGNATURE-----

--3HW8NUPc5UDeDAUk--
