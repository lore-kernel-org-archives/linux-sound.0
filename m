Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501378;
	b=IqnmJFmTCKakkoPbdpbl2lzxWFuT3LKOM8vPCEwGUdqtKzmdOpEYLPGZQYnj6ukkXJ99
	 jJMLVn6tMoAHilJ7r8878FE3farSyscvW17rqmH4OG3H37+UZV/vw8SsVKaPFi7jheuEb
	 teKyWa+iv+iCEuDZJg66nAczKc7aAiWTWL8eE+7UCNYqoJj6JjAnnZQLlpn6Sv7our2lc
	 M4UtqEvdEk3LY661VQTlmUhX0hAcYWo+i+xx40bn9f45p9e7YteKpuiKWOLa8Ef5C73y5
	 50ybTAWkHwUNgvFDPoOeXd6QM2kkNYJfpoD2hHh58ik0HlrbFxfozLsUSquDHzG2gqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VVwPJJlVyazyQ9yhyGPTTTUEawPg8eNXVYj+u+N8TRc=;
	b=Xcz2QKdTjkoT6DWdvG+jVJao48vVwdBIG9uAigeAuUhBP9BkHkNZcnzMZVpLCiT++HTY
	 YjfsYMbWO3TSWAwF6jJwX5cW9YfRhGglIhY77dezCCeTt1kmqRaC9LmPzranuq7Qq2ZaU
	 +Q5r4XmLvniyRhiYwkW7368GEV+mdPRxlluEaqsB3YO8XaUX4IamPWMi6Drs71LnAsdD2
	 3v2tWFB6R5A7qw0HsCfakwW0HG94lI3GkwP7XagbcOXTRJBgDY+SYrXDYDSyU5PBPRIDV
	 sVRv6IBCLg6O3UKGIpSGhcTBlTOkeH1iLC90IMXRF2ZFt5MmHB1oc98sBUU2t7qV2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWqhxOfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4B2606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWqhxOfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18EF1F01564;
	Thu, 17 Dec 2026 09:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501377;
	bh=VVwPJJlVyazyQ9yhyGPTTTUEawPg8eNXVYj+u+N8TRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWqhxOfllfVd9e9xqvCZ6KU4gxs1bw6vGKwwjmc1KBjmdnUmdevRGU5T3rz8qeFOQ
	 /TdubrQU4IsltA6E+j4NFPtBs5b8LYh0zRtdzGlZaPYtNNCc5z2FZkUvNaGQBXx93D
	 iBI9JN1OLCRU2S5+pPoiy3M1l5Rv2Q07BpxN+JePnqAgRO5Te0DbUIuee2OaJ3275G
	 9QWB/vB2JLW2N9EUNP1VlbUmM1XR4vBeTryYYvDhjOR7X3Y16BHCupkXH+R6FStunJ
	 kodFv52xdi452j8tVCftpNwu1Y2j8nR9rUab8uxHlBBMwsFb+SgEjNNWGHPCMKBi4M
	 u+iksn+FR2jwg==
Message-ID: <sashiko-outbox-274944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tegra: Avoid resetting an active AMX
Reply-To: sashiko-reviews@lists.linux.dev
To: Sheetal <sheetal@nvidia.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217093247.3984225-1-sheetal@nvidia.com>
References: <20261217093247.3984225-1-sheetal@nvidia.com>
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
Date: Thu, 17 Dec 2026 09:56:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: tegra: tegra210_amx_out_hw_params() overwrites active
  TX CIF
- [Medium] ASoC: tegra: tegra210_amx_startup() skips soft reset across
  OFF->ON
- [Medium] ASoC: tegra: tegra210_amx_startup() guard misses active DAPM
  TX state
--

commit cb824b5404755455c124ef0848441e6a33e5874f
Author: Sheetal <sheetal@nvidia.com>

ASoC: tegra: Avoid resetting an active AMX

This commit adds an early return in tegra210_amx_startup() when
snd_soc_dai_active() is nonzero so that an active AMX is not polled for
disabled status or soft-reset when another stream opens.

> diff --git a/sound/soc/tegra/tegra210_amx.c b/sound/soc/tegra/tegra210_am=
x.c
> index a549995896ff9..7ed23991a91ba 100644
> --- a/sound/soc/tegra/tegra210_amx.c
> +++ b/sound/soc/tegra/tegra210_amx.c
> @@ -103,6 +103,13 @@ static int tegra210_amx_startup(struct snd_pcm_subst=
ream *substream,
>  	unsigned int val;
>  	int err;
> =20
> +	/*
> +	 * The AMX may already be active if another stream is running and in
> +	 * this case there is no need to reset it again.
> +	 */
> +	if (snd_soc_dai_active(dai))
> +		return 0;

[Severity: Medium]
Can tegra210_amx_out_hw_params() now overwrite TEGRA210_AMX_TX_CIF_CTRL
while the opposite stream direction is running?

With tegra210_amx_startup() returning 0 for an active DAI, the opposite
stream direction proceeds to dpcm_be_dai_hw_params().  Because
snd_soc_dpcm_can_be_params() only checks front-ends in the same direction,
tegra210_amx_out_hw_params() runs and rewrites TEGRA210_AMX_TX_CIF_CTRL.

If a 4-channel capture stream is active and a 2-channel playback stream
opens, this reconfigures the shared TX CIF to 2 channels mid-stream and
corrupts the active audio.

[Severity: Medium]
Does gating the soft reset on snd_soc_dai_active() allow the AMX to cycle
off and back on without being reset?

TEGRA210_AMX_ENABLE is driven by the TX DAPM widget during prepare and
close rather than DAI open and close.  If a capture stream opens while a
playback stream is running, it skips the reset; if the playback stream
closes before capture prepares, dpcm_dapm_stream_event() disables the AMX.

When the capture stream later calls prepare, DAPM sets TEGRA210_AMX_ENABLE
again without polling TEGRA210_AMX_STATUS or asserting
TEGRA210_AMX_SOFT_RESET, leaving stale FSM and FIFO state from the previous
stream.

> +
>  	/* Ensure if AMX is disabled */
>  	err =3D regmap_read_poll_timeout(amx->regmap, TEGRA210_AMX_STATUS, val,
>  				       !(val & 0x1), 10, 10000);

[Severity: Medium]
Can TEGRA210_AMX_ENABLE still be set when snd_soc_dai_active(dai) is 0,
causing this poll to time out?

During a runtime AHUB mux update, snd_soc_dapm_mux_update_power() runs
dapm_mux_update_power() before snd_soc_dpcm_runtime_update().  That powers
on the TX DAPM widget and sets TEGRA210_AMX_ENABLE before
dpcm_run_update_startup() calls tegra210_amx_startup() with an inactive DAI.

The poll on TEGRA210_AMX_STATUS then fails with -ETIMEDOUT and aborts
back-end startup.  Moving the status poll and soft reset to a
SND_SOC_DAPM_PRE_PMU event on the TX widget, matching tegra210_i2s_init(),
would follow actual hardware enable transitions instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217093247.3984=
225-1-sheetal@nvidia.com?part=3D1
