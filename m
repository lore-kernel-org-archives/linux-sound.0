Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439072;
	b=GwQBnIYzGVaiRV3i9hY++LMofq89LoBk6/3CnY6kLXU87hyJESBhOCSJG9O/NEdEmVp+
	 31gXGAwVy7C7+uXA5sl0r32i5IChAlybSCFhhXH933zM9K1WHOFTcgPr4IXCkBtcQaeKj
	 8ZN/SOctve6Rz0d59WyEk8mn2MIbqbmCwZ+BgjeKOkkg4hFTvDVTZezfJZnC1DTbC6Go7
	 KUNPwnBHbLa+Hq722lcE4+t89eI1f4hAvoxx/w+TM0TvZu9uYGrOWG1amlWD5VU12f8mA
	 YUx/s795gpu+6ixcmA+0KptvI+y5uKNoV+JEcnORFoTbEnhLIhOSH15oZOnws+ijU1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
	b=ivsj5wdW6GDprM2kIYmCzmriTvmFzqVF+cXrL1mys4fkFte1PAZvmOXrM1PNJvlStFcs
	 A6m+ee0dtCyzsHcPaj4bMdHSnRx2Gaegt2bVqZFweNMjefyFXtavH7ZCbrjcod6xot4Uq
	 m5Mn05SwaVwiPQ/TxPheBmQCEdhWH7FtcyPtZGtxC927Wqqr2N90d7CfaXvFLhiDx7q6V
	 RzXhLbALNx6LhmbrRhWuXNEYbXbdcleOeLqJGxZyzF1Bne/hSd0OcS6cGNOh1ETc2WOaa
	 OEanBw7gpLMDBmABTTIfmug29AA9U6G3IEU0LGQ4g3OFaz6VswIDc+BVu5qH9JiQdpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3701A606A332
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3701A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5604006459aso7190431cf.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:37:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=M8ANumzEOJZZU5Wd4hiDQlbaD8LKzypX8Bvbr2fZcOVZLKw3F291aGO5dBTSxQXa/b
         NBkiWkWOxA57puSmyj/GjwnCjX4oNojZWNPl9X8VepWusJpWE14DAurmtb1u/LNyvphw
         sr5z/GYkGDI/9CsohUF2f8TGFUqeZhdMnudagURWAU0QIFab5+1hmUUzkZmVPnT6TH85
         +uphE1350/vnvLn22GB8M3lSILfKgXHcZS56q5IuYfPptMF8xz5UouAfRl1RI7y+2PD/
         um+gXTz2+zCpDyiQtM9mlXu7U47YUYphwWhsaBExQdKpcka09GwZS5b8zAo0ZFhpVD+j
         VnTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=5kHI8HKl44XSZmZYNomV2kyTdPUyR0iDmz1cwmzXnLE=;
        b=Oc06cSwvMkHrvisto9SyZDRpSJkOGoS8q5uKSGHEtI/s8n+nOlL9BJ3+0TmvLWIO2h
         oeYr1Yr63qRLo+FKlNCxLiKVsw/vxnZyCDxzgEpoeJctPyDYu3rriNILCijy6txRUX+/
         pjyRR3/qmVL00N8ugqjX+LllRYCItNOUXRRagEf/+0/g9qiRVedi0Y2dlFVH5T/K965X
         JtZ2M2xpJGR3ijorgNP2UQ+zG3ribMK3FFib0ybdNLWD0nHDn+JpJEcebsGRl+HxhL5T
         Vcgn2jLV84D/RYWyUpXsvPp2POCa1YlQ6r/7RfvG1h2FZEJryaWN9MNsJjUaUmDr/ON0
         ADXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=JeXhzd58dMidR4VMZtdPgz3OoHx9+Pd/m2UZLrjxZd/u5PtpHBQLc+Bcji8tlMu7gn
         7OEHZJYPkQ4rlmEDZYdZoruoKjJasM/SQJCsj/HaSZA49Lxo3dGujhvfYjJBwew6HEJk
         1p5hrLrXEmLrOT2uddkaOzpAiDhVy+zSugQVtrYzH+E0iir3j74TWIGHMa8V8mOxMBoS
         6qRQnavJollfB1jNKiX2AE8/dw2BGGeH0r9ivWuM7ubWakiQ513+la/j1Gv95vOCjt6A
         ERMOTGT258e/r1USR9m+WqbOmbEoUpAIiBGPH8qFAxp0rO4DeTvuyEESWoQ8heJDICH/
         Ebnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=0hSIsLpI+CSRlwb7xHZH3L3ewz1lI55qHwtN5y9DXizJf2FohQ3id/fOMtbzz3CtDb
         GdmGoFB0bBi7lvOJFxUquJ5RtfnL8FushBlK75knnkZNSuyc7W/h+NsGXGuvM0dRhAOU
         kn7KRyX+39CI2LoMtP0cA0wbEj8BEFiMOs3WxLaqs8hjaTxIL73b5QwiUZFMGDUGTIDJ
         sibJo5123lMb+L+JUcq4OxkrpLfeadXekgm8Oy2dy+vLxn5iNPlbjU7jSrhkJ0ZnSmnV
         5tQCfglRJEZR3ptT8VRSEV0UxSelwyvi5yMv5yKvcic7F3M3Qocc8FiIIdpD2HPOc8C6
         DfzA==
X-Forwarded-Encrypted: i=1; AL+hErHkpLcYD4ye09ap0f4urgfHrLMIdkXwsKAlrMIPR7bPPrg/X+SD/KyAlWPHE33M48KMMutWAwVsPYM11Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5MbELdH7MlegrRF2VsYopb0AaMrUKupTg2bMqbDSl+wInKVSw
	OkdZqLTjTLZPutxUFcr4wJKCaSeH2D7FDkxgcmLaHJkMgygNDRfNV4QlVWKdC6swVwzIM1jti1p
	QhrZ5O5vojMvx8PV8TmjgThqmNbN5wkc=
X-Gm-Gg: AZFdTZc6rDf4rJrwVl61nHKPCojF+7XisuH+mWPMujZZjW+ACF77MUi8F4oUW3epwa2
	kpQ/HNGhEnZPAR2MzBMA+hVbAcoUAvITqyCB58Yj+c2wpkPWLjFEWBnvBTw7LwC5NyF+RidrV7K
	BUvKSO7KADBwV5tU9tBcOrb0BZS0iRPfJ5Wbehf/D2Gmq3ISZ+5vJ5xpEuQlIBRAei1ixmoIz4g
	O/V5KR1esYfob2VJFaNyQwry1kzN0wZWCDEefz2UnWL8wp1VYFlm0lROCbvGHTZV3O+i/YAaEEY
	28kdcopEqoif8H+JEiTABU94lOmyX9BSk0WBBtbPXy+3vVNjhsgaULkfjSJFEx1PNVz/MeDgBEo
	oUhfoBqepZFNFCYUp3cms0CDWfW+vMc7g68p6yvHsmgMwSwrXrTYr13cx955uPYPSZPBeLCi9mz
	M=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari
