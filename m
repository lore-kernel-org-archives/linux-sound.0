Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704994;
	b=1zld99B5ZpRAe6qSwyBnOmv9J4sIPXi3nG6/1lmlAv2N2ewBrj9gcXTkxFIQ8TO2Y0aU
	 VOsTL0fNzxBXtQwwgi0Qe2wHfIuPc76LZPrvjB+Trp4ijqO17tUKX8X3Z7kDO0RLYvwhS
	 jrD6N7tRHcEj+BJ0X6Gx4Twgb6hfz85BOiOepxLO9Q7iZExsfyD1lBR5WsS5LeHJsenOm
	 DAvuMmuD9hNLJCp2Q0ukopKfBf4GsbWlCn9gfhvXe+9y+dwHPodrID+uqY/KgAvDGEhoI
	 jBRtaL/1g7mNj8c/2rumeZyAsf+16iVaCAVrDiRit1YeibgNgJQd4JmI+uH3zVaadig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Q6tZYYWWS35PqVo1RUuivp0n8Or9S+0cUjOQQqiUwo=;
	b=Cxg+1tEGzpGRWtJtsOWirLFvKQeg2XW1+D60OuelgJBfhBYLQ35bMLGNBZl6X1xKWRsI
	 VJEuRsX8cdeb1L5oe7t1L5jqko+AgUxoxLkzWA7I3EsOFHw6TPfa4kaHfVjeXUJp6oB1B
	 EFPobiOeF1hxgHh+7AN7FtPOsANX3m5rkVY/WC1NXBjxSybzSsUWep2IFSrAicuv1yd4v
	 JohIyS2Y337OS0vV4lRb+fmvxs9JqRaIubKqJgM2XMOUhw4HamLj2BtUnWBLx73Z8Yfbu
	 b+jmvHRCV9S5MPyK4aQrqp97pXj1aNnRR5dJiJOn8mdRr75kqC+/b7/Zk1slK4KdqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xbqeg988;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4546F606A333
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 18:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xbqeg988
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF0B1F000D9;
	Sat, 19 Dec 2026 18:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704993;
	bh=7Q6tZYYWWS35PqVo1RUuivp0n8Or9S+0cUjOQQqiUwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xbqeg9884oh0B6Hl5+W6DIsnW6hwj/5z6Dg+El+/27U188ytnG3oI8UBpyrhQnson
	 kfiH1+4upE/YarDeCHqKcyZTgMDtxq3BFQZ4f2Jb4pupuhOdOyneZw0BpXEVGlVTSY
	 rhDH9ytUemTgR7p+MG3NZJ5HY6NiiDDDbaaWmZY5Bu6u0PtkVRFTBbCrtJDx+bmDji
	 CexmgVxP8XxkDXRweSG02BHCQ7BY4Rp826U0iJ/km7+bQRYf7zea9041wuKCd3QVGV
	 wLdvfppx6cjMrPC0WJpJz5tfRqsNqfHWFk4DhEfzHdehn+QBGLXdP4jwZNHSo3GAK9
	 6O3FcoqAGQpWA==
Message-ID: <sashiko-outbox-279769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: lpass-tx-macro: Enable SWR mic clocks on
 decimator power up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Demeter Barna" <me@fromdisposition.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261219-lpass-tx-swr-mic-clk-v1-1-ecbab5e9a783@fromdisposition.org>
References: <20261219-lpass-tx-swr-mic-clk-v1-1-ecbab5e9a783@fromdisposition.org>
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
Date: Sat, 19 Dec 2026 18:29:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: lpass-tx-macro: SWR AMIC clock regs not restored on
  system resume
- [Medium] ASoC: lpass-tx-macro: SWR AMIC clocks stay reset on live TX
  DECn MUX switch
--

commit b47534abf66599cc9908b568a2c3a2c64b324360
Author: Demeter Barna <me@fromdisposition.org>

ASoC: codecs: lpass-tx-macro: Enable SWR mic clocks on decimator power up

