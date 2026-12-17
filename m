Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500790;
	b=ZYViBJwSMMTvzCaWnFaPkWbTarrzlJoDxahVKDB00iw+vaREO0WWmNsXEVV55FTb4sbh
	 LBng++Of26pNhCi3iUQPt4XzppVh80B9uZncyNp74alc7HG1L8h8WyGYJR6UEl2SlfEkp
	 fZSCCL+mzTQuw4928WBMMlIEXXp0dZ+uBXCNykXnGIIQySiCJvZcHt7u+PXEWIq/0RTbv
	 5RJ6RRT/A5Q4qAP0rN9TKnnpgSXfBRfzmBYIbv1Br2ckWDudn1YnOl3G2rRw74IQtI0CV
	 yDilcGii7sdVmY2NDJ3PW8t+LP4ru4Yih/pBBP+WhMErfGSo5iYVfn9l7Qsc+e+3Fvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNs/ZLuNX1oUZ032/kKBVBGzn7Atd6qECAAjmlv62Hs=;
	b=ZL/76GGXeH6QIqMBhYH8Zap5ngNUeXE4Fs4rMdaUFD+Wz2defluJoZgOCKgpJysENSnk
	 IHk4tji6tln5IrKj8z21ZAtnOu40vFuM1eQVT/ujsxdGxxkjL8zNOG8GZoUUE/M1s1fFC
	 8oGe2PH4dAd0SYDXa2cRhAXFxjIs5bm/uEiyK/sZNakYRwV6pRptz4mBfnfpffEqQuvtC
	 LEL1T5IRh7tC5PmA6uzWN7sm0aM3GE1iHQc35+Ald+HQ29H/MvsvO4lwZgR7UT7stbCGF
	 V9oJ3PUhDonTqRKPoMDnKw0DtYhcQ5+j2eQ2i/gHOrTyQCEB29mVVPawUFj1V8Eu7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+HpXGrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C45606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+HpXGrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA751F00936;
	Thu, 17 Dec 2026 09:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500790;
	bh=UNs/ZLuNX1oUZ032/kKBVBGzn7Atd6qECAAjmlv62Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+HpXGrCwbC06fG4UTJP9wmjR5mPzI9sX8hybgfiGrUdA/GH36KorpAONfCzcSY1L
	 HdGdX+9LGfhl1bM1SyJke6dagxvhMKqNZ1yz6ENwSN1/9QitVuNb7veyL3vLWlLaoB
	 LmTTz1y6B/RW5FD6XqjzRUwNiE+tgBZbfVdTmUPxAbBtGVyGEaTtXSb+gNwK9cI2RU
	 SwXBj3TZiW35DkLsL4Ny18k/iGguEl7XCMv2nPmIrHboMJDUZPtSK0bm+K7bOcoyP/
	 xRTQ9Bkaa4xcU9HgxbsHlIlm4DMiEB25GUCVMG63LjwLblMgNmup/pddIcgX+P/VpG
	 EeIN+v0fk4Zsg==
Message-ID: <sashiko-outbox-274919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tegra: Avoid resetting an active MVC
Reply-To: sashiko-reviews@lists.linux.dev
To: Sheetal <sheetal@nvidia.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217093249.3984283-1-sheetal@nvidia.com>
References: <20261217093249.3984283-1-sheetal@nvidia.com>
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
Date: Thu, 17 Dec 2026 09:46:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: tegra: tegra210_mvc_hw_params() reprograms active MVC
  without symmetry
- [Low] ASoC: tegra: tegra210_mvc_startup() skips soft reset on hw_free
  reconfigure
--

commit cae74dbef7339e5dcef2d410a158de3a2625e032
Author: Sheetal <sheetal@nvidia.com>

ASoC: tegra: Avoid resetting an active MVC

This commit moves the MVC soft reset from tegra210_mvc_hw_params() to a
new tegra210_mvc_startup() callback and skips the reset when the DAI is
already active.

