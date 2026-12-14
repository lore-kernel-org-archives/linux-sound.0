Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273216;
	b=uU1wyv75eKcxPcx/kNvyQM6jzELNsp4r7xrpluzkSuD0PDdu06dvR5IETS1FFRvywCBD
	 ijdSPU1NfDIm4j5Gu+LcgpuLSE0Lb1H7Wv0UYlrx9aKxM+dhN1zlmxS6ChmVWClqWIlmp
	 FctpFrxXAxetDhjwJZGE9MzIQkuglPIYiIv0+eOGr+ZXLcHN+HOTbzqBgT86UKS8OLSsp
	 09ADU+ShW6hRhj7yWyztv6FiHWkCz6KvaPtuJKuD1XSPCTvTE7i7Y9Ve5r7s1RZHzpVtI
	 jh3csUJQGCjayXmY7Kw+R8HXATHqeBd2HZZokI740r36sLl/rRYoVPtlXR55gSWTmsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SLKWLpOFGp7FwU8YOo5N76pYLDZwxk+KwKmFRdzfMxI=;
	b=ZHe0VRt7qeAO8+/Mv1dx1UlrVSM2k7mg9SJWOxqfXTYrD/Wotx0VEMyWedcvisE0PheP
	 jiXW5NiHToIHyr08tCUzLcMJ1j98yk1XMFnC9IG3YREq9cY3sVuQH4swoJdAm7btGn6+J
	 C/SC+wRi25ha8WyJVnkTSE1FAWhN1sJk/OKRTcdMWkLOF9OCIfj08wusKeDOik+hOw9lh
	 8Qdld9ETxpZWwv9Jy1mHc8ouL5n/tZE09tfhWhWE3NIVlfP+hE4Pu9ojgn2y7DxYogsre
	 574lwmJgQo+npUVcCK4lc17nULh9drGy+zICZiBJOLSayQcolUAjlTsrfl5qCpDN2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb8La5Y6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD85606A321
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb8La5Y6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1256D1F01565;
	Mon, 14 Dec 2026 18:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273216;
	bh=SLKWLpOFGp7FwU8YOo5N76pYLDZwxk+KwKmFRdzfMxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pb8La5Y6s65G1xv6P/qd/xFmwrw+XimiGfKenWhekGxOYZj/XNWdkHryVsYiyUHnV
	 uzD2uZIbmqcKw4hNF/bng8nqyxRNr2WjTG2DqAqsiCuNCgXueuReB+0aGD7+YNYdfk
	 GZXlHVIagx3qxCuX2yTjFD6byn9CSDnKs96GdGF+GeJpiW60XGyfu4et5HQW407Wto
	 F40nCHcGiXjLjCToWPb9K8sqNxwEzvA/v9fvCfenj0XE6xtFn9uCzPVuGtTJuXwoUl
	 h/fo9KzYh0kbOOkZISy5DqNQ5Dp+5aI6LiidRWhXBALyI15IgsuaS9WSe84d6xyh0e
	 rtgH3j/QSR0YQ==
Message-ID: <sashiko-outbox-269252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/13] ALSA: jockey3: Add optimized codec variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214182100.412414-7-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
 <20261214182100.412414-7-fvdpol@gmail.com>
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
Date: Mon, 14 Dec 2026 18:33:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: jockey3: REFERENCE_CODEC hides optimized codecs in
  allyes/allmodconfig
- [Low] ALSA: jockey3: unnecessary runtime LUT init and redundant 32-bit
  BSS tables
--

commit 1f04e2dcfaab05230fc53c13d7ad68245105cd51
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add optimized codec variants

This commit adds 64-bit and 32-bit lookup-table and bit-packing
implementations of the Ploytec audio codec and makes them the default,
while keeping the portable reference codec behind
CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC.

> diff --git a/sound/usb/jockey3/Kconfig b/sound/usb/jockey3/Kconfig
> index 09939ec9691e8..b61a11738e9bf 100644
> --- a/sound/usb/jockey3/Kconfig
> +++ b/sound/usb/jockey3/Kconfig
> @@ -15,6 +15,23 @@ config SND_USB_JOCKEY3
>  	  To compile this driver as a module, choose M here: the module
>  	  will be called snd-reloop-jockey3.
> =20
> +config SND_USB_JOCKEY3_REFERENCE_CODEC
> +	bool "Use portable reference codec implementation"
> +	depends on SND_USB_JOCKEY3
> +	depends on EXPERT

[Severity: Low]
Does exposing SND_USB_JOCKEY3_REFERENCE_CODEC under EXPERT prevent
allyesconfig and allmodconfig from building or testing the default
optimized codecs?

Because EXPERT is enabled by allyesconfig and allmodconfig, both targets
automatically set CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC=3Dy.  Since
ploytec_codec.c compiles the three variants mutually exclusively, neither
the 64-bit nor the 32-bit optimized codec gets compile-tested or run
under KUnit in those builds.

Also, the comment above ploytec_encode_s24_3le() says the reference
implementation serves as the oracle the optimized variants are validated
against, but they are mutually exclusive at compile time and never
compared against each other.

Dropping this Kconfig option (or gating it so allyesconfig and
allmodconfig keep the default optimized codecs enabled) would preserve
automated build and KUnit coverage of the production paths.

[ ... ]

> diff --git a/sound/usb/jockey3/ploytec_codec.c b/sound/usb/jockey3/ployte=
c_codec.c
> index 6cbbc26ac5cac..09e645a6c6d2b 100644
> --- a/sound/usb/jockey3/ploytec_codec.c
> +++ b/sound/usb/jockey3/ploytec_codec.c

[ ... ]

> +enum ploytec_codec_variant ploytec_initialize_codec(void)
> +{
> +	static bool initialized;
> +
> +	if (!initialized) {
> +		ploytec_codec_init_tables();
> +		initialized =3D true;
> +	}
> +	return ploytec_codec_selected;
> +}

[Severity: Low]
Does the codec need runtime table initialization in
ploytec_initialize_codec() for a constant bit-spread mapping?

Building the lookup tables at runtime adds 2 KiB of writable BSS, an
unlocked initialization guard with a caller-ordering contract,
ploytec_codec_suite_init() in the KUnit suite, and custom
module_init()/module_exit() boilerplate in place of module_usb_driver().

On 32-bit builds, init_ploytec_bit_spread_lut32() is also 16x redundant:
high_spread depends only on b >> 4 and low_spread only on b & 0xf, so
both 1 KiB arrays repeat the same 16 constant u32 values 16 times.

Using compile-time static const tables (a single 16-entry u32 table on
32-bit) or tableless SWAR multiplication mirroring the decoder would
remove the writable BSS tables, ploytec_initialize_codec(), and the
custom module_init/exit plumbing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182100.4124=
14-1-fvdpol@gmail.com?part=3D6
