Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558696;
	b=Rh85RMD31IRoga+acTenj1pLvkqEXSdTFnlFtCtn5Hc3CNut/V1wJzXe0hoo9UgJFVIw
	 0qpVBlncEhPVBYjodZGHQGDXB2M/D4Ow/O+ToLNEuDPhSb1QCyx5/xo366mXW2pgxlG7q
	 0euI09OSW4dhIn/AYeu1CVg71bXa/ca8jmpjkEaeIXnBNA2SeAE0oz79Q0EfMRPhkC1UX
	 Z/BuZRj404MIC1XoqC8P4Yw0/RueUxZb1K4pXDCYhRHq6+Ve7LpF2+zWyjy4NaBF+SMZq
	 oJB+x8xLmFsmXpZRz9vOHqPToyeC55rUbHQDJkGiGy9whbv1WXxOmh93twZ5kFcEeAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n9oQcKipjpNvPJTOuQs3412IMSC5zlt0l/Hg/ckNtlo=;
	b=QlzXyYuJFzI7VKo8VE7xfDLo3DtsINvBZzadfz0h94heA2JIgmYsxM0Ngvrwlw57prhk
	 smuKR3d01aS5WldPPKtDVGgJzCGjySY6su+SQWnnvb2edFfZQpEAQ4YcFG5cAnIFm6PCh
	 NdewZw9dc/pC2OZ2gRza2Ewmys7+Gx76tZAd/WTteFowKFLEIB4AgzgUZ2XbohlcqnUgk
	 aenv8ENNbEVh18kyjxXvdErvEACRuGHVU5HEFy6P4dX8iCwRbjv8fuuJ6qS7c79EHhCrg
	 4PucOMHswGaUU19wDrJ5vz8Uqn8KJbr+iuvvR8G7Y9gpRrGu0M6m3KnHG6wBeIKJ8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOyLtkiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BAD606A31F;
	Tue, 29 Dec 2026 15:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOyLtkiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2D31F000DA;
	Tue, 29 Dec 2026 15:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798558695;
	bh=n9oQcKipjpNvPJTOuQs3412IMSC5zlt0l/Hg/ckNtlo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NOyLtkivuV99csqqMgAQuUfxK4OhOgjBCIF2HR/rz38eWAZlwOe1SCR7X2zX+QvDs
	 y32m5M3ugj3gDbkt+N2aarzgkTFk7xfhstvVrVLtJF92saoZTR89hUmtYEWgCQsauI
	 yKFdMCCt6HehtywzwMNW3LSe8Uypzx+3mXo+6Qv69GQ/AF6V01ZhefVRIW5R79t2+T
	 i3OowTTvmEiN3FVXu7PB+m5DX/x5Z+a7bPuBBBAX2GCu5J6k0IwUTVSzo0ke1MWDYq
	 c2IwvQ2XBuSVRkDFuGEEjPp+J7o4GUgpnCpysMgKmXtYZHgzmthssjRHPdOCrtyu0k
	 m5YRjmoJ7ZyXA==
Message-ID: <sashiko-outbox-291740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Bisson" <bisson.gary@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
 <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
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
Date: Tue, 29 Dec 2026 15:38:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: late num_links truncation skips SOF link
  cleanup
- [Medium] ASoC: mediatek: static card num_links not restored on unbind
--

commit 15280a826d32da357508bbf8f37332631e506967
Author: Gary Bisson <bisson.gary@gmail.com>

ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP

This commit sets card->num_links to DAI_LINK_REGULAR_NUM in
mt8188_mt6359_soc_card_probe() when soc_card_data->sof_priv is NULL,
omitting the AFE_SOF_* DAI links when no ADSP is configured.

> diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediat=
ek/mt8188/mt8188-mt6359.c
> index f07aeb6371083..0406e3bcaa407 100644
> --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> @@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_=
soc_card_data *soc_card_data,
>  	if (legacy)
>  		return -EINVAL;
> =20
> +	if (!soc_card_data->sof_priv)
> +		card->num_links =3D DAI_LINK_REGULAR_NUM;
> +
>  	for_each_card_prelinks(card, i, dai_link) {
>  		if (strcmp(dai_link->name, "DPTX_BE") =3D=3D 0) {
>  			if (dai_link->num_codecs &&

[Severity: Medium]
Is truncating card->num_links inside mt8188_mt6359_soc_card_probe() too
late?

mtk_soundcard_common_probe() runs the platforms->of_node loop and
parse_dai_link_info(card) across all links before calling
pdata->soc_probe().  Without adsp_node, it writes platform_node into the
static AFE_SOF_* links and acquires any codec references parsed on them.

After card->num_links is shortened to DAI_LINK_REGULAR_NUM,
clean_card_reference() skips the AFE_SOF_* entries on error or unbind,
leaking those codec references and leaving dangling codecs pointers.
The SOF links should be excluded before those loops run.

[Severity: Medium]
Does mutating card->num_links here leave static mt8188_mt6359_soc_card
permanently truncated across unbind and rebind?

mtk_soundcard_common_probe() saves orig_num_links, but only restores it on
probe failure under err_restore_dais and not on unbind.  A later rebind
with mediatek,adsp present (for example via a DT overlay) then loses the
AFE_SOF_* links and fails with -EINVAL in mtk_sof_dailink_parse_of().

Registering a devm action to restore orig_num_links on unbind, similar to
mtk_soundcard_restore_name(), would keep the static card intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mtkaudio-v=
1-0-07b0e52667f0@gmail.com?part=3D1
