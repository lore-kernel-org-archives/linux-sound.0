Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909972;
	b=N4ydxvXEroh5VOh282FpbbS1gm/IHjxKDkad9592ebyG3p7bLO4tk5k924qSRZwQqJqV
	 i6KHhhCij9LuCOyxjfBF84YgGPcPbfXhBUgbALjnxt6SAfy4AQdH0KQeZr7mlGWon9e8p
	 Xh8+Vo3RR30crsb83yVXhpxmRBEj/J2LbK5VWtG4Fuy5ItG0NPBe7kY7aokYNpDZ9PK0F
	 hpFvWRXf7xVtRF6wE8EE28Idi9Bu92uH2pKn8pBXzZ29978jaEPsP4Q9pRomGT9poM8w2
	 Q8EqlZLF2eLoN9xS3JJ6KIpFhjxxmSoKfF4uwcBqrvIdXQUw0uAnaRzvmPXKfBWJR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3dyYDfqRJadkhHaytS8IUVEtd8+lq6/efmJ1QUwg0ww=;
	b=zBwPOBhgTHHeEI6v2tZ3JCVIRREeCStB+W46kC5d1VAOeZYBKiKEErMttRpW3h5dFGUx
	 SDBpuHiIIDevLB+q3N4PCjXO7JNHHZkGJt4UrzR+vsoURZRmiFUadW0Ag6g15RjCn5/qo
	 f0uZFQJLmA4roE4+hTfsXcfxbMcnbkm1vIoBtGYZa16Sk9oOpw5dJhgdWcUsHRtxkIKqQ
	 YTvOFy1vWVjCmbaYqlseXQyqgdMa2zFz5v1J18bDOvl/pUBTXyglL8xNsje+zL6Wxs3yB
	 3Dwgot8E2qjy3+rk8Fly17+/39WAPQEwbUNP2OMskNrf9wwZr0c2biPEOsfRpMjFiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/F5AQLI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C83606A31D;
	Thu, 10 Dec 2026 13:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/F5AQLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB4B1F0092B;
	Thu, 10 Dec 2026 13:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909971;
	bh=3dyYDfqRJadkhHaytS8IUVEtd8+lq6/efmJ1QUwg0ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/F5AQLI5t0t4VA6AmqEkZyYcFxIjFKQhjMBm6R/wHDKxoG+l0InnTQ6avr5yNvkW
	 gfqOkOOc1nIBQeEavPz+b9qCRiDMzZiXCK0O2JNYk7BHsCJlwjwEObGkAOohHPv6KL
	 C/kbrSpqhbaIuWIRTj1A/knP7DeRE9k82CmTMeITeOvZoVKm7f4iKDczSLqb+aT068
	 MVpqNE0G86j1Z1hX4xH2A7K0RYxh6Y7/KU2ZAx9aQoJ27TGnZxrsoKf1kjG0P/m+Ku
	 iul87qiCYKJhJqXQ99TnoCgLfVJ/3q7dZnQlqju483T7CsL+TpSrwhOEvCDS5OffsG
	 PIU8/CoVkzi1Q==
Message-ID: <sashiko-outbox-261175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: nau8810: Turn the PLL on when it is
 programmed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210132317.3605139-2-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
 <20261210132317.3605139-2-mehmet.fide@gmail.com>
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
Date: Thu, 10 Dec 2026 13:39:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: nau8810: nau8810_set_pll() races with DAPM on
  NAU8810_PLL_EN
- [Medium] ASoC: nau8810: nau8810_set_pll() early return leaves PLL_EN
  disabled
- [Medium] ASoC: nau8810: nau8810_set_pll() toggles DAPM-owned PLL_EN
  bit directly
- [Low] ASoC: nau8810: Fixes trailer cites 04618f0ed2b1 instead of
  b6970b48e384
--

commit a703d398476c8cef2bae225584eef0fee648fa00
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

> ASoC: nau8810: Turn the PLL on when it is programmed
>
> Only the PLL DAPM supply sets PLL_EN. With pmdown_time the codec stays
> powered after a stream on MCLK, so a stream that needs the PLL and
> starts within pmdown_time runs from a PLL that is off.
>
> Turn the PLL off while its dividers are written and on afterwards, as
> nau8822 does since commit aeca8a329502 ("ASoC: nau8822: Add operation
> for internal PLL off and on").
>
> Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

[Severity: Low]
Should the Fixes tag cite b6970b48e384 ("ASoC: nau8810: Add driver for
Nuvoton codec chip NAU88C10") instead?  Commit 04618f0ed2b1 ("ASoC:
nau8810: add MCLK support") only added optional MCLK handling;
nau8810_set_pll() and the PLL DAPM supply widget were both introduced in
b6970b48e384.

> diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
> index 311dfa8eea74d..1b462042a1104 100644
> --- a/sound/soc/codecs/nau8810.c
> +++ b/sound/soc/codecs/nau8810.c
> @@ -581,6 +581,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_=
dai, int pll_id,
>  		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
>  		pll_param->pre_factor);
> =20
> +	regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);

