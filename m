Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612858;
	b=Ozd8uEFtmth891LFDWxd9plmUNSPzBfXKaFB+NNoNTuSxpMMsBBS/sWxHNIrF3zPVM6s
	 /hokxyV6I934W/6IQ+gs/keyzI/Len1DUOmAFxFfhZ61FQEZNVOh05BH49NFVRVdMpa5i
	 1fulKPRbJV5+WyIR7lc5lYQ83G96PsPRjfFwAlaCoLsWrLzP6LLB9elOfGtLWxj+/7bxa
	 0diFai0YJryI9H4wS98DK42WQ0Yy033Bjcuf0SzBBPN/9lG2yZ6GFE/7C1Bg7FxZ39CHc
	 PJb4OlIPTjKp56J+WXa8sNfuNbKFRD4Jp8g+mrPlV7IwzUmUuBE943lv/SmJw2vK3HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
	b=ufEuTC36Clzquxbxc1pHDB9kHcO0ZwyymOB6uh17+DrWTVU+FABltM3cDfFl+ijVG1pT
	 wehHKAsnV+22+WsgHZhD7eacVkjrCqTv2CYJlGC3I5gQEKRDxl5HeJKMuG8IlR3Tb0SXA
	 eAGI8KkBLkC8F6y2yLLLBJ5WacbmSGo4nRuwNXdPlsmK0+eJHqGRXYzCcqb/4cHCsXm45
	 tgdYRq7dpNn29LlOm8/SzNmoUqBUihgo7GRZcODjtzVoAG2qo8GtG5KunwmMUdsWTqitL
	 itIpbpa4TkurVRpYzNftixYdrbqS1xEnNuLiw2gIzJ/vFY/vtB8UMfM55JA6IwB2lCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F9606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 16:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT2EeSu2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so2761796eec.1
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 08:54:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612856; cv=none;
        d=google.com; s=arc-20260327;
        b=J+kBJa6l07SOE/CzTjf9OWj8kqZ/zlKcHe7I28ZhL1hub7G3hGhfi7aDHFIqQ4tkPK
         QVAw8cVdLRHx2rimEBuSICzR9pGsVhoO0d9HHkhjPJ0qLIuxYV3+wqNEIFJgoTu6NcsL
         7p+HhnZOWPLs5WkevOe41UMEX1s6uLJeIB6b2noYiz4bdwrlzL+pyt13buxA7jpFn6PE
         DV0rVz+dkGK5U53gnYQIOH7u9ktUK4eJ16VwWAKPJk1Aa9hpaqlgCPQFk+zWsV6+c39E
         R8JJa4Gu3qzMK67S6rKxgQqNR06/F4sImxY10TncwaNdoYZvXmyFBKqO5yLdF8AL0ylU
         4oew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        fh=W+aV5g6ihE9OwmP469sb6547X+aEIS80468MSScqdy8=;
        b=qJRNfBdq8j0x95NLCRetx0esqLclHL2Efvn0vjU2Z2pKn83iQcpapa/++o5ejOL9YV
         QDF/uK8C89ksUPoq+cjG2SggcI6AC+6OYllMouevr+IRxmthGia57HtYcPva0SKstqov
         sfNAaNuqR/kc8lfTN+bAd0oQaYmWANcJJlDyEINqMKlPaASreZ5i1V19PWy0HaoXbkcy
         Yr9C716PFUKpLJUJwB4n9w4FrVlpzcbrWcK7hdfaGtI/F69/Ds/01IVUkY2ign/5/cDG
         mrZeTb1mH9sVsGfA5uQ0mjHD/94GheICQM1M6xxBe7uxDJzBIrBh4CxUDPva7ya8lv7C
         K8ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612856; x=1798217656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=eT2EeSu20f9tlCKo6OJHmM8jJ3hlwC23qI7CTnTVZRjbVy5JNSn5iV2l90Xmn0fMB+
         JycphYS3ee1fKofnnItXH2HFZJo/q2ldSK/XcjmgIqAabmR1sxiIFx9jyiIgiE1mxvxi
         zurnpA3dX3dSbLJoRxb05VxS8M9IkXwpRvFJKansm1qWp7B70w2axYnjbANTQqomk6KB
         u5r1JGmCCk2W1qOCwag/ibgjRpmCMCmK1s1wXRxmfGaBNARZDN/FXg5c6jm/spvXQuhQ
         A4X8hXU2bCoBVrAGI3c4dgScjJLTyiy6g+KiauHTE3ZKDPXTgn9ytuLXOdhYSVXsEecT
         hxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612856; x=1798217656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW89WwN+DhryXjQJaf9QSji54tuGewKbs5LKySZl/NU=;
        b=lcuNgPKF+RgwGmWV3nO/x5bWN45JTxJrzyAevfdcUroy9UqLMZFktyTO2aTusFfBFv
         HQtsPC7gUz3yHA2WsDDC1pM2jyPzAeQ1sPl3XHL4Iqnry72Q98n6HWIUMiOutZR25OKe
         wNFcbnUb4sz7lbWHYz2e/t1D1N+v+zx3k1hoIGIY0lpvtzbCPlsSsE9FDWtl/I17g/wG
         DJw9HTFBBzYuUloMKkcTNdfpkDcLSdJ4TarpqppljItJtSEUITnCa2UlDzv+TmZ9fmHY
         1GI76p+e93qWtM7c40G+O8b16LNIY/HH0Mw547WW2Nzw4rqa17eWtxW9WpN5dKn/X8E9
         o0MQ==
