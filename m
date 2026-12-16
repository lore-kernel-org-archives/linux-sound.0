Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457141;
	b=g5cXJU/yqHp5VSj2VMvRdsHo/P/geA2i2K+LFoTc0U5uOhS4gLSb0WUN+Qchr2+3hN5N
	 dygZOTlKXjEg1xWk0nzugYAR0OL7n6FFnZDaa59dKKeXD4Eq4T3CjlpU7S6cX1RDgNkOf
	 BwWWs535LolrPFViXeUMgQ/HDNWmfhfrFzwnbbFW1gJv6GwXERJ7Y+aM9fRhiPZ1I4dWo
	 mvIH5A8FO8Wqs+q5N1YkPJJ3Ky++Vtr0gRTENBpFywRt2NP8T69+HyG3nLxkwIcFEe2DZ
	 VtIG0YE4oRFqOSJo1nvZLGl6ijTui2+qrj0IUypXL7iQBcQOXEYhVxpx+yIO0Y1+m6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2BIyalUBo+GEZAFhdX8WDKBimw7bjdydTfu2oauLhkU=;
	b=qR+uAhQdwftbMOll2k7JnhseQ1P1wE2MmYVdHX3zjTv9G4KmWBCdslz4e88QyVuo4mOr
	 wWyNzFs4z8aPE37auN9+5b/PCdFlQzktivEkaRkbqeyCcRAod8uMk8zvI4/GOyxbOMUYs
	 Qv+E6nRIpf6s7rML7whzCPVjJ8g8dOV5tPaKDJtD1bOa8GPxpBFIGxXXQVga/ZD2Vqb2c
	 qq3DCFrIfKRRYVdFajPmR+rkUc8GQ+V32ISUon2rCnLtCvXi1v2cMrydTorQrqN06DOpl
	 8xKiv/bhs4pd9eUgYC2SP69gwlaWL240xaaYHpxT11UFdeQAuKrsc6vMGaPZAG7FR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHgOiW8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8697606A32D;
	Wed, 16 Dec 2026 21:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHgOiW8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491231F00936;
	Wed, 16 Dec 2026 21:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457140;
	bh=2BIyalUBo+GEZAFhdX8WDKBimw7bjdydTfu2oauLhkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FHgOiW8Q21ANoLbTRpqsWc7IItFuw2pW5WuadM5EG8j6hLQ0bXWiFi+CWF6+XwX+1
	 2WafQ+BYlTWg3127ek1QFBKsEYpIl+VYJb4kNlNt0oaMV/LYjuKO8rymE0MjsZTMY6
	 LVLQQ4VCXSMzEmsRTjBEnNuOrejFwXKMp2AJQ143992zRSCX5dHliflI0J4DqPwPUe
	 B7q5UsxPxmoOcPBc0P03t+bsaBR5gKBke8ggJNKFh+9OnL/ONtUp9/tVzhHDpkQMm3
	 HwzqIQsp/Pqzk7pqOySFQOGByuBQldprnhZ+urtsFzysBStDJRgcVerJzFJIzISqd/
	 u5+ak6sb2HxGQ==
Message-ID: <sashiko-outbox-273972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/16] ASoC: mediatek: mt8192: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-aries-audio-v3-12-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-12-d756b6ec56c3@yahoo.com>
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
Date: Wed, 16 Dec 2026 21:38:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: mt8192: race with SRAM unbind/probe in
  mt6983_afe_link_sram()
- [Low] ASoC: mt8192: ADDA DAIs advertise non-48 kHz capture rates on
  MT6983
--

commit 1c80d8f09f6d38e62975d7d1847f5fde5ce419cf
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: mt8192: Add MT6983

This commit adds MT6983 AFE support to the mt8192 platform driver,
including MTKAIF v4 uplink receiver handling and an audio SRAM capture
buffer for VUL12.

> diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/media=
tek/mt8192/mt8192-afe-pcm.c
> index 89b6403311a6a..f6f5c315b1f6a 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c

[ ... ]