[Severity: Medium]
Can nau8810_set_pll() race with DAPM on NAU8810_PLL_EN?

nau8810_dapm_widgets[] defines SND_SOC_DAPM_SUPPLY("PLL", ...) on the same
NAU8810_PLL_EN bit in NAU8810_REG_POWER1 and updates it under
card->dapm_mutex.  soc_pcm_hw_params() only holds card->pcm_mutex when it
calls nau8810_set_pll(), while a concurrent DAPM mixer control update only
holds card->dapm_mutex:

CPU0                            CPU1
soc_pcm_hw_params()             snd_soc_dapm_put_volsw()
  lock(&card->pcm_mutex)          lock(&card->dapm_mutex)
  nau8810_set_pll()               dapm_power_widgets()
    NAU8810_PLL_EN =3D 0              ...
    write PLLN, PLLK1               NAU8810_PLL_EN =3D 1  <-- mid-write
    write PLLK2, PLLK3, MCLKSEL
    NAU8810_PLL_EN =3D 1  <-- cached no-op

This allows the remaining PLL dividers to be written while the PLL is
running, and because NAU8810_REG_POWER1 is cached in REGCACHE_RBTREE, the
final enable becomes a no-op.  In the reverse order, a concurrent DAPM
power-down can turn NAU8810_PLL_EN back off right after nau8810_set_pll()
enables it.

[ ... ]

> @@ -597,6 +598,8 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_=
dai, int pll_id,
>  		pll_param->mclk_scaler << NAU8810_MCLKSEL_SFT);
>  	regmap_update_bits(map, NAU8810_REG_CLOCK,
>  		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
> +	regmap_update_bits(map, NAU8810_REG_POWER1,
> +			   NAU8810_PLL_EN, NAU8810_PLL_EN);

[Severity: Medium]
Does the early return at the start of nau8810_set_pll() still leave
NAU8810_PLL_EN disabled when reusing cached PLL frequencies?

sound/soc/codecs/nau8810.c:nau8810_set_pll() {
	if (freq_in =3D=3D pll_param->freq_in &&
	    freq_out =3D=3D pll_param->freq_out)
		return 0;

If a client keeps the Playback PCM device open across hw_params() calls, a
PLL-rate stream caches freq_in and freq_out and stops via hw_free(); once
pmdown_time expires, DAPM clears NAU8810_PLL_EN without calling
simple_util_shutdown().  Playing an MCLK-matched rate and then switching
back to the cached PLL rate within pmdown_time hits this early return, so
nau8810_pcm_hw_params() selects NAU8810_CLKM_PLL while NAU8810_PLL_EN stays
0 and DAPM skips the PLL widget because Playback/DAC is already powered,
leaving the codec with no internal master clock.

Commit "ASoC: nau8810: Turn the PLL off when freq_out is zero" only clears
the cached frequencies when simple_util_shutdown() runs on PCM close, so
hw_free() reconfigurations on an open device still hit this.  Enabling
NAU8810_PLL_EN on a non-zero cache hit or invalidating the cached
frequencies when the PLL powers off would close this path.

[Severity: Medium]
Can toggling NAU8810_PLL_EN directly in nau8810_set_pll() leave the PLL
powered on in standby after DAPM desynchronizes?

After an MCLK stream, starting a PLL-rate stream within pmdown_time sets
NAU8810_PLL_EN directly here while the DAPM PLL supply widget remains at
w->power =3D=3D 0 because Playback/DAC is already powered.  When the stream
stops via hw_free() on an open PCM device and pmdown_time expires,
dapm_widget_set_peer_power() sees the PLL widget is already at power 0 and
never clears NAU8810_PLL_EN.

With idle_bias_on =3D 1, the codec then enters SND_SOC_BIAS_STANDBY and gat=
es
MCLK off while NAU8810_PLL_EN stays set indefinitely.  Switching back to an
MCLK rate on the same open device also leaves NAU8810_PLL_EN enabled
because nau8810_mclk_clkdiv() only updates NAU8810_REG_CLOCK.  Commit
"ASoC: nau8810: Turn the PLL off when freq_out is zero" only covers the
PCM close path via simple_util_shutdown(), not hw_free() or rate changes
on an open device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210132317.3605=
139-1-mehmet.fide@gmail.com?part=3D1
