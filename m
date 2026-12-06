Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589828;
	b=Lj7k1vwIFmGKFHqaRoDSW0q7Xk+SB5w3RYU+hHavIGa55n+mA6rv2TMtWx4CObirgzma
	 xBOI6evaUO4KU6Hmci7wHzD8/Hcgdq/UL8qOBqczmip5G+tceQncVC+V/ufCjrV1ae7z4
	 ycD5S4esEwBzZYaWago5ZHpkEfjOBRD3pwBmPwmXfz3fegZeyfuDOZFfFmhdFi1FRhO7x
	 dE1kkmeGZvyC1jDGtGJL4cyZIXYc6oXBhL8XSGUcvyoH0hO8bKOJAkfSTvgfMXF/Nd6+j
	 jQWeVxxWvhcznNXyyDSQEiZrr/UlUBK8XDo6fM0AMGMSBsOwalmYUYie30w2MjC1MYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AFCBzIZJKN/kFMQXQ3gHnc6brRVk5igW0hO88FxzUJ0=;
	b=ddjVsKGLQ1Je4yLOEscaIw5FffpcACU3w4lMfAHbdpEcVQguUZaGhwgF49Chz1Hzus+I
	 mymdr75V2Hhf8YLYTcu1+YZopYOEcyoTz4HlNcXH+EpbzVC/PgDedOo9/HwSWapGBiHRP
	 08ZjWsxEbTJ862xwY3KM0ogeLKTKCn3eOe6VM2pDZrCjxN7hwanFb9qM07WVTrduIFV6q
	 5ZXWfgdoTVgewZaVu56H77lTWjDnDoDj2W0x9e9gnfQxOv+gbmlfMV1sWFP3gesYBeBgo
	 2In5zP8cRGW+m9jjK1CucPmwt9mtMysephDncGT+xwIaKLsbQwnOti/kR/i8AkSR4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YANXvCdq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2915606A31F;
	Sun,  6 Dec 2026 20:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YANXvCdq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9C01F0092B;
	Sun,  6 Dec 2026 20:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589828;
	bh=AFCBzIZJKN/kFMQXQ3gHnc6brRVk5igW0hO88FxzUJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YANXvCdqLMvcRwhZG9EW5ys+tbACpeAbTPZyLLSrtr2l21IBbL6X7l+OYmNn2yt6I
	 q+6p7nv/jHuTVbSYHLdai0UuxQUcGr1FpTGTQO9cN92d4UWCeuw22I2hoiiRt3duhE
	 tinYxF1F82RHCCfhjAVi9dBeAmp/Ia5EwbhgdSsiex6t7lK8UqJrWiTChWvFvqLaxa
	 D+0fMZD/dVpi0JzD+t2h7fc/RxrjIEEVEaTBQHHesdHhhbK8GY4/PpnoRBjBI5RjuT
	 YpTKf9S5uX8ViRjfT2xgcY3sf0O6N2zAR7jVgMEfYHQLlPmdvUXNe5zgKFW/2D01ae
	 FAqqOkaxeJKDw==
Message-ID: <sashiko-outbox-252847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-madera-slimbus-v1-6-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
 <20261206-madera-slimbus-v1-6-0ac48aaacaff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:43:47 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: sm8250: sm8250_madera_set_channel_map()
  propagates -ENOTSUPP
--

commit 17347830f0716a0d56c542a7baf961f8239bdfac
Author: Fabricio Akio <fabricioakio@gmail.com>

ASoC: qcom: sm8250: Set the SLIMbus channel map of a CS47L35

This commit configures the SLIMbus TX and RX channel maps for CS47L35
SLIMbus codec DAIs during sm8250_snd_init().

> diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
> index 4941166914f03..d01834766ab01 100644
> --- a/sound/soc/qcom/sm8250.c
> +++ b/sound/soc/qcom/sm8250.c

[ ... ]

> @@ -30,10 +31,54 @@ struct sm8250_snd_data {
>  	bool jack_setup;
>  };
> =20
> +/* The SLIMbus channels of the CS47L35's two SLIMbus DAIs */
> +static const unsigned int sm8250_madera_slim1_rx[] =3D { 144, 145 };
> +static const unsigned int sm8250_madera_slim1_tx[] =3D { 128, 129, 130, =
131 };
> +static const unsigned int sm8250_madera_slim2_rx[] =3D { 146, 147 };
> +static const unsigned int sm8250_madera_slim2_tx[] =3D { 132, 133 };
> +
> +static int sm8250_madera_set_channel_map(struct snd_soc_dai *codec_dai)
> +{
> +	if (!strcmp(codec_dai->name, "cs47l35-slim2"))
> +		return snd_soc_dai_set_channel_map(codec_dai,
> +					ARRAY_SIZE(sm8250_madera_slim2_tx),
> +					sm8250_madera_slim2_tx,
> +					ARRAY_SIZE(sm8250_madera_slim2_rx),
> +					sm8250_madera_slim2_rx);
> +
> +	return snd_soc_dai_set_channel_map(codec_dai,
> +					   ARRAY_SIZE(sm8250_madera_slim1_tx),
> +					   sm8250_madera_slim1_tx,
> +					   ARRAY_SIZE(sm8250_madera_slim1_rx),
> +					   sm8250_madera_slim1_rx);
> +}

[Severity: Medium]
Should sm8250_madera_set_channel_map() treat -ENOTSUPP as non-fatal?

When CONFIG_SLIMBUS is disabled, madera_slim_dai_ops maps to
madera_simple_dai_ops, which has no set_channel_map callback.  Because
cs47l35_probe() still registers the SLIMbus DAIs,
snd_soc_dai_set_channel_map() returns -ENOTSUPP.

Propagating -ENOTSUPP out of sm8250_snd_init() causes
snd_soc_card_init_pcm_runtime() to fail, aborting registration of the
entire sound card and breaking unrelated DAI links.  Ignoring -ENOTSUPP
here, as sm8250_snd_hw_params() does, would allow the card to register.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-madera-sli=
mbus-v1-0-0ac48aaacaff@gmail.com?part=3D6
