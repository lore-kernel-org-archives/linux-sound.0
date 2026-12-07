Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673321;
	b=pNpbJGGSqDA9xwkhCjBp52boqdwPnPk3VSGrkp/eEyjB6d4hGnsEAUCYtfTUVK7j1iZd
	 cK0Wrlhp4o5UiEsTckzwX6n0HBamkV7lVvMxzhcENX2IBN8kKFDhoDRJHhC8QAw8mNPit
	 Dxv82+TQMhsbYW+G6LYTpjGWCSo10awrL2KgC5s1g8wDNpwZlN26cNl0I0AENy5EVksQX
	 cF/DUgsKTFEEA004thMnmjEkNq140NklB+gNd5+FWQmcnxKxHdlyu5qwc4c+nON+CMY/m
	 6UCZthK24PifVCVTBXHqmGgNFRzOuCxOffVIUOpjKz2QkjN+kYl7JS8Ko2sqUFZdp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hxUGzZ8H2Lo3StwQwshS0gFRgTTK9ZkS1GENskvVzmc=;
	b=JISwjRoipy0cDZLHOMwnyhb47c6PkwNDokK0OXD/yhxfYS5y9lSylO8cc1CTZO5M4GlB
	 7o/XtBb+z4H0aLCDyYZgkYuGEJ+qc+DVCDeDx0hJrKCD3brmQH2kXM6kDV+SgLzNZkzIv
	 3IEhOaQpEaKa3KuYI6uSHyOqYmvJN0w8xDk/OCs/x7AKv+69c73tfi9wM6k7cARAE8PZy
	 jcgNZthwcAbYv36M02l/T/CZgE2f40aWRau1WSheViQUYtmhxOex5cEMsfex4uYmsmvVE
	 UdYkVFRfZWvyIbxFAE7OuK3SYYSx/Id1ITpaSfO9tNKlp+wEt3/L2lWWsxRADP7NwhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fsxa/jOU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5AE606A31C;
	Mon,  7 Dec 2026 19:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsxa/jOU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58CB51F00936;
	Mon,  7 Dec 2026 19:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673321;
	bh=hxUGzZ8H2Lo3StwQwshS0gFRgTTK9ZkS1GENskvVzmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsxa/jOUfK7RHYPY1nhrMjG97ypuAgDCTBH+ykfmia8ZMtHOAT9k1GcJ3Y2AEkp7m
	 n89GX1kYTC/neU6PPUkLT3KBYZnxyLuBoy1yTyD+8gkVNp6mFYF15L3hT7zWz/UV9Q
	 ZLashMap5sBPS1xbO9gGg6/mbGKAns+FucoqtVYmXTQLr1ZTL9hFt3/Gpc7B7YxusO
	 RUs7VDc1/RLw6czzLS47+2rdQBipHx7cPFsspibBPJg9giW8OcaZnWkH6VnkYzW4Yp
	 d9lfLWgngEfUIX3NSAWyFKAU4EkxLn6Q/Nuq0BBg1/aKW82+Wbb7zZS84V4fc3JZG4
	 rlQtFMyvK+lZA==
Message-ID: <sashiko-outbox-254947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-add_shikra_support-v9-5-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
 <20261207-add_shikra_support-v9-5-0de030b0b6d0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:55:20 +0000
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
- [Medium] ASoC: qcom: lpass-va-macro: regcache sync skips ADC_DMIC_SEL
  reset to default
--

commit 722ac2a5d6ce0e7d5388a69e6829058d3c11d4a8
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

ASoC: qcom: lpass-va-macro: Add SoundWire microphone support

This commit adds SoundWire microphone (SMIC) mux controls and DAPM routes
for the VA decimators, updates ADC_DMIC_SEL from the mux put callbacks and
decimator enable path, and skips the DMIC HPF zero gate for SMIC sources.

> diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-v=
a-macro.c
> index 4d92efbc06176..75944b5c1e95e 100644
> --- a/sound/soc/codecs/lpass-va-macro.c
> +++ b/sound/soc/codecs/lpass-va-macro.c

