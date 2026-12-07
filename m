Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672366;
	b=XYi50suClxi/kWSqR5adp/btujqpGktvrul4m/OZ9e5Ov6mbBCcafG6AUYVMT3NDHUuJ
	 cIj1UvTsaa4yV2MTVo2pgY94MV6w+g+y5OBz9IltqTVODtTSVwtCVLMZPpq8hGpecWpkI
	 gwPLPIOGjohA5DXFsnSNVGaQmLGbxTY/xkyb55MK2Qdz060c2M+e2IlIhR58PQyBAjUwS
	 P+2EVm6Uinp92B3Tybpc42L42EYf5MSKTF9VtrrmHQ1OspLY6tmoIGOcQ7ImrQUWpthiR
	 DdLhPhrwp5oTJ/tXXhWuABxSiPfKkRXiFfQsSPPwizubBTCYP2vlCDiSco+YZKVaDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JQFe9C/gBPFOzCPnilxEW6YgQAvy9d10g/erKJWtytg=;
	b=RZoyR9gmNJLDMWUZXD5s23Age3i3XsvoGd0c4hKrPqe6tzz3yJfHNTQ2LM+Wivw8rr1V
	 cTdzcf5djv0fW3/49cRW9jl6B9QWcQ1lWSpqt/9QhbZyBgHWjUiSle+yG/YcgW5DYXxRX
	 C35+ZiCSs27rna/kTQjOuW3zbMvk+YFy/WcxaczWNih1maaor4WWQmJSg7QVTZ9gzdbVw
	 5nnZNfhP6qGfw5R6CqSrx5cKd1X7oREKAFhnm7WZqa8fk+0pm9CHwDUkcedHO0WGagDCN
	 I42gbOHMJeJlBiKmX0X4PJMDNzNYvF2A+cP/Qu/sFg24Y9pt+mX9s9OViJtEmvRfnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbTkirBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9F8606A31C;
	Mon,  7 Dec 2026 19:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbTkirBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865631F0093B;
	Mon,  7 Dec 2026 19:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672366;
	bh=JQFe9C/gBPFOzCPnilxEW6YgQAvy9d10g/erKJWtytg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VbTkirBXb6ZJhaY9EDLWWrhY5mubg7VHh8F/jkPQVplL/0EUglEXdyC7EYScyFnnS
	 QuVZviB8G9oENLL3YSr8n5AlHf51CEyU/4jN1+DZbFDrCbTVB2W+gpDEQmXREAg3HF
	 WDu4V8mpQiAqItVpERfqU/ihYJzpl/ZB0k3LieS/ii2jPNZWwlmoCFML+tHuZNiJNL
	 dN4FW4NiQrvl0Wdyfj3WFsalIRAFsNUcmXim8aa2gQWMMvsxSFgbdE+eGoj0rdYjjc
	 SBQ5Lgp/M3TkcicMPLf+7opVjCO0vANB2XDkPg13sUZqwgYA7lbmjud6vXlYzKaoj2
	 LHATfAz6NsaDA==
Message-ID: <sashiko-outbox-254908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/9] ASoC: qcom: lpass-va-macro: Add shikra
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-add_shikra_support-v9-4-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
 <20261207-add_shikra_support-v9-4-0de030b0b6d0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:39:26 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: qcom: FS counter enabled before bypass in
  va_clk_rsc_fs_gen_request()
- [Medium] ASoC: qcom: CDC_VA_ADPT_CTRL_EN_MASK is 7 bits instead of 6
  bits
- [Low] ASoC: qcom: unnecessary kmemdup() in va_macro_init_regmap()
  without ADPT
- [Low] ASoC: lpass-va-macro: va_macro_mclk_enable() relies on regcache
  internals
--

commit deb32a25800ca27064252194cbd7d6e742d9db74
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

ASoC: qcom: lpass-va-macro: Add shikra compatible

This commit adds qcom,shikra-lpass-va-macro support for LPASS codec v4.0,
including adaptive filter (ADPT) register defaults, FS counter bypass
handling, and a second regcache sync for the decimator input muxes on MCLK
enable.

> diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-v=
a-macro.c
> index eb8c07be92bb3..4d92efbc06176 100644
> --- a/sound/soc/codecs/lpass-va-macro.c
> +++ b/sound/soc/codecs/lpass-va-macro.c

[ ... ]

> @@ -155,7 +158,54 @@
>  #define CDC_VA_TX3_TX_PATH_SEC5			(0x05A4)
>  #define CDC_VA_TX3_TX_PATH_SEC6			(0x05A8)
> =20
> +/* LPASS codec v4.0 adaptive filter (ADPT) blocks */
> +#define CDC_VA_CDC_ADPT0_ADPT_CTRL		0x0800
> +#define CDC_VA_ADPT_CTRL_EN_MASK		GENMASK(6, 0)

