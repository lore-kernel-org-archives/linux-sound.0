Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987018;
	b=Mljt16RJIOGr0BBsVp+84SaYlQsQ8zX/vGW22K8P1BBvmxIfdHARVzSpRoIKNMp/Zm6y
	 3K/mfkEonT/YLXQFKSc2RJV1ybBQQ7ZLLHiNEyR1pdE5SwA9CWzmZVwjuYriBCqYCO2aI
	 JUhu08OcWVF1gbhCm811C/XWcZ5M9BabXhnq5y3DALZ6C7tQmEdFgvwII3YFNHIN2jjid
	 eua98IfHmhgGAPsk1QvLPkCEXOaNmZt6s8H+i9+46y1R0fXJbUZ7/sWFPA/XWhh7HHnD6
	 tVWVpjNbYr6rRr9ypF17ONOhAMg9RwRYvsO8Fwf7VRLosvxEQ4EcBew9KjgRYt41U6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Yqy8UPZgbo+2WatxW87ZpI8kmHJC++YMjIsZh06ZB0=;
	b=Q5mkLimH+yVGTrq2n7nq5Xe6u6ThsmQ9U9mGsZ4BykdPBaZsPdppbzRWBY64A8jUu8Zb
	 J4omhLduxiZdkQfFSf5eUKwIJeBQU2zL0XUdm8mxcusltdwGsphF2ltKks7Qqg/jnaszd
	 6RHUr2ECGkdRBIvTWf26FqtLImOFTRgMLPZqKectsH8APDX747T+HtHlU3uel4csMcef1
	 ucr1+9RycQNoKJMvcw61fKoU7H4jlIR5TlE3RRVCWK3tLlG03OxAW5T1cO7JkVUTF1sKB
	 Ix1j/+1zyoRCGEATqH1UXcm6S5CTP9qrBdeUCzXn2YqU3TpPDCs6+bPYATypuTNwjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOb3AmvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F947606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOb3AmvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29B11F0092B;
	Fri, 11 Dec 2026 11:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987017;
	bh=+Yqy8UPZgbo+2WatxW87ZpI8kmHJC++YMjIsZh06ZB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOb3AmvHfPcRhP0YgoO8ghJxuOLkjR1imBOXHoG2uPNpCeqwKIHX5zBPz6kij4mbv
	 BZWh46duLkF80wqedcO1LyQovJ/5LFvtWOcZ4R5ePERNS/C/7VGsbJiekdDYxhotbX
	 +U2oJ465YLw7BVXFJ0WrDOyohU3mxgpN6wRWthFweWsUtOyhIl4Mnx2kPL+OUWte87
	 qhpj3UXtd+tDYtlReQsliCipIxK3MVsCbxXJZnwUtrXN1B9yTkNwG3Xt+1CEOVz6+V
	 T72cIf9+Qog/lOj71phld55UHtB1gLLNVCvzySCV60U6s2s7I7TsE10+NIrSFQMwZK
	 SdJma/J6EmEog==
Message-ID: <sashiko-outbox-263205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/15] ASoC: mediatek: mt8901: add register definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-6-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-6-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:03:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: mediatek: mt8901: wrong 0xFF multiplier in GASRC TH_LOW
  macro
- [Low] ASoC: mediatek: mt8901: wrong 4-bit mask for APLL tuner
  UPPER_BOUND field
- [Low] ASoC: mediatek: mt8901: UL_ENABLE_INT_ODD_RFT misplaced and
  misspelled
--

commit 1172c741ef514a636509d458a43f360c10c7a396
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: mt8901: add register definitions

This commit adds the AFE register offsets and bit field definitions for
the MediaTek MT8901 SoC in sound/soc/mediatek/mt8901/mt8901-reg.h.

> diff --git a/sound/soc/mediatek/mt8901/mt8901-reg.h b/sound/soc/mediatek/=
mt8901/mt8901-reg.h
> new file mode 100644
> index 0000000000000..4dcec1bfff229
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8901/mt8901-reg.h

