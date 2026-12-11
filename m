Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985251;
	b=zLJf0TrcT9JLif9snsn697j2B37Fk9knlz7O/Hfa4ExrtVbQ4ViqGrlsX/13osBYIhXs
	 3vbVEWS2NDBvvNz0eBdapdA9nTwaPZ48HHgsWCrYsgFSUes8D7OabgW4oDAM6nQOiAdKg
	 nXV9jOA4jZIyNLapwiq30TZj18odcIT4mR4HZEXt6LOhNO8Cs2MsQeHuFiZHl6e3sdD2/
	 qxV+7/+OWZ7H1eIdQ8HgRu0RAT2AexHDFCblWQV0YImwe+XHFNG/BCR+5gi7D9MC7R9Sp
	 RGpCEo77RnxPVBkXdf/maFOlEFsESJbIM1kMhPSnmXt5fT3B9/pgolWHJ2Z04mrtzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=evI9V0s1KnYIWSkWcMvWxm6AdRnefuzY5n31a2MyMq4=;
	b=JMay5EAF9cXoHEayBh9vDrbkvZIv8pUS80ggo6ekptFpbzKzsoQwrIr7NFRKBePbxWOJ
	 dxiBs7QTj0w1ZqqArFT5UKxmu6OtjKtSePL83VdnVdDx7PS3An5Hw9tfUEdeIqBCgbI4Q
	 U9Aiwak7Z2jM5O3g+TsQqYOjWa+I5SLTSTaGkW2GJPPYFFuxwFB0NgPY2U/slAHDiXFKq
	 1yTo5Q/t7iyBsjzS4FUIjFokgfYUIB4tkXgwB075ZwN7kwrNseCbhv4/lPwOGoD3zLVZk
	 ccpqPkT2biRW1vJsFYXVbFWAPTDrcHotohznCZhXzK6D76y2hSa+QQlQgyhlh9B12jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8WiuzkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3421606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8WiuzkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF291F00A06;
	Fri, 11 Dec 2026 10:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985251;
	bh=evI9V0s1KnYIWSkWcMvWxm6AdRnefuzY5n31a2MyMq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y8WiuzkQ+NvHEwmOkMVqz3P7KYMtXW4W+CKipDuextU/RxwM7k1sWmdf4SerLpYtc
	 bmW4+jdVZofAodS3SR1WQFQ0fKdm/5+aT00BAOWaPZyy0wCixgC3PfsC04Y0+GHkCc
	 jzb6tYtrVFp0Klp3mOVgq37GJTJSrIs0DX9PH0SVAijltsXnSClGCPN5z1dD6YKqa0
	 62AIuVRgt3d5E7o3y03LmOJYxsiL70IHj8rDq6+/jRt8A3/+g81/WwOitRtvCzQqqE
	 x+IV3oY5dHVV1ha2XGNp6Vx4zJ3tJ8BIAhZ2mJvuwtzcGy8PATEsnW4jo1R/3/XByN
	 t5V96HndGHkdQ==
Message-ID: <sashiko-outbox-263106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/15] ASoC: mediatek: common: add memif and IRQ
 parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-2-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-2-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 10:34:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mediatek: inconsistent and unused
  one_heart_mode_mask_shift field
--

commit 7fd944b26b02564a35fc55cd976ad29803d9842f
Author: Trevor Wu <trevor.wu@mediatek.com>

ASoC: mediatek: common: add memif and IRQ parameters

This commit adds memif and IRQ register descriptor fields to
struct mtk_base_memif_data and struct mtk_base_irq_data, and programs
the channel number register in mtk_memif_set_channel() when ch_num_reg
is positive.

> diff --git a/sound/soc/mediatek/common/mtk-base-afe.h b/sound/soc/mediate=
k/common/mtk-base-afe.h
> index b5300c9ed415b..c56c066bac52c 100644
> --- a/sound/soc/mediatek/common/mtk-base-afe.h
> +++ b/sound/soc/mediatek/common/mtk-base-afe.h
> @@ -72,6 +72,16 @@ struct mtk_base_memif_data {
>  	int minlen_reg;
>  	int minlen_mask;
>  	int minlen_shift;
> +	int maxlen_reg;
> +	int maxlen_mask;
> +	int maxlen_shift;
> +	int domain_reg;
> +	int domain_shift;
> +	int domain_mask;
> +	/* one heart mode */
> +	int one_heart_mode_sel_reg;
> +	int one_heart_mode_shift;
> +	int one_heart_mode_mask_shift;
>  };

[Severity: Low]
Should one_heart_mode_mask_shift store an unshifted mask like the other
mask fields in struct mtk_base_memif_data, or should the one_heart_mode
fields be dropped until they have a user?

Every other mask field in this struct (minlen_mask, maxlen_mask,
domain_mask, etc.) stores an unshifted mask paired with a shift, matching
mtk_regmap_update_bits() which computes mask << shift.  A pre-shifted
mask would be double-shifted if passed to mtk_regmap_update_bits().

In addition, none of the three one_heart_mode fields are read anywhere
in this series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D1
