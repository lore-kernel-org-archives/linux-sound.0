Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909919;
	b=HEHnqPZ8BNRx9uYQExu9WuwCXC25PJVr+Q2VZAvdtucszfCvooq2OE60NSPmTBgZ0qII
	 6RL6qZMT0L05wjaoaWmyUbu7fOMeUPRPk1zm9O4Ub738iPBoXjkYcVTnwzNgX/1yTTDof
	 SojxyPb4TP5OVrA9mmGQqhuzX3iYXe4A15XenvTQ3EedaZzh1aGC3Dt8Qg5FtngCjViAw
	 0K8WhV10oEOSlur+tDH9OAIheuzG6tWMgZzH/hAyARmZkAqvMpDPM253FOmavbbzlqY3H
	 nQA9JaWR1x0j0MnYuAVcRa6P+uCOKw6i8GGN5PbwBnEI4kSftJPLhh2cAJvSlOjVy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EbZK8vwoDyJSez7QzIcKlvgO0h91wogA+MgHyshtdqg=;
	b=S+eOeWCtqNXt1w1hHhH07T0ewWbgsEYMIpD1d6riB+NbxvPNMcdIOZsiX1Li1ORCfK88
	 TkMk0u1DQm7ApIeqXvCWHKxY5K9xyDXhLJ3c2ZIzWn0ky/snZEA6+Y8pvXHIZVa77Sw9+
	 m0bWXg/93fuMkbScghL1jtkKDZygp/1d2QI+0Nd9dOhE6J1FJv/HROnbbw7g6SgBYcXkU
	 xRUmD5HzOApGS0t/gm/LUMK3JYRFQI/ze4pj/BnVdz+zZewNUTsoMWHyTUTm8XX+boRx+
	 ugxr0lUm3hNd9vuNBwzeQpfEbW1BpQms9aohFWcTimjM4MTwfiT0+FYj5K2KX5Kr//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZnX768t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C685D606A681;
	Thu, 10 Dec 2026 13:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZnX768t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DE81F00A04;
	Thu, 10 Dec 2026 13:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909919;
	bh=EbZK8vwoDyJSez7QzIcKlvgO0h91wogA+MgHyshtdqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZnX768to+7aSyKou4RrGmxktSh9Ez8Bs3HIXDZUPRPvWKpvdTpi89ynQ7hGYuefO
	 UR7nKpuSMaPtCBMOZFVn3O5HABRVblLrR1eVLF1Bh8boKuzBseS+oMJeyB5gupCWo4
	 73WBeYWHkHRS5DhNoY/OFZaMr5GfVuKavhcCNdAMAnhBarRdVhrL2z0WF/kDHtQX1i
	 c6h9AbmiZfRheDVmvyEX1CBjhADt8NoeHngYmsMcWm61RNO8RgEIDZvzKLfk0PMjph
	 z18N5D1MuPrEph78Tru5kVAJC6VBqDzRu9j5RMvlV9tdHN0tVdIptmjcjA1Nl2PAEb
	 +TxxK0TNBSd2A==
Message-ID: <sashiko-outbox-261173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: nau8810: Turn the PLL off when freq_out is
 zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210132317.3605139-3-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
 <20261210132317.3605139-3-mehmet.fide@gmail.com>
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
Date: Thu, 10 Dec 2026 13:38:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: nau8810: split PLL_EN control desynchronizes PLL state
  and DAPM
- [Medium] ASoC: nau8810: nau8810_set_pll() races with DAPM on
  NAU8810_PLL_EN
--

commit 64ba9e31b72483e8d6dde4b2ec8ecc25df931041
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

ASoC: nau8810: Turn the PLL off when freq_out is zero

This commit clears NAU8810_PLL_EN and resets the cached PLL input and
output rates when nau8810_set_pll() is called with freq_out equal to
zero.

> diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
> index 1b462042a1104..87ff5011b3eaf 100644
> --- a/sound/soc/codecs/nau8810.c
> +++ b/sound/soc/codecs/nau8810.c
> @@ -568,6 +568,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_=
dai, int pll_id,
> =20
>  	if (freq_out =3D=3D 0) {
>  		dev_dbg(nau8810->dev, "PLL disabled\n");
> +		regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
> +		pll_param->freq_in =3D 0;
> +		pll_param->freq_out =3D 0;
>  		return 0;
>  	}

[Severity: Medium]
Can splitting NAU8810_PLL_EN control between nau8810_set_pll() and the
DAPM "PLL" supply widget desynchronize the PLL state?

Both nau8810_set_pll() and the "PLL" DAPM supply write NAU8810_PLL_EN
with separate state, and pll_param is only cleared when freq_out is 0.
On hw_free(), soc_pcm_hw_clean() stops DAPM without set_sysclk(0), so
after pmdown_time NAU8810_PLL_EN is cleared while pll_param stays set.

If that open handle runs an MCLK-matched rate and switches back within
pmdown_time, nau8810_set_pll() returns early without setting
NAU8810_PLL_EN and DAPM skips "PLL" because DAC is still on, leaving
NAU8810_CLKM_PLL selected with the PLL off.

Conversely, starting a PLL stream within pmdown_time after an MCLK
stream sets NAU8810_PLL_EN while DAPM sees "PLL" as off, leaving it on
past standby when the stream stops without set_sysclk(0).

Switching directly from a PLL stream to an MCLK-matched rate also leaves
NAU8810_PLL_EN set because nau8810_set_sysclk() skips nau8810_set_pll()
when mclk_freq =3D=3D freq.  Closing a PCM stream during active Digital
Loopback likewise clears NAU8810_PLL_EN under the active DAPM path.

[Severity: Medium]
Can nau8810_set_pll() race with DAPM mixer updates on NAU8810_PLL_EN?

soc_pcm_close() and soc_pcm_hw_params() call nau8810_set_pll() under
card->pcm_mutex without card->dapm_mutex, while snd_soc_dapm_put_volsw()
updates the "PLL" widget under card->dapm_mutex without card->pcm_mutex.
Because the freq_out =3D=3D 0 path leaves NAU8810_CLKM_PLL set, DAPM can
re-enable the PLL right after it is disabled and pll_param is zeroed:

CPU0                                CPU1
soc_pcm_close() [pcm_mutex]
  ... -> nau8810_set_pll(..., 0)
    clear NAU8810_PLL_EN
    pll_param->freq_in =3D 0
    pll_param->freq_out =3D 0
                                    snd_soc_dapm_put_volsw() [dapm_mutex]
                                      dapm_power_widgets()
                                        check_mclk_select_pll()
                                        set NAU8810_PLL_EN  <-- PLL back on

The same lack of serialization allows DAPM to re-enable NAU8810_PLL_EN
while nau8810_set_pll() is mid-update of NAU8810_REG_PLLN and
NAU8810_REG_PLLK1..3, or clear it right after nau8810_set_pll() enables
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210132317.3605=
139-1-mehmet.fide@gmail.com?part=3D2