[Severity: Medium]
As reported by Mark Brown on v6 [1], is CDC_VA_ADPT_CTRL_EN_MASK supposed to
be 6 bits wide rather than 7?  GENMASK(6, 0) is inclusive (0x7f), so
va_macro_enable_dec() clears bit 6 on power-up even though
va_4_0_adpt_defaults[] gives ADPT_CTRL a reset default of 0x51 with bit 6
set.  Should this be GENMASK(5, 0)?

[ ... ]

> @@ -514,6 +661,11 @@ static int va_clk_rsc_fs_gen_request(struct va_macro=
 *va, bool enable)
>  		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
>  				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
>  				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR);
> +
> +		if (va->fs_cnt_bypass)
> +			regmap_set_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
> +					CDC_VA_FS_CNT_BYPASS);
> +
>  		regmap_update_bits(regmap, CDC_VA_CLK_RST_CTRL_FS_CNT_CONTROL,
>  				   CDC_VA_FS_CONTROL_EN | CDC_VA_FS_COUNTER_CLR,
>  				   CDC_VA_FS_CONTROL_EN);

[Severity: Medium]
Should CDC_VA_FS_CNT_BYPASS be set before asserting CDC_VA_FS_CONTROL_EN?
The commit message notes that Shikra requires the FS counter to be bypassed
before it is enabled, and rx_macro_mclk_enable() in lpass-rx-macro.c sets
the bypass bit first.

As written, on the first enable from reset (0x00), hardware observes
CDC_VA_FS_CONTROL_EN go high before CDC_VA_FS_CNT_BYPASS is set.

> @@ -542,7 +694,13 @@ static int va_macro_mclk_enable(struct va_macro *va,=
 bool mclk_enable)
>  	if (mclk_enable) {
>  		va_clk_rsc_fs_gen_request(va, true);
>  		regcache_mark_dirty(regmap);
> -		regcache_sync_region(regmap, 0x0, VA_MAX_OFFSET);
> +		regcache_sync_region(regmap, 0x0, regmap_get_max_register(regmap));
> +		/*
> +		 * Sync the decimator input muxes again to restore registers
> +		 * skipped by no_sync_defaults when they hold reset values.
> +		 */
> +		regcache_sync_region(regmap, CDC_VA_INP_MUX_ADC_MUX0_CFG0,
> +				     CDC_VA_INP_MUX_ADC_MUX3_CFG1);
>  	} else {
>  		va_clk_rsc_fs_gen_request(va, false);
>  	}

[Severity: Low]
Does this second regcache_sync_region() rely on undocumented regmap
internals?  It depends on the first call clearing private
map->no_sync_defaults while leaving map->cache_dirty set, so switching to
regcache_sync() (as the other LPASS macro drivers do) or changing
regcache_sync_region() would silently stop restoring default-valued mux
registers.

If these muxes must be written even when holding 0x00, omitting them from
va_defaults[] or writing their cached values explicitly with public regmap
APIs would avoid relying on internal regmap state.  Also, since this applies
to every VA macro platform rather than just shikra, it would be cleaner in
its own commit.

[ ... ]

> @@ -1573,6 +1757,42 @@ static int va_macro_set_lpass_codec_version(struct=
 va_macro *va)
>  	return 0;
>  }
> =20
> +/*
> + * The v4.0 codec adds the adaptive filter block, which extends the regi=
ster
> + * range and comes with its own defaults. Merge them into a copy of the =
base
> + * config instead of keeping a second static config around.
> + */
> +static struct regmap *va_macro_init_regmap(struct device *dev, void __io=
mem *base,
> +					   const struct va_macro_data *data)
> +{
> +	struct regmap_config *reg_config __free(kfree) =3D
> +		kmemdup(&va_regmap_config, sizeof(*reg_config), GFP_KERNEL);
> +
> +	if (!reg_config)
> +		return ERR_PTR(-ENOMEM);
> +
> +	if (!data->has_adpt)
> +		return devm_regmap_init_mmio(dev, base, reg_config);

[Severity: Low]
Can the !data->has_adpt check happen before kmemdup() so non-ADPT platforms
pass &va_regmap_config directly to devm_regmap_init_mmio()?  As written,
every non-ADPT platform allocates and immediately frees an unmodified copy
of va_regmap_config.

As a minor commit message note, lpass-tx-macro still uses a static
tx_defaults table at this point in the series; lpass-wsa-macro is the
existing sibling alongside lpass-rx-macro that merges version-specific
defaults.

[1] https://lore.kernel.org/r/179436005594.790675.8837636459182556844.b4-re=
view@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-add_shikra=
_support-v9-0-0de030b0b6d0@oss.qualcomm.com?part=3D4
