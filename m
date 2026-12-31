Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736136;
	b=S+g0mm7BTk1i0h56DGrNI6adLzsoDcid8Gft69d0J5JNylPZ020usIF66Lyo//rSh3sx
	 0pZTTxoUKugtS4EiBEuM+Ob+uC7nV9QbKCdgUgO3Nl5rY8aVKS+yPHxPhKtFDl0hj2Xby
	 eMg3/tU+B3O6JAtFVqVFd+zAoXXeBuETGS57sg9DuZvf4JdkIbMXnPWNnmNQ6/JJbogRR
	 qIN4TWtm6uKBaYotXK36BZwP6cMNAcyw3hsJDvhDifzTVXGzESWjt1HIgIwrtum5lxqaG
	 2XNjl0I+MJd1hlZtlS5TOdxMiSRd8qunBh+9caT5rv2iuz1PDBGPiPxqaL1/T9494eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736136;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=EyoMYQsErkNE//8KYZjyii574t0rzb4m8M2M4qEsgsM=;
	b=W/26dvPFRp+RfFyBh0B6UZuO7Lwh8QH0Ju+0kohARlBu+zVTtWohKyNVObwuTHFXf3Ax
	 Jau/x/Enlzy+Sn98CXtUjTjxYDJIjKY0ZWzrCf85Ox+DuyBest+o0mFwthBSaFWglHZ19
	 jIqq8jTg/5lb2Xf30Hl46RgwEpBTwtn+u50tZOhVkYV4jqyECRodeEdvY/dLkv2VUia2i
	 MsoSNxp3hta9yl8Z+Dib/rYYRjqlA0xoSITxNBNg6F7Mo3AO5Qp3yjQuEMWG9MQBAQie5
	 txpQku7P9wvwZNlVUN1xECh53ymUS4BMQpQaSasJGJV85f+PMw42LiqErq9syvH/Fzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRNmkFWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD1E606A687
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 16:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRNmkFWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C711F000D2;
	Thu, 31 Dec 2026 16:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736136;
	bh=EyoMYQsErkNE//8KYZjyii574t0rzb4m8M2M4qEsgsM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eRNmkFWkAKEM+BiePR2F1xx1GqNGNopaaVKx/b4Ug4NWnicQ72C3ISpSHdCTWQNSU
	 POGNx+JLA7CYFcGCwldUlWKD5LRSSo0jn7SWczrDxDxa9sGzJLzFvhknHVa98/Uhd9
	 z7Usx8fqW+T61lH5kSNRRmF8RlgF0mhPAR2zwSHSFnQmKYaVNbTRbIVi95NySXlA7q
	 hyn0+/FFePIg7tJjHqtQeEgawXOhBI3O5wU+0+x2rVDpUVsh9e3TpE+IBFRTu7M4eY
	 KzZ5/8jYyZjOt35PM7a6a3yVOQP7XbK3yxW3MMppxny/uX+E2t2jfH9A2iQiyjHnA8
	 GY2Tm1AKTQgOg==
Received: by finisterre.sirena.org.uk (Postfix, from userid 1000)
	id 306A01AC59A2; Thu, 31 Dec 2026 16:55:32 +0000 (GMT)
Date: Thu, 31 Dec 2026 16:55:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org,
	Shenghao Ding <shenghao-ding@ti.com>, tiwai@suse.de,
	13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com,
	linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
Subject: Re: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501
 compatible
Message-ID: <azaJBNETrCoOYiaH@sirena.co.uk>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
 <179752967341.285774.4865463031528566653.b4-ty@b4>
 <20261231125331.GA107717-robh@kernel.org>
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
	protocol="application/pgp-signature"; boundary="R2qDbdWAU6NUmlbv"
Content-Disposition: inline
In-Reply-To: <20261231125331.GA107717-robh@kernel.org>
X-Cookie: Victory or defeat!


--R2qDbdWAU6NUmlbv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 06:53:31AM -0600, Rob Herring wrote:
> On Thu, Dec 17, 2026 at 05:47:53PM +0000, Mark Brown wrote:

> > [1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
> >       https://git.kernel.org/broonie/sound/c/b0f1bcbd3f3a

> This should be dropped/reverted. Sashiko is correct. It re-introduces=20
> warnings fixed by 87dd248876d1 ("ASoC: dt-bindings: Fix TAS2563 address=
=20
> constraints").

Can you send a patch for this please?

> > [2/2] ASoC: tas2781: Add support for TAS8501
> >       https://git.kernel.org/broonie/sound/c/db94b221c117

> Maybe the sashiko comments were correct here too?

Quite possibly, though it does have a tendency to flag things that can't
happen due to some higher level constraints - if it's valid hopefully
people with the hardware will take care of it.

--R2qDbdWAU6NUmlbv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazaJBAAKCRAv73Ows9A4
iTLyAQDNfqYa/marzTQuvaZAPMBqVeQLIEIrzpw26+Rt10DdkQEA/zpKbOhpddsN
sjQwUluXg/3aKXhT5ne4mkTcEv81eg4=
=JVjM
-----END PGP SIGNATURE-----

--R2qDbdWAU6NUmlbv--