> @@ -2208,6 +2223,94 @@ static const struct mt8192_afe_data mt8192_afe_dat=
a =3D {
>  	.has_infra_dcm =3D true,
>  };
> =20
> +#define MT6983_VUL12_SRAM_BYTES	SZ_32K
> +
> +/*
> + * The capture buffer comes from the SRAM pool for as long as the AFE is
> + * bound: keep the SRAM device bound too.
> + */
> +static int mt6983_afe_link_sram(struct device *dev)
> +{

[ ... ]

> +	link =3D device_link_add(dev, &sram_pdev->dev, DL_FLAG_AUTOREMOVE_CONSU=
MER);
> +	put_device(&sram_pdev->dev);
> +	if (!link)
> +		return dev_err_probe(dev, -EINVAL, "Couldn't link to the SRAM\n");
> +
> +	if (!of_gen_pool_get(dev->of_node, "sram", 0))
> +		return -EPROBE_DEFER;
> +
> +	return 0;
> +}

[Severity: Medium]
Can mt6983_afe_link_sram() link against an SRAM supplier that is still
probing or already unbinding?

sram_probe() registers the gen_pool with devm_gen_pool_create() before
fallible steps such as devm_clk_get_optional_enabled().  While sram_pdev
is still probing, device_link_add() succeeds and of_gen_pool_get() returns
the pool, so a subsequent failure or deferral in sram_probe() tears down
the pool without unbinding the AFE consumer:

CPU0                              CPU1
sram_probe()
  devm_gen_pool_create()
                                  mt6983_afe_link_sram()
                                    device_link_add(...)
                                    of_gen_pool_get(...)
  devm_clk_get_optional_enabled()
    (fails or defers)
  device_links_no_driver()
  device_unbind_cleanup()
    gen_pool_destroy()
                                  mt6983_afe_hw_params()
                                    memset_io(...)  <-- use-after-free

If mt6983_afe_pcm_new() has already allocated the VUL12 fixed buffer from
the pool before teardown, gen_pool_destroy() hits BUG_ON(bit < end_bit).
The same teardown race also happens if sram_pdev is unbinding after
device_links_busy() marks it DL_DEV_UNBINDING, which also triggers
driver-core WARN_ON splats in device_links_driver_bound() and
device_links_driver_cleanup().

[ ... ]

> diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c b/sound/soc/medi=
atek/mt8192/mt8192-dai-adda.c
> index d4074e9142b54..e85026701ed03 100644
> --- a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
> +++ b/sound/soc/mediatek/mt8192/mt8192-dai-adda.c

[ ... ]

> @@ -1084,9 +1124,18 @@ static int mtk_dai_adda_hw_params(struct snd_pcm_s=
ubstream *substream,
>  				  struct snd_soc_dai *dai)
>  {
>  	struct mtk_base_afe *afe =3D snd_soc_dai_get_drvdata(dai);
> +	struct mt8192_afe_private *afe_priv =3D afe->platform_priv;
>  	unsigned int rate =3D params_rate(params);
>  	int id =3D dai->id;
> =20
> +	/* The MTKAIF v4 receiver is set up for 48 kHz */
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_CAPTURE &&
> +	    (id =3D=3D MT8192_DAI_ADDA || id =3D=3D MT8192_DAI_ADDA_CH34) &&
> +	    afe_priv->data->mtkaif_v4 && rate !=3D 48000) {
> +		dev_err(afe->dev, "Unsupported MTKAIF v4 capture rate %u\n", rate);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should the ADDA and ADDA_CH34 capture DAIs also restrict their advertised
rates to 48 kHz when mtkaif_v4 is set?

mt8192_dai_adda_register() still registers the static mtk_dai_adda_driver
array with MTK_ADDA_CAPTURE_RATES (8 kHz through 192 kHz) and no .startup
rate constraint.  Any machine driver or DPCM link relying on the DAI
capabilities exposes unsupported capture rates to userspace, preventing
rate negotiation or resampling and failing later at hw_params.

Narrowing capture.rates to SNDRV_PCM_RATE_48000 (or constraining the rate
in a .startup callback) when afe_priv->data->mtkaif_v4 is true would keep
the DAI capabilities consistent with mtk_dai_adda_hw_params().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-aries-audi=
o-v3-0-d756b6ec56c3@yahoo.com?part=3D12
