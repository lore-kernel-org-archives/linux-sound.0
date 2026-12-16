Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438444;
	b=lrD6/4dvTkOa7RXL3T5aaZaFiltl7VZvPByn5q7Ea9Tl/MORQnzolRKObLwhjjQysVSS
	 qKhhKzk5sTLbASDq8MSB/5h7FA7qZ5HbLRkHBK4RZE+qroeS7FFpUuxDAIHg6HlLJRiGE
	 ZoSN5jNZMz0IZKk+JmKxmZC67NPRahGInOa0ciZ0dTiC+y5I1AY/r4M0SviXqXxDMwwrj
	 7S5UEJniVAt9yFYCLllhKZXDvCTbcIpv9XC4hNRsIDeebdoup/FBvZkPwRJf+i1hTUn9+
	 H75OXqb6oqSpxi172f6O7hUa0ywR3E9pRsSLaW9fXbm466oWVSJezRBLzMijv76TNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7A2jel/BD1OWHDdbQGCMv+FiX9PZRD7k5Cb0XS2waaU=;
	b=hRdjHnY9iltXS0zwFLfHEl8DbmHvKTMwRI5LdXOmS4F89ZjZpxHDD+wbPNtwM8CAS1Nl
	 fir+H4k7w9cLkMdH2QGo6d8ZHJAaUWJ8lYTSiGlHrEItl3hY2Y4cC4EVbEtV2ryDPuUSz
	 Ff2nK5LMO18Wc4znutwkScvR4Xi8VhpsjWfairxrN/5ZQRs5+GgCvCHqfcJ5x47kT2boY
	 uTslRzz3dYBQLTrq7Lbm8TuJAGPAJ/SaibLHX+f6rYHCGa5TSGAXWaS1WPeVdkFQMi6L5
	 52QV811dnpnuHGIZPYPaK/SLdHS03CzxaDydp6bQucTS5HtpaT0Ja3d7r7AEHOsi14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCtrDEpd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A2C606A329;
	Wed, 16 Dec 2026 16:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCtrDEpd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739601F01562;
	Wed, 16 Dec 2026 16:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438444;
	bh=7A2jel/BD1OWHDdbQGCMv+FiX9PZRD7k5Cb0XS2waaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GCtrDEpdB4tae1DKRcoQ8ErzK+ZPwteXJivouvsmEVGzhp/jqc23/9Kp3frFMNXrM
	 +DhRCsp6ju8OM7kopUTIN/pgUdX797A8qjkmJdlHi8MwIF1/hsVFM+0doaRqUA0g1V
	 sRYXlhwqqoXoiD4JKm288rb/3s4QmUWCGGxO0ZckVlZ/1RHV8J/J13d6+5WZbOq2eA
	 cFPk9X0YOeC3pz86zRvo5FcJDFm7IH9KyNpv3cEORCV//vQwjOnxTjZF2VSztxaoWc
	 WbDO02h684EQrkuqXdQJkja4IEbe4HvRQxYEq4HB+c4Ao25SgR011aVvJqGIXfxr9/
	 aJGTCrg2D659g==
Message-ID: <sashiko-outbox-273470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/4] ASoC: codecs: gain-ranges: Support signed I/O
 values
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <e97798743dca7aebb567fa4716efc812037b5a4f.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
 <e97798743dca7aebb567fa4716efc812037b5a4f.1797436020.git.chleroy@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:27:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: gain-ranges: 32-bit overflow in
  snd_soc_gain_ranges_parse()
--

commit 7e7747dd07359229c6b913530f0c405733876e95
Author: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

ASoC: codecs: gain-ranges: Support signed I/O values

This commit converts the gain-ranges helpers from unsigned to signed I/O
values, adds explicit min and max bounds to snd_soc_gain_ranges_parse(), and
updates simple-amplifier to pass its existing GPIO bounds.

> diff --git a/sound/soc/codecs/gain-ranges.h b/sound/soc/codecs/gain-range=
s.h
> index c16909d59f55b..739fb1b80950a 100644
> --- a/sound/soc/codecs/gain-ranges.h
> +++ b/sound/soc/codecs/gain-ranges.h

[ ... ]

> @@ -111,24 +110,24 @@ static inline int snd_soc_gain_ranges_parse(struct =
device *dev,
>  	for (i =3D 0; i < ranges->nb_ranges; i++) {
>  		range =3D &ranges->tab_ranges[i];
> =20
> -		ret =3D of_property_read_u32_index(np, ranges_property, i * 4, &u);
> +		ret =3D of_property_read_s32_index(np, ranges_property, i * 4, &s);
>  		if (ret)
>  			return ret;
> -		if (u > max_io_val)
> +		if (s < min_io_val || s > max_io_val)
>  			return -EINVAL;
> -		range->min.io_val =3D u;
> +		range->min.io_val =3D s;
> =20
>  		ret =3D of_property_read_s32_index(np, ranges_property, i * 4 + 1, &s);
>  		if (ret)
>  			return ret;
>  		range->min.gain_db =3D s;
> =20
> -		ret =3D of_property_read_u32_index(np, ranges_property, i * 4 + 2, &u);
> +		ret =3D of_property_read_s32_index(np, ranges_property, i * 4 + 2, &s);
>  		if (ret)
>  			return ret;
> -		if (u > max_io_val)
> +		if (s < min_io_val || s > max_io_val)
>  			return -EINVAL;
> -		range->max.io_val =3D u;
> +		range->max.io_val =3D s;
> =20
>  		ret =3D of_property_read_s32_index(np, ranges_property, i * 4 + 3, &s);
>  		if (ret)

[Severity: Medium]
Can the range length and point accumulation later in
snd_soc_gain_ranges_parse() still overflow 32-bit arithmetic?

sound/soc/codecs/gain-ranges.h:snd_soc_gain_ranges_parse() {
	...
		range->nb_points =3D abs_diff(range->min.io_val, range->max.io_val) + 1;
		*kctrl_max +=3D range->nb_points;
	}
	*kctrl_max -=3D 1;
	...
}

Because io_val is now signed int, abs_diff() subtracts in 32-bit int and
overflows for spans >=3D INT_MAX.  On [INT_MIN, INT_MAX], range->nb_points
wraps to 0, *kctrl_max underflows to UINT_MAX, and every call to
snd_soc_gain_ranges_to_value() hits WARN(1).

Accumulating *kctrl_max in 32-bit unsigned int also wraps silently if
multiple ranges total 2^32 or more points (such as [INT_MIN, 0] and [0,
INT_MAX]), leaving *kctrl_val above *kctrl_max and corrupting the TLV
sub-range bounds in snd_soc_gain_ranges_alloc_tlv().

The commit message mentions using 64-bit intermediates for range lengths and
point accumulation and rejecting unrepresentable point counts, which looks
missing here.  Computing each span and the running total in u64 and
returning -EINVAL if either exceeds UINT_MAX would avoid both overflows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797436020.gi=
t.chleroy@kernel.org?part=3D2
