Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625057;
	b=D+2OgEwWdiG2w78gboaLiZzI2QykGRMsdhiIo9tcN6wsrpVO1gKwZxdZ+tOgsItE/E36
	 RdQvXcfOF8VnKTAOPxjB2ZNtmIlXNnoneYGALgarCkElYZknUVgDF9PqMLfr4IfJWkxG1
	 wr7IKY/+CqfuQIINSBEdLWdgs32ZFzzA/zg6nComgvf6UrI7QwtkJK4S9z59sgS0oHpNr
	 uFPosN0wcrssoVNkORTXrtAZbiuRB+cbxHNogCOWlTvjP5KwlGHLvC0wnzRz0G4MH33wr
	 sH3jQ1GOFabMMhvgHcqlqehgDH9HZF04IKn04JH9idI2W1NvppE5g5/S3a2WlOMRDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eY5WbMNxVGk88RxWdBwMlRlxaEHVcfR+upBLV90WpYE=;
	b=rkvhggNvIgZrxEqv66Mb2TxVUDKWMcy0vM+eiO4UFaUoZUsr9rxBNtcNMl6TyDfk/r97
	 0KPJ+wDgzSIqdybNZLtwE6Gkg8z/HFEhJyZE2Vg8J+hZXVrbUM4wW4WUbYEaP0D89Nb9o
	 e+70/h3fek7ktYc2/4iyjTsM5//uN9rDVy16DThEH7z1lII+1Iid2lEoXKiL3/D6RU8bH
	 GaAtCX9QXgt4tze3X/l1vXebv5liIgaH7p9Z1+SrqjW6KId5PcV6OlRjfoEF/8P7S5Cv8
	 3iHh8b0kAyeAh0JHbDU8mBQNjBeWGsapSpg8gxZpMNorDP85VAVKXgAYon3FhMHLeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHhsGWbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4233606A31F;
	Wed, 30 Dec 2026 10:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHhsGWbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691DE1F000D9;
	Wed, 30 Dec 2026 10:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625056;
	bh=eY5WbMNxVGk88RxWdBwMlRlxaEHVcfR+upBLV90WpYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OHhsGWbGLDHELWIf/jJyqc2WB4eb5v7lhf6X6oKragqz3yVM61a1JMeOmljqeHI7w
	 l1hPHjPaMp78TIGcMgt3tuAq5fCj12VDKMMvbOUx/172AJcOEl2XHNyuj6yWYZkuO6
	 JgnsQH1WHxFKDdfYZHEL8HSdmtAcvk+BwsJBs3Wi30NHolpqTtfQGOz9gFJwvlMb8p
	 9cBQQqxEeE+bwPSYsFiKEO62IHor58ghNAHWmdp8VLL0IEefACTN9pb7vnJyuO7wQA
	 0YANDI6GE97PMU1SQkEpzDNvIEvUG+WBNjqbZ+X2zNIHuJP/0JuvdIri6BcUMKQjyR
	 5VXPIw48TrrUw==
Message-ID: <sashiko-outbox-292666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230095312.164558-3-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-3-phucduc.bui@gmail.com>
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
Date: Wed, 30 Dec 2026 10:04:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: es8328_set_sysclk() checks provider before
  es8328_set_dai_fmt() sets it
- [Low] ASoC: es8328: Fixes trailer cites 45749c918129 instead of
  ae884ae78a23
--

commit b64591726440f886a95e46fc88d57d9753a41545
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
>
> es8328_set_sysclk() currently rejects frequencies outside the predefined
> MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
> LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
> needed.
>
> Allow arbitrary frequencies in consumer mode by clearing sysclk_constrain=
ts
> and mclk_ratios, while continuing to return -EINVAL in provider mode.
>
> Fixes: 45749c918129 ("ASoC: es8328: Support more sample rates")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
Should the Fixes tag cite ae884ae78a23 ("ASoC: es8328: Let device auto dete=
ct
ratios in slave mode") instead of 45749c918129 ("ASoC: es8328: Support more
sample rates")?

At 45749c918129 the driver only supported provider mode, so rejecting
non-table frequencies was correct.  Consumer-mode ratio auto-detection was
added in ae884ae78a23 without relaxing es8328_set_sysclk().

> diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
> index 554e0bd94d91a..91d69750d9109 100644
> --- a/sound/soc/codecs/es8328.c
> +++ b/sound/soc/codecs/es8328.c
> @@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *cod=
ec_dai,
>  		es8328->mclk_ratios =3D ratios_12288;
>  		break;
>  	default:
> -		return -EINVAL;
> +		if (es8328->provider)
> +			return -EINVAL;
> +		es8328->sysclk_constraints =3D NULL;
> +		es8328->mclk_ratios =3D NULL;
> +		break;
>  	}
> =20
>  	es8328->mclkdiv2 =3D mclkdiv2;

[Severity: Medium]
Can es8328_set_sysclk() check es8328->provider before es8328_set_dai_fmt()
has set it?

es8328->provider starts as false in es8328_probe().  During card init,
snd_soc_card_init_pcm_runtime() runs snd_soc_link_init() before
snd_soc_runtime_set_dai_fmt(), so simple_init_dai() calls
es8328_set_sysclk() while es8328->provider is still false.

An unsupported provider-mode sysclk then succeeds instead of returning
-EINVAL, clears sysclk_constraints, and only fails later in
es8328_hw_params() with "No MCLK configured".  Switching from provider to
consumer mode also fails if set_sysclk() runs before set_dai_fmt().

Storing the requested frequency and validating or updating the constraints =
in
both es8328_set_sysclk() and es8328_set_dai_fmt() would avoid depending on
callback order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095312.1645=
58-1-phucduc.bui@gmail.com?part=3D2
