Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674870;
	b=Be39SuOnKWoG1Zd4dj2XX/gmK/ZVI7pqCDrsLA1qU5T33YYABfBQ2y9o1VZ9sOIsZs5t
	 lnuILG05HMm99hBPiiRYi76w16bq7r40QGF/jLzd3dEPmqEXUDAm+hb6mi2x1PSLn4akI
	 rQoopXO9trGZstJRz03SvcLndKG+uim9DT5GN9NS9wTAxvRbYVlGj6ywUVhYgEVdJ66rh
	 Mo64UrjO1O0lkZVA99FaqOKgXKDKFm3cWkXsn8+Hu/jc7eyz+YD4P9PykMngGFIYIIllU
	 7L+VUaTDy0yz5Cs/fBlrFU2oGuIMJy3x38/LJvDUQj18vd6wZvLu8deAkl8RaWDUGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qV6Eqh+hL8k9bQEIk28rtUio9WO5by7KAi5jVL4irzA=;
	b=25seSyRUFztiVWP55q93xLLmFGC9/Mh5wQ7TIDo4qeAw9FWbJLjBjthn/FgyIpBebDN3
	 RMlgphbpsDfRJql9nKAgZWOnO1M7HuwgKbqiC6PCdVI40lfjVqPAf/5uZuRHr0QlKdV+v
	 ZE59CA9nEQLL1mItTy8YrZh2APIguYWtpvSO6wJbuw6xyTIH1ch5mYnY+HoSE6rTI5MOw
	 jfeMRqXFynEo9NJvNByphpOq3At8QcZLgQIDGe6aEe+DvwQRPKXLCOUENDjV5bW7SIInd
	 FlrMGbbnAdmmT4IIi0vTZ8hgeFBOR1yaEfwmLU9tfvNKb1CMYGA5WIX8xtiPexezg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF97OWfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00AA606A31C;
	Mon,  7 Dec 2026 20:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF97OWfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305BB1F00936;
	Mon,  7 Dec 2026 20:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674870;
	bh=qV6Eqh+hL8k9bQEIk28rtUio9WO5by7KAi5jVL4irzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nF97OWfEjpwqPjH5XNYYC2DPZxetNfy6SEFwuRcb286Sg5NJohii9XQtSZCgqy6Ib
	 nGkUOZnCaXC/Ovi1ZHaGVKoms1MAHx6YUpbpeA62N8xMHsEZurKUt1D3fUJb+pT/cD
	 Q3XGokdQJJjt57NfvWUshPktRodOJaI2hnzpTaQQATlUuoLCzqNQJB3qDkbPMxlUWl
	 1JpSvoPpCEf1lM00V41rhxD5VPpf44J652ipv6UYyzB6R+eWldbbM/7my/fdL3HZdr
	 YARFuL9Uzcq7xj6uxNA/X/KSWMvPrX16/jeiTlDwJaonvDn3Y9ePH0zhfTEvWD5+3W
	 t82xIoj9oG4Ww==
Message-ID: <sashiko-outbox-255003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 8/9] ASoC: qcom: lpass-tx-macro: Add support for Hawi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-add_shikra_support-v9-8-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
 <20261207-add_shikra_support-v9-8-0de030b0b6d0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:21:09 +0000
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
- [Medium] ASoC: qcom: lpass-tx-macro: wrong CDC_ADPT0_ADPT_CTRL default
  skips sync
- [Medium] ASoC: qcom: lpass-tx-macro: missing DAPM routes for
  RX_SWR_MIC on v15
- [Medium] ASoC: qcom: lpass-tx-macro: bitwise SWR_MIC check matches
  RX_SWR_MIC
- [Low] ASoC: qcom: lpass-tx-macro: inaccurate REGCACHE_MAPLE and lpr
  clk log
--

commit 0f670805b7a659409bcb7b7a3c782af010bc3ba5
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

ASoC: qcom: lpass-tx-macro: Add support for Hawi

This commit adds support for the Hawi LPASS TX macro (Bolero v4.0),
extending the register layout and defaults, adding an optional lpr clock,
and registering v4.0-specific decimator, SMIC, WSA, and port-select DAPM
widgets and routes.