> diff --git a/sound/soc/tegra/tegra210_mvc.c b/sound/soc/tegra/tegra210_mv=
c.c
> index c39d295662092..46e0ed8e39ff5 100644
> --- a/sound/soc/tegra/tegra210_mvc.c
> +++ b/sound/soc/tegra/tegra210_mvc.c
> @@ -461,14 +461,20 @@ static int tegra210_mvc_set_audio_cif(struct tegra2=
10_mvc *mvc,
>  	return 0;
>  }
> =20
> -static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
> -				  struct snd_pcm_hw_params *params,
> -				  struct snd_soc_dai *dai)
> +static int tegra210_mvc_startup(struct snd_pcm_substream *substream,
> +				struct snd_soc_dai *dai)
>  {
>  	struct device *dev =3D dai->dev;
>  	struct tegra210_mvc *mvc =3D snd_soc_dai_get_drvdata(dai);
>  	int err, val;
> =20
> +	/*
> +	 * The MVC may already be active if another stream is running and in
> +	 * this case there is no need to reset it again.
> +	 */
> +	if (snd_soc_dai_active(dai))
> +		return 0;
> +
>  	/*
>  	 * Soft Reset: Below performs module soft reset which clears
>  	 * all FSM logic, flushes flow control of FIFO and resets the

[Severity: Low]
Can moving the soft reset to tegra210_mvc_startup() skip resetting MVC
across hw_free() and hw_params() reconfigurations?

dpcm_be_dai_hw_free() powers down the MVC TX DAPM widget via
__soc_pcm_hw_free() -> snd_soc_dapm_stream_stop() without closing the BE
or decrementing the DAI active count.  A subsequent hw_params() on the
same open PCM handle bypasses tegra210_mvc_startup(), leaving MVC FSM
and FIFO flow-control state uncleared.

Performing the reset in a DAPM PRE_PMU event or gating it on
TEGRA210_MVC_ENABLE would cover both concurrent streams and
hw_free()-to-hw_params() reconfigurations.

> @@ -484,6 +490,17 @@ static int tegra210_mvc_hw_params(struct snd_pcm_sub=
stream *substream,
>  		return err;
>  	}
> =20
> +	return 0;
> +}
> +
> +static int tegra210_mvc_hw_params(struct snd_pcm_substream *substream,
> +				  struct snd_pcm_hw_params *params,
> +				  struct snd_soc_dai *dai)
> +{
> +	struct device *dev =3D dai->dev;
> +	struct tegra210_mvc *mvc =3D snd_soc_dai_get_drvdata(dai);
> +	int err;
> +
>  	/* Set RX CIF */
>  	err =3D tegra210_mvc_set_audio_cif(mvc, params, TEGRA210_MVC_RX_CIF_CTR=
L);
>  	if (err) {

[Severity: Medium]
Can tegra210_mvc_hw_params() still corrupt an active playback stream when
capture starts on the shared MVC-TX-CIF DAI?

dpcm_be_dai_hw_params() checks FE and BE state per stream direction, so
starting capture while playback is running still invokes
tegra210_mvc_hw_params() while TEGRA210_MVC_ENABLE is set.

MVC-TX-CIF does not set symmetric_channels, symmetric_sample_bits, or
symmetric_rate, so mismatched capture parameters overwrite
TEGRA210_MVC_RX_CIF_CTRL and TEGRA210_MVC_TX_CIF_CTRL on the live stream.

Even when parameters match, tegra210_mvc_hw_params() unconditionally calls
tegra210_mvc_write_ram() (writing volatile TEGRA210_MVC_CFG_RAM_CTRL and
TEGRA210_MVC_CFG_RAM_DATA directly to MMIO) and rewrites the poly and
duration registers on the enabled MVC.

Enforcing DAI symmetry on MVC-TX-CIF and skipping hardware programming
when MVC is already enabled would avoid disrupting the active stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217093249.3984=
283-1-sheetal@nvidia.com?part=3D1