This commit moves the CDC_TX_TOP_CSR_SWR_AMIC0_CTL and
CDC_TX_TOP_CSR_SWR_AMIC1_CTL writes from tx_macro_component_probe() to
the SND_SOC_DAPM_PRE_PMU path of tx_macro_enable_dec() when a SoundWire
microphone input is selected.

> diff --git a/sound/soc/codecs/lpass-tx-macro.c b/sound/soc/codecs/lpass-t=
x-macro.c
> index 313b783de995a..9b41754fd0af4 100644
> --- a/sound/soc/codecs/lpass-tx-macro.c
> +++ b/sound/soc/codecs/lpass-tx-macro.c
> @@ -1067,6 +1067,10 @@ static int tx_macro_enable_dec(struct snd_soc_dapm=
_widget *w,
>  							CDC_TX_SWR_DMIC_CLK_SEL_MASK,
>  							CDC_TX_SWR_MIC_CLK_DEFAULT);
>  			}
> +			snd_soc_component_write(component, CDC_TX_TOP_CSR_SWR_AMIC0_CTL,
> +						CDC_TX_SWR_MIC_CLK_DEFAULT);
> +			snd_soc_component_write(component, CDC_TX_TOP_CSR_SWR_AMIC1_CTL,
> +						CDC_TX_SWR_MIC_CLK_DEFAULT);
>  		}
>  		snd_soc_component_write_field(component, dec_cfg_reg,
>  					      CDC_TXn_ADC_MODE_MASK,

[Severity: Medium]
Are CDC_TX_TOP_CSR_SWR_AMIC0_CTL and CDC_TX_TOP_CSR_SWR_AMIC1_CTL restored
after system suspend and resume if a capture stream stays active?

tx_macro_pm_ops uses DEFINE_RUNTIME_DEV_PM_OPS(), so system sleep runs
tx_macro_runtime_suspend() and tx_macro_runtime_resume() even while a
decimator stays powered.  Because qcom_snd_parse_of() sets ignore_suspend
on DPCM links, DAPM keeps TX DECn MUX powered across system suspend.

On resume, regcache_sync() skips these volatile registers and PRE_PMU does
not re-run, leaving SoundWire AMIC capture returning all zeros until the
stream is reopened.

Restoring both registers in tx_macro_runtime_resume() after regcache_sync()
(or keeping them non-volatile with accurate reset defaults in tx_defaults)
would handle both runtime and system resume.

> @@ -2689,11 +2693,6 @@ static int tx_macro_component_probe(struct snd_soc=
_component *comp)
> =20
>  	snd_soc_component_update_bits(comp, CDC_TX0_TX_PATH_SEC7, 0x3F,
>  				      0x0A);
> -	/* Enable swr mic0 and mic1 clock */
> -	snd_soc_component_write(comp, CDC_TX_TOP_CSR_SWR_AMIC0_CTL,
> -				CDC_TX_SWR_MIC_CLK_DEFAULT);
> -	snd_soc_component_write(comp, CDC_TX_TOP_CSR_SWR_AMIC1_CTL,
> -				CDC_TX_SWR_MIC_CLK_DEFAULT);
> =20
>  	return 0;
>  }

[Severity: Medium]
Does removing the probe-time writes cause a regression when TX DECn MUX is
switched live from MSM_DMIC to SWR_MIC?

If a decimator powers up on MSM_DMIC, tx_macro_enable_dec() skips writing
CDC_TX_TOP_CSR_SWR_AMIC0_CTL and CDC_TX_TOP_CSR_SWR_AMIC1_CTL.  Switching
TX DECn MUX to SWR_MIC while powered returns early in
dapm_power_one_widget() since w->power is unchanged, so PRE_PMU never runs.

Both registers then remain at their hardware reset value (0x0e), even
before the first runtime suspend, and SoundWire AMIC capture produces all
zeros.  Restoring them in tx_macro_runtime_resume() or via non-volatile
regcache would avoid this gap as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-lpass-tx-s=
wr-mic-clk-v1-1-ecbab5e9a783@fromdisposition.org?part=3D1