X-Forwarded-Encrypted: i=1; AL+hErEz1V3UObSwj+fb+NA5dt8ESL3XL09KndHJ7Er8+QkwauH+GWPaRw0Qte6/kt67ji0C1K4BEpZfxGzidw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHajTUhnwnlas9R0kpeuIPzEN/ZLtyyoT50XB667GdNSy1Oy0CL
	E+REXPRalwvFDlWjIr2J5RxgWfsNRMKx0ULpH8DoJLMRbcBmB5fq2c4+C5RDveRPcbCABh18mha
	8gCgMd1+y2T8E0+vgevqMGfhWTISemK8=
X-Gm-Gg: AZFdTZdD9oqRkXBtPqq1cx/pqRJatQgI7DXVuSMOrcWIOQwvIglU3OHcuNbZu+sMa3g
	qNgs46L0kpLLkxVGrxdzcKDFcyGeytH01iJkjhhDMqw/NfKz8/kREjsyp03XBUQeydnPg4dBAK+
	xjPuAOz+rCC1vjJkGrRmDXIwA/FKt3C8R91c7t3M9EjMj7ptbydwJLP0BINpOKBA5riKkTjmPwy
	q7ZSixz1kphumA16aa9aGgxjWPkIbAYVaW2Kmec7QdxJ//CYPRmLFUk3uch0bc3wc1B5oWhi4f3
	axcCLnoCzyQV811PkWkQz2wgAAIQ7skOFyqc/UUiySQgexhfqBCNEUGsf3qG/E0AhtVOydbnIaP
	kPspiH6U87cSr28ik1IYga8o1oRP8p0r5CRr/mxUPUJP8BTblYCZfT+BWZPOe19F9L7t5QfvZYw
	bx7oCHkLcpqi3N3C1YT8JBFwzcR+II9h67FuBB4HYyu5572hn/yIn8zVOL1WDJxT5aAKq1cS2/
X-Received: by 2002:a05:7301:1984:b0:38a:7bc2:f802 with SMTP id
 5a478bee46e88-38a7bc2f886mr5954819eec.21.1797612856374; Fri, 18 Dec 2026
 08:54:16 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-3-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:54:03 +0200