> Add the v4.0 register defaults and extend the regmap accessors and
> maximum register offset only for the v4.0 match data. Use REGCACHE_MAPLE
> for the TX macro regmap since the register defaults are sparse and the
> v4.0 layout extends the register range.

[Severity: Low]
This isn't a bug, but tx_regmap_config already uses REGCACHE_MAPLE since
commit 8ed9306885eb ("ASoC: codecs: lpass-tx-macro: switch cache to
REGCACHE_MAPLE"), so this patch does not change cache_type.

Conversely, the patch adds optional lpr clock handling in tx_macro_probe(),
tx_macro_enable_clocks(), and tx_macro_disable_clocks(), which is not
mentioned in the commit message.

> diff --git a/sound/soc/codecs/lpass-tx-macro.c b/sound/soc/codecs/lpass-t=
x-macro.c
> index 45dd079683b05..313b783de995a 100644
> --- a/sound/soc/codecs/lpass-tx-macro.c
> +++ b/sound/soc/codecs/lpass-tx-macro.c

[ ... ]

> @@ -480,6 +511,26 @@ static struct reg_default tx_defaults[] =3D {
>  	{ CDC_TX7_TX_PATH_SEC6, 0x00},
>  };
> =20
> +static const struct reg_default tx_4_0_defaults[] =3D {

[ ... ]

> +	{ CDC_ADPT0_ADPT_CTRL, 0x00},
> +};

[Severity: Medium]
Should CDC_ADPT0_ADPT_CTRL have a non-zero default in tx_4_0_defaults[]?

tx_macro_enable_dec() writes 0 to CDC_ADPT0_ADPT_CTRL to disable the ADPT
block and nothing else writes a non-zero value, indicating the hardware
reset value is non-zero (in sound/soc/codecs/lpass-va-macro.c,
CDC_VA_CDC_ADPT0_ADPT_CTRL at offset 0x0800 defaults to 0x51).

Both tx_macro_runtime_suspend() and tx_macro_mclk_enable() call
regcache_mark_dirty(), which sets no_sync_defaults.  When regcache_sync()
runs, regcache_reg_needs_sync() skips registers matching reg_defaults, so 0
is not written back after reset and the ADPT block stays enabled.

[ ... ]

> @@ -2073,6 +2155,418 @@ static const struct snd_soc_dapm_route tx_audio_m=
ap_v9_2[] =3D {
>  	{"TX SMIC MUX7", "SWR_MIC11", "TX SWR_INPUT11"},
>  };
> =20
> +static const char * const adc_mux_text_v9_3[] =3D {
> +	"MSM_DMIC", "SWR_MIC", "ANC_FB_TUNE1", "RX_SWR_MIC"
> +};

[Severity: Medium]
Does adding RX_SWR_MIC at index 3 (0b11) break the bitwise SWR_MIC checks
in is_amic_enabled() and tx_macro_enable_dec()?

Both functions test (snd_soc_component_read(component, adc_mux_reg) &
SWR_MIC), where SWR_MIC is 1.  Since (3 & 1) is non-zero, RX_SWR_MIC is
treated as SWR_MIC, applying AMIC HPF/unmute handling in is_amic_enabled()
and reading the unrelated SMIC mux in tx_macro_enable_dec().

Masking the 2-bit mux field (GENMASK(1, 0)) and comparing for equality
against SWR_MIC would avoid this.

[ ... ]

> +static const struct snd_soc_dapm_route tx_audio_map_v15[] =3D {
> +	/* DEC0 */
> +	{"TX DEC0 MUX", "SWR_MIC", "TX SMIC MUX0"},

[Severity: Medium]
Are DAPM routes missing for the new RX_SWR_MIC option on TX DEC0 MUX
through TX DEC7 MUX?

tx_audio_map_v15[] only routes SWR_MIC to TX SMIC MUXn and tx_audio_map[]
only routes MSM_DMIC.  When RX_SWR_MIC is selected,
dapm_generic_check_power() sees no connected input endpoint, so TX DECn MUX
never powers up and tx_macro_enable_dec() never runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-add_shikra=
_support-v9-0-0de030b0b6d0@oss.qualcomm.com?part=3D8