[ ... ]

> +/* AFE_APLLx_TUNER_CFG */
> +#define AUDIO_APLL_TUNER_CFG_ON                    BIT(0)
> +#define AUDIO_APLL_TUNER_CFG_XTAL_SEL_SET(x)       (((x) & 0x3) << 1)
> +#define AUDIO_APLL_TUNER_CFG_XTAL_SEL_MASK         (0x3UL << 1)
> +#define AUDIO_APLL_TUNER_CFG_APLL_DIV_SET(x)       (((x) & 0xf) << 4)
> +#define AUDIO_APLL_TUNER_CFG_APLL_DIV_MASK         (0xfUL << 4)
> +#define AUDIO_APLL_TUNER_CFG_UPPER_BOUND_SET(x)    (((x) & 0xf) << 8)
> +#define AUDIO_APLL_TUNER_CFG_UPPER_BOUND_MASK      (0xfUL << 8)

[Severity: Low]
Should AUDIO_APLL_TUNER_CFG_UPPER_BOUND_SET() and
AUDIO_APLL_TUNER_CFG_UPPER_BOUND_MASK use 0xff instead of 0xf?

Sibling MediaTek AFE headers sharing this register layout (such as
mt8189-reg.h and mt8196-reg.h) define UPPER_BOUND as an 8-bit field at
bits 15:8.  Masking only 4 bits would leave bits 15:12 untouched on
regmap_update_bits() and truncate values of 16 or above.

[ ... ]

> +/* AFE_GASRCx_NEW_CON13 */
> +#define GASRC_CON13_FREQ_CALI_AUTORST_TH_HIGH_MASK      GENMASK(23, 0)
> +#define GASRC_CON13_FREQ_CALI_AUTORST_TH_HIGH(x)        (((x) * 0x11) >>=
 4)
> +
> +/* AFE_GASRCx_NEW_CON14 */
> +#define GASRC_CON14_FREQ_CALI_AUTORST_TH_LOW_MASK       GENMASK(23, 0)
> +#define GASRC_CON14_FREQ_CALI_AUTORST_TH_LOW(x)         (((x) * 0xFF) >>=
 4)

[Severity: Medium]
Should GASRC_CON14_FREQ_CALI_AUTORST_TH_LOW() multiply by 0xF instead of
0xFF?

With 0xFF this evaluates to (255/16) * x rather than (15/16) * x, which
is roughly 15 times larger than GASRC_CON13_FREQ_CALI_AUTORST_TH_HIGH(x)
((17/16) * x).  That inverts the auto-reset threshold window so frequency
calibration auto-reset triggers spuriously, and overflows the 24-bit
register field for x >=3D 0x101011.

[ ... ]

> +/* AFE VULx_CON0 */

[ ... ]

> +#define VUL_HD_MODE_SFT			0
> +#define VUL_HD_MODE_MASK		0x3
> +#define UL_MINLEN_SFT			20
> +#define UL_MINLEN_MASK			0x3
> +#define UL_MAXLEN_SFT			16
> +#define UL_MAXLEN_MASK			0x3
> +#define UL_ENABLE_INT_ODD_RFT		0
> +
> +/* AFE VUL_CMx_CON0 */

[Severity: Low]
Does UL_ENABLE_INT_ODD_RFT belong under AFE VUL_CMx_CON0 rather than AFE
VULx_CON0, and is the _RFT suffix a typo for _SFT?

Bit 0 of AFE_VULx_CON0 is already VUL_HD_MODE_SFT (bits 1:0), whereas
INT_ODD_FLAG at bit 0 belongs to AFE_VUL_CMx_CON0 (matching sibling
mt8196-reg.h).  Moving it under AFE VUL_CMx_CON0 with a _SFT suffix, or
dropping it if unused, would avoid the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D5