X-Gm-Features: Aa3M54pUo-3DU1vL1a1gZW-N0RGFLSL7gJ5_bh-4mHT5OMhAXL9ftSIUG2ElWx4
Message-ID: <CAPVz0n1JOVeyyhrsK-VUgnYOEVamwj=KmCNYafDD6F4=ZGiXaw@mail.gmail.com>
Subject: Re: [PATCH 3/3] ASoC: tegra: machine: Add the SHIELD Portable RT5640 card
To: azkali.limited@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 18 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:3=
6 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The NVIDIA SHIELD Portable (Tegra114) has an RT5640 for the headphones
> and two TFA9887 amplifiers for the speakers, all three on I2S1. Add a
> card with the amplifiers on the RT5640 link.
>
> The link is limited to what the amplifiers take, 16 bit up to 48 kHz;
> the RT5640 alone goes up to 96 kHz.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  sound/soc/tegra/tegra_asoc_machine.c | 34 ++++++++++++++++++++++++++++++=
++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra=
_asoc_machine.c
> index b73a6fbee70b..8db63bcacddb 100644
> --- a/sound/soc/tegra/tegra_asoc_machine.c
> +++ b/sound/soc/tegra/tegra_asoc_machine.c
> @@ -904,6 +904,39 @@ static const struct tegra_asoc_data tegra_rt5640_dat=
a =3D {
>         .add_hp_jack =3D true,
>  };
>
> +SND_SOC_DAILINK_DEFS(rt5640_tfa989x,
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()),
> +       DAILINK_COMP_ARRAY(COMP_CODEC(NULL, "rt5640-aif1"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi"),
> +                          COMP_CODEC(NULL, "tfa989x-hifi")),
> +       DAILINK_COMP_ARRAY(COMP_EMPTY()));
> +
> +static struct snd_soc_dai_link tegra_rt5640_tfa989x_dai =3D {
> +       .name =3D "RT5640",
> +       .stream_name =3D "RT5640 PCM",
> +       .init =3D tegra_asoc_machine_init,
> +       .dai_fmt =3D SND_SOC_DAIFMT_I2S |
> +                  SND_SOC_DAIFMT_NB_NF |
> +                  SND_SOC_DAIFMT_CBC_CFC,
> +       SND_SOC_DAILINK_REG(rt5640_tfa989x),
> +};
> +
> +static struct snd_soc_card snd_soc_tegra_rt5640_tfa989x =3D {
> +       .components =3D "codec:rt5640",
> +       .dai_link =3D &tegra_rt5640_tfa989x_dai,
> +       .num_links =3D 1,
> +       .fully_routed =3D true,
> +};
> +
> +static const struct tegra_asoc_data tegra_rt5640_tfa989x_data =3D {
> +       .mclk_rate =3D tegra_machine_mclk_rate_256,
> +       .card =3D &snd_soc_tegra_rt5640_tfa989x,
> +       .add_common_dapm_widgets =3D true,
> +       .add_common_controls =3D true,
> +       .add_common_snd_ops =3D true,
> +       .add_hp_jack =3D true,
> +};
> +

I would use *roth* instead of *tfa989x* since this is roth specific
configuration.

>  /* RT5677 machine */
>
>  SND_SOC_DAILINK_DEFS(rt5677_aif1,
> @@ -1216,6 +1249,7 @@ static const struct of_device_id tegra_machine_of_m=
atch[] =3D {
>         { .compatible =3D "nvidia,tegra-audio-max98090", .data =3D &tegra=
_max98090_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5631", .data =3D &tegra_r=
t5631_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5640", .data =3D &tegra_r=
t5640_data },
> +       { .compatible =3D "nvidia,tegra-audio-rt5640-roth", .data =3D &te=
gra_rt5640_tfa989x_data },
>         { .compatible =3D "nvidia,tegra-audio-rt5677", .data =3D &tegra_r=
t5677_data },
>         { .compatible =3D "nvidia,tegra-audio-sgtl5000", .data =3D &tegra=
_sgtl5000_data },
>         { .compatible =3D "nvidia,tegra-audio-trimslice", .data =3D &tegr=
a_trimslice_data },
>
> --
> 2.56.1
>
>