[ ... ]

> @@ -965,6 +1065,18 @@ static int va_macro_enable_dec(struct snd_soc_dapm_=
widget *w,
> =20
>  	switch (event) {
>  	case SND_SOC_DAPM_PRE_PMU:
> +		/*
> +		 * ADC_DMIC_SEL is shared by the DMIC and the SoundWire mic
> +		 * mux, so its value depends on the order in which userspace
> +		 * restores the two controls. Program it from the resolved
> +		 * mux state of this decimator, which is what selects the
> +		 * input domain.
> +		 */
> +		snd_soc_component_update_bits(comp, dec_cfg_reg,
> +					      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
> +					      is_amic_enabled(comp, decimator) ?
> +					      CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
> +					      CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
>  		snd_soc_component_update_bits(comp,
>  			dec_cfg_reg, CDC_VA_ADC_MODE_MASK,
>  			va->dec_mode[decimator] << CDC_VA_ADC_MODE_SHIFT);
> @@ -979,9 +1091,15 @@ static int va_macro_enable_dec(struct snd_soc_dapm_=
widget *w,
>  		snd_soc_component_update_bits(comp, tx_vol_ctl_reg,
>  					      CDC_VA_TX_PATH_CLK_EN_MASK,
>  					      CDC_VA_TX_PATH_CLK_EN);
> -		snd_soc_component_update_bits(comp, hpf_gate_reg,
> -					      CDC_VA_TX_HPF_ZERO_GATE_MASK,
> -					      CDC_VA_TX_HPF_ZERO_GATE);
> +		/*
> +		 * Only the HPF zero gate assertion is specific to the DMIC
> +		 * path; the cutoff programming and the gate release below
> +		 * apply to both input domains.
> +		 */
> +		if (!is_amic_enabled(comp, decimator))
> +			snd_soc_component_update_bits(comp, hpf_gate_reg,
> +						      CDC_VA_TX_HPF_ZERO_GATE_MASK,
> +						      CDC_VA_TX_HPF_ZERO_GATE);

[Severity: Medium]
Can CDC_VA_TXn_TX_PATH_CFG0 in hardware stay stuck with ADC_DMIC_SEL set
to DMIC when switching to SWR_MIC while runtime suspended?

va_defaults[] initializes CDC_VA_TXn_TX_PATH_CFG0 to 0x10 (ADC_DMIC_SEL
cleared and HPF cutoff 0).  If a DMIC mux write programs 0x90 while
runtime active, the macro autosuspends (keeping register contents and
calling regcache_mark_dirty(), which sets no_sync_defaults), and userspace
then switches VA DECn MUX to SWR_MIC while suspended,
va_macro_put_dec_mux() clears BIT(7) in regcache back to 0x10.

On capture start, both va_macro_runtime_resume() and
va_macro_mclk_enable() sync the cache with no_sync_defaults set, so
regcache_reg_needs_sync() skips CDC_VA_TXn_TX_PATH_CFG0 because cached
0x10 matches its default.  The second regcache_sync_region() in
va_macro_mclk_enable() only re-syncs CDC_VA_INP_MUX_ADC_MUX0_CFG0 through
CDC_VA_INP_MUX_ADC_MUX3_CFG1.  Here in SND_SOC_DAPM_PRE_PMU,
snd_soc_component_update_bits() reads 0x10 from cache, sees no change, and
elides the MMIO write.

SND_SOC_DAPM_POST_PMU then enables CDC_VA_TX_PATH_CLK_EN while hardware
still holds 0x90 (DMIC domain) and skips the DMIC HPF zero gate for about
1 ms until the HPF cutoff update (0x10 -> 0x50) flushes the register.
Syncing CDC_VA_TX0..3_TX_PATH_CFG0 in va_macro_mclk_enable() alongside the
input muxes would ensure ADC_DMIC_SEL is written back to hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-add_shikra=
_support-v9-0-0de030b0b6d0@oss.qualcomm.com?part=3D5
