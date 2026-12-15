Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298248;
	b=GZWQhvjiYTnJQGWVfW4+35KWTtp1rNRO9CK4E1LJXCmFfnrTDb6DfEykRbrFyNurLAOA
	 wh49esZIWd4DB406jhwfakjJotr+yXOfABvsV65dZqpVtlD+3nTsRlRSo82ALi8ltrSoF
	 DBtjBQj8HWdy1h05UVXoj4kcT4yv5hReGQm0g0+NOvJa8Dk5vSvRUmEk1HG/iaFe9Xxpm
	 6h/gJo7JvrrldXDXeQKs9NJKq0eccHQZWGM82REtpoDsprxcqM31/wQV7EBbpviwhalnX
	 OZsrsMDqsp3fvgzGRiQ4yfrmx1i/r6QmmiMiK+SOQ8BLJOtwpEQwedlHhqHzTuAJcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z2ukyRPy+IJPPxWxHG+JqAZN0V/IQUAfuuVyvgiXGfw=;
	b=4TSF06sDC8rM1EEBxpWutdlfqOepU7g9zzF34REmqPxn6rgs1hZb3ZEnq0wOhdkt22MT
	 VAFZJ7u4DEnrVSAdInGLzVjdUXFkso/kMPNysYuwfprQsL5GxzMQ3c3mjYdbFPDHTP2im
	 JHJMcyq5BBYRRin4XaVTyDf6EU0cWwdSB2T4+ue9QJtKf4bTiP07g5xFnfK7rboPw08wF
	 jE181u4nGEASkLxU5/7601RxFCaEf7hIVCY38oEK1h/fDPw7r0TuMNjA6f82AvesIn55h
	 BDt2lKaWP609I4YlA6M2OeMkgYD7EMISGEuaJAN3m9WC9l7RFxZSjoHXEVv0GNA3HpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ8UEwPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E93606A31D;
	Tue, 15 Dec 2026 01:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ8UEwPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C16B1F00936;
	Tue, 15 Dec 2026 01:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298248;
	bh=z2ukyRPy+IJPPxWxHG+JqAZN0V/IQUAfuuVyvgiXGfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LJ8UEwPjQlXJpz2r9akVB0az+VOV1B9OZRZuRbMhW4fT3a6aM7ca6MaXBumOmZmBo
	 ABoPs7JOhKevgD6u7oa+F3roUpA5WDhcY929iCDm4m7P+RZHg1+OwSWaeG+3Pl5P3l
	 vU3CSzzC7m8oOYpyV2vSPqG/j1ESoRBfB6o0BLhPVY2zT8OylnqEQzg+SW8mLf6kSY
	 xY6mPaYJf/CnMaUh4dyJvfrQ9r9Cj1GHcQe7PGgqc4u2tipXCK2a/0bZrnuqW386fN
	 UpfdJ/BH2ymPqOJS6qrKGnc2vpiAU5yiyzXIzpYKEd0BUsbe0W1AMZ8qj/cYnaLluM
	 bXrYFY5riR61A==
Message-ID: <sashiko-outbox-269782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: nau8310: Add support for NAU83G10VGT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neo Chang" <YLCHANG2@nuvoton.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215012157.3453280-3-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
 <20261215012157.3453280-3-YLCHANG2@nuvoton.com>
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
Date: Tue, 15 Dec 2026 01:30:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: nau8310: ADC OSR 128 on NAU83G10VGT breaks 64/96 kHz
  hw_params
--

commit 0fc21b8869add2b24e13ca621ad56dcab06a2338
Author: Neo Chang <YLCHANG2@nuvoton.com>

ASoC: nau8310: Add support for NAU83G10VGT

This commit adds support for the NAU83G10VGT revision (0xe2) by
introducing per-revision configuration structs selected via silicon ID
during probe and setting ACPI driver_data.

> diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
> index acea39717fd68..e65e888184f26 100644
> --- a/sound/soc/codecs/nau8310.c
> +++ b/sound/soc/codecs/nau8310.c

[ ... ]

> @@ -1980,11 +1975,41 @@ static int nau8310_read_device_properties(struct =
nau8310 *nau8310)
>  	return 0;
>  }
> =20
> +/*
> + * vbat_ctrl configuration by silicon revision:
> + * G10 / G10VGT: Peak Current 4A, Low Voltage 2.8V
> + * G20: Peak Current 1A, Low Voltage 3.6V
> + */
> +static const struct nau8310_chip_cfg nau8310_cfg =3D {
> +	.boost =3D true,
> +	.adc_osr =3D NAU8310_ADC_SYNC_DOWN_64,
> +	.seg_thld =3D 0x00bf,
> +	.temp_comp_ctrl =3D 0x7d00,
> +	.vbat_ctrl =3D (0x11 << NAU8310_VBAT_PCL_SFT) | (0xf << NAU8310_VBAT_TH=
D_SFT),
> +};
> +
> +static const struct nau8310_chip_cfg nau8310vgt_cfg =3D {
> +	.boost =3D true,
> +	.adc_osr =3D NAU8310_ADC_SYNC_DOWN_128,
> +	.seg_thld =3D 0x017f,
> +	.temp_comp_ctrl =3D 0x7545,
> +	.vbat_ctrl =3D (0x11 << NAU8310_VBAT_PCL_SFT) | (0xf << NAU8310_VBAT_TH=
D_SFT),
> +};

[Severity: Medium]
Does setting adc_osr to NAU8310_ADC_SYNC_DOWN_128 break 64 kHz and
96 kHz streams on NAU83G10VGT?

nau8310_dai advertises rates up to 96 kHz for both playback and capture.
During nau8310_hw_params() -> nau8310_clock_config(), nau8310_osr_apply()
unconditionally checks the ADC OSR in nau8310_clock_check(), even for
playback-only streams.

With OSR 128, 64 kHz (8.192 MHz) and 96 kHz (12.288 MHz) exceed
CLK_DA_AD_MAX (6.144 MHz), causing nau8310_hw_params() to fail with
-EINVAL after nau8310_clock_process() has already updated the clock
registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012157.3453=
280-1-YLCHANG2@nuvoton.com?part=3D2
