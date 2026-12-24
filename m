Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123758;
	b=2qagIneqM7RAl4KvD7SsHnt4pAd1R4WR8QBdjlLQZ4aFyGXKzh6dT53Qn62UMWeKloVW
	 qbBRCf/1iQYUBTSyNvjVpzww6G/AYsCxj4bY314Psqm1Ofxd+fRSyGU5GvaVT5ELAK9oV
	 NLhaJ5Zjwa6CwOxj1qnxK0Tt3j1S7rH6XqJ6c1GRa1kwkg+nwlylcANQYbANj316rSFLq
	 dxxvddNRruMFxcKNtrySTmdQH6ok9iQfJSx4a6UOWdIue+bhl0LD1NlwQe4ovMZpzzvlz
	 9uwz0/t+3h/CftDrMZ2kYUhnCyaQ5AE4cNjO3PakkLB2MS5gCvUjvBhwYM8ihcOED/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8alunnu6700pjR2zDB0+Jgvw8qjQsgymzbId1eJtZy8=;
	b=QzB21GOmc1iohFodb2a9HiFIDK2+/eHzmNwDvV588ZeXci5OZYPc9YmiceSv25sOqga7
	 TL2zc5ujDULF0PdUDJ8bTT2N0iPwySxllBVvWy1pHkWmNYto5x9rrE2F9bzvq9dohO1HU
	 S4Ja99xNVJsl8ldzkAw6D8seoeUDdSr9aN1OqXcLZsU9oNfkZE03gVjQkeKSrfklVYe4U
	 0ZGU635vtZaz4yOupAphIvrJ1lSeBifOFJORTbAn2YAZ2UPSF3GGyd71z7HFvgdhvRVjO
	 oQ3FAMsoObkqxbmlD/AJTiMDg5weOAzGqCmqKLYWNLSW/3BQErzDFgfWwEImHdBi4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfTy0F2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526BF606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfTy0F2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53771F000DA;
	Thu, 24 Dec 2026 14:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123757;
	bh=8alunnu6700pjR2zDB0+Jgvw8qjQsgymzbId1eJtZy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FfTy0F2mOy9+qqaLPvfddBWTI705t/aaI22UuI9383Wrs+oeSQDxZ8CaRLdyjrk8+
	 Ft/wC+eOBOSoRKt5oifk+VdTtdNpQnHVKg1XiGfvBZl2qkrC4uzto2wDCnydgkZLzY
	 nJgSd/Yk6MLSzRptEZRU7A2vJr8ySTC8Y21eSIGjnr1G1NlLqojvdd1gEJIYk77Gt8
	 1uxanvoHXdr+i3PdJujom+hUJiGurUvB+/yO4Dqpu3nEbgSf4tQdSvCjo3QHwkj9WA
	 X3XKN3uJohY/pGqOFMsEaJLQD44VIPkl7VHiiNapxIBHEV113CNHmKOTpGzX7rxHx4
	 yT94B/xW/LL2w==
Message-ID: <sashiko-outbox-287445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] ASoC: renesas: rz-ssi: Set DMA address width per
 stream in hw_params
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-5-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-5-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:49:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: rz-ssi: redundant addr_width assignment in
  rz_ssi_dai_hw_params()
- [Low] ASoC: rz-ssi: unused substream parameter in rz_ssi_clk_setup()
--

commit 28bbd2eb3bc9cccc2069a37571a650678dd9643b
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

ASoC: renesas: rz-ssi: Set DMA address width per stream in hw_params

This commit moves the DMA address width assignment from rz_ssi_clk_setup()
into rz_ssi_dai_hw_params() so that each stream sets its own addr_width.

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index a6b7c20f0c519..43d12f4d63377 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c
> @@ -210,7 +210,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, =
struct snd_pcm_substream *s
>  	static u8 ckdv[] =3D { 1,  2,  4,  8, 16, 32, 64, 128, 6, 12, 24, 48, 9=
6 };
>  	unsigned int channel_bits =3D 32;	/* System Word Length */
>  	unsigned long bclk_rate =3D rate * channels * channel_bits;
> -	struct snd_dmaengine_dai_dma_data *dma_dai;
>  	unsigned int div;
>  	unsigned int i;
>  	u32 ssicr =3D 0;
> @@ -253,8 +252,6 @@ static int rz_ssi_clk_setup(struct rz_ssi_priv *ssi, =
struct snd_pcm_substream *s
>  		return -EINVAL;
>  	}
> =20
> -	dma_dai =3D &ssi->dma_dais[substream->stream];

[Severity: Low]
Can the substream parameter be dropped from rz_ssi_clk_setup()?  With
dma_dai removed, substream is unused here (triggering -Wunused-parameter
under W=3D2), and the strm parameter in rz_ssi_trigger_resume() exists
only to pass it down.

[ ... ]

> @@ -870,10 +864,13 @@ static int rz_ssi_dai_hw_params(struct snd_pcm_subs=
tream *substream,
>  	}
> =20
>  	/* Save the DMA channels for recovery. */
> -	if (rz_ssi_is_dma_enabled(ssi))
> +	if (rz_ssi_is_dma_enabled(ssi)) {
>  		ssi->dmas[substream->stream] =3D snd_dmaengine_pcm_get_chan(substream);
> -	else
> +		ssi->dma_dais[substream->stream].addr_width =3D sample_width =3D=3D 16=
 ?
> +				      DMA_SLAVE_BUSWIDTH_2_BYTES : DMA_SLAVE_BUSWIDTH_4_BYTES;
> +	} else {
>  		ssi->dmas[substream->stream] =3D NULL;
> +	}
> =20
>  	if (rz_ssi_is_stream_running(&ssi->playback) ||
>  	    rz_ssi_is_stream_running(&ssi->capture)) {

[Severity: Low]
Does rz_ssi_dai_hw_params() need to set dma_dais[].addr_width at all?

dmaengine_pcm_hw_params() already derives the bus width per stream in
snd_hwparams_to_dma_slave_config() from params_physical_width(params),
giving the same 2- or 4-byte width for all SSI_FMTS (S16_LE, S24_LE,
S32_LE).

When addr_width is left as DMA_SLAVE_BUSWIDTH_UNDEFINED (0),
snd_dmaengine_pcm_set_config_from_dai_data() preserves that value, so
leaving it unset does not break the second stream as the commit message
suggests.

Simply removing the addr_width assignments from rz_ssi_clk_setup() fixes
the stale-width bug without duplicating this logic or mutating dma_dais
before the full-duplex check below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D4
