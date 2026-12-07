Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671080;
	b=X/Y1twBrjqDYNRaSF0aA7HYS2CfiNijxqw/+gKpKRR5IE+ilIJaUKW3aggIsV6k7vlft
	 Ch41sAlhgNiH/uni+yEF/TsVAirO5rL5XsXQwAE71uwav3CmoRzCd+4ZJppEkxSx/YkYT
	 3XhWB45AzusVeHh/6PZx7EAYIj7bpRp8EckhjszvLXbzP8dXLZyUIavsffpaFJXXloC2O
	 oEQoRB8UhehdvLpArmJ3LHHy3Qy7tjmGnonkxVTFancxZQY6IJQOnfYywa/77Mdg8ZpKD
	 8wzfPkj602IjDE+vGvrLKzqH+162WUW4zcX3l+fz/duKchDAuanSch2EPPgDgyvrEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rjJrNZOtgvOwhlHcIsmXOJz2E5gsT1NapKWe7OZvMSg=;
	b=cB7vk7Wsn0mRESwsJXjC5Wlm8RlCR7fsusJSEf0Q9+9dAymHPjJngViBBiyVfh7kKjIt
	 CilEyGiZrYOmMVyWERCV6XbnYHi80RTx04RL9z8GOO2OjmdO6xi3VPxXNy/4oEoaYYfgQ
	 qp0y0pRFMmVJf+dnESR7J4DRUW5yeD7gDJATaiOtTFGmkhjH09VZTzrPyFdA9Chpll//K
	 Fi8qLtlpDem2tft5we4xUiHjS159K/Wn2a0HVUzU8U1JJvF1hWnEoNK7mP4zK8ZF5aQun
	 ssE4F4BebMMlw+eJ5ZA15EDJp9vSYxOJoaOsSnxf1XAAFyj2tKzj25hyu/Rtanm04nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnxoxh2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5F5606A31D;
	Mon,  7 Dec 2026 19:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnxoxh2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894691F00936;
	Mon,  7 Dec 2026 19:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671079;
	bh=rjJrNZOtgvOwhlHcIsmXOJz2E5gsT1NapKWe7OZvMSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bnxoxh2x/UGB+9SkuQStqLxo91x+PvW2Z2Mfs+8itOa6iAfGhph+acMo4QjuENoRz
	 FWlukahbztRgdEGrFEV9GZF8Y0e6Bv41vsCQdOgShBgh6+Q45KV3kbGWLotiWry5nj
	 JNEQkOYhqDy8CpfL7zlYiybHO+l0rYKrU3Qnn7/ozkOknf7nXlO6mP+sR9uDD+5Qoj
	 MZ4OGotiIr/YGhY5vk5IM2FZ9ltHz0zHNmfE3cU29ew1FwZnLzRC63gP6efJFBEufY
	 PPQL0rKqeF5uyMR3292nYg3CirvkDlQ8VKmZN6HuYeeccxefdE1tKfJWbInRmLsfZP
	 60esqAJAzbavg==
Message-ID: <sashiko-outbox-254859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/9] ASoC: qcom: lpass-rx-macro: Add shikra
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-add_shikra_support-v9-3-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
 <20261207-add_shikra_support-v9-3-0de030b0b6d0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:17:59 +0000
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
- [Medium] ASoC: qcom: rx_macro_mclk_enable() never clears cached
  FS_CNT_BYPASS bit
--

commit ec88814b66ca4ff757c12b2fe201e33c5f8c394c
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

ASoC: qcom: lpass-rx-macro: Add shikra compatible

This commit adds Shikra RX macro compatible support using the LPASS
codec v4.0 flow and sets the FS counter bypass bit during MCLK enable.

> diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpa=
ss-macro-common.h
> index 573b2145e1c49..77933eb8c4d59 100644
> --- a/sound/soc/codecs/lpass-macro-common.h
> +++ b/sound/soc/codecs/lpass-macro-common.h
> @@ -10,6 +10,8 @@
>  #define LPASS_MACRO_FLAG_HAS_NPL_CLOCK		BIT(0)
>  /* The soundwire block should be internally reset at probe */
>  #define LPASS_MACRO_FLAG_RESET_SWR		BIT(1)
> +/* FS counter control bit[7] must be toggled*/
> +#define LPASS_MACRO_FLAG_BYPASS_FS_CONTROL	BIT(2)

[ ... ]

> diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-r=
x-macro.c
> index 9f3186743417a..cdfa87eac1b5e 100644
> --- a/sound/soc/codecs/lpass-rx-macro.c
> +++ b/sound/soc/codecs/lpass-rx-macro.c

[ ... ]

> @@ -2092,6 +2095,11 @@ static int rx_macro_mclk_enable(struct rx_macro *r=
x, bool mclk_enable)
>  					   CDC_RX_CLK_MCLK2_ENABLE);
>  			regmap_update_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
>  					   CDC_RX_FS_MCLK_CNT_CLR_MASK, 0x00);
> +
> +			if (rx->fs_cnt_bypass)
> +				regmap_set_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
> +						CDC_RX_FS_CNT_BYPASS);
> +
>  			regmap_update_bits(regmap, CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL,
>  					   CDC_RX_FS_MCLK_CNT_EN_MASK,
>  					   CDC_RX_FS_MCLK_CNT_ENABLE);

[Severity: Medium]
Should CDC_RX_FS_CNT_BYPASS be cleared on MCLK disable or force-written
on each MCLK enable?

The comment on LPASS_MACRO_FLAG_BYPASS_FS_CONTROL states that bit 7 must
be toggled, yet rx_macro_mclk_enable() never clears CDC_RX_FS_CNT_BYPASS
when disabling MCLK.

CDC_RX_CLK_RST_CTRL_FS_CNT_CONTROL is cached under REGCACHE_MAPLE and is
not marked volatile in rx_is_volatile_register(), so bit 7 stays latched
as 1 in the regcache after the first enable.

Because regmap_set_bits() elides the bus write when the cached bit is
already set, subsequent MCLK enable cycles skip writing
CDC_RX_FS_CNT_BYPASS to hardware, which could break playback on Shikra if
hardware expects a toggle or self-clears the bit.

Either clear CDC_RX_FS_CNT_BYPASS on MCLK disable (or use
regmap_write_bits() / mark the register volatile if self-clearing), or
update the header comment if bit 7 is a static bypass enable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-add_shikra=
_support-v9-0-0de030b0b6d0@oss.qualcomm.com?part=3D3
