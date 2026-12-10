Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906134;
	b=M9tZ1paLphcRZzM9KydozNmMGfQfn1apllqKfacsr/Isrygaua3y2m7+INKb1tNPkB9R
	 dz2szZJplAOqRjPkEOyFlYRhhlgJhxUAWO/SwiIIfN20U6P4noSm9lPMv8QjcKaSZ65O7
	 xMpdctFJ0U11CF8tatY+2fU7rbxyWxMdyp1FM30H+7iuW9O87Ms0WIaQAxRDBSkmFIBS/
	 nAL0xx7eHSR0nRPJco8u28uU/WqmL6xpqF6oZnYHswg8n8DRiykLQ6/hu73wY5V4H9Oia
	 +m3hep8lMlSfA6bRjYEf99sGvb7LRb3WhlQYL3UpX7WhQoW1XQIedVaDN4xEpvQwOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VnaMPshgcPd5oW51BuXRI0LfeUy2RrqFnZ0ZCYSiHOU=;
	b=JF6a69dojOpLJItHqD+siRwJUVoBKuaAIsqYXeGMd9LhUD8/YC3UadPgEx8ZLVgejTgy
	 sti0ewHR45MfolsaW8CdX7ek0Em4WIezjj0ekG/vsNsbXQU3YaVP6Huc5yeTIxjfzWK/f
	 WMpGf9RExd8RmNpGfWdA5PD0PYu5XpQ/BOdzGev0rLWJB/eRnR9UZqTIaVUYiZbq8K06U
	 KpXYj8Yi1PpuMXp/V/Kst56oRPiuJx26nwHf4zMwpm1p/xjl3RfxoV97xjX8Y9QINxZwR
	 fNnyCHLw8jNP9WHMV02K/dBBkDTNARTiV2j9G2k4CYCjth39BmnmGP1boACXqTdfTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwFamuM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7B660A260E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwFamuM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FD01F00A2B;
	Thu, 10 Dec 2026 12:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906134;
	bh=VnaMPshgcPd5oW51BuXRI0LfeUy2RrqFnZ0ZCYSiHOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FwFamuM04/BKunZ6goXZXrCWmmMq1KCiXIB+FDqE/QXjy3TAFOqpX8BYrZk4WZYkk
	 u077+8KAGd+l9VhccwnncZvyiwDSIhDlwncyEPt5n2hXmSUq7VuYnq51Wyfu3j5nWW
	 py/h0w6AA3+QzvteEHV8E6B9B5o1qiqnRBtTEOkK7G0oZTI/L6+hnqauBPZFHEDCbU
	 lgqJkGCuRpItU037224BUjkIrP7HblgO8+CU7bA7LjmTlbDIxWIDmJ5s4iSxC/8Y0/
	 uFxCKfMkFA4SQK6dhJdVfJ7fFghLCIF3MbMFfNgEsS7rO8cUEsyvU276QD9uehk55Q
	 rLO0DoUhi6CNg==
Message-ID: <sashiko-outbox-261052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: tlv320aic32x4: Fix PLL P=8 readout and
 optimize P divider selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-2-da719255f913@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-2-da719255f913@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:35:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ASoC: tlv320aic32x4: clk_aic32x4_pll_calc_muldiv() blocks
  integer tie-break
- [Medium] ASoC: tlv320aic32x4: clk_aic32x4_pll_calc_muldiv() fixed R
  rejects valid PLL
- [Medium] ASoC: tlv320aic32x4: do_div() truncation skews PLL search and
  fails on +1 Hz
- [Low] ASoC: tlv320aic32x4: missing Fixes trailer for PLL P=3D8 readout
  bug
--

commit 9686e8c54ed5d60953cad83594b634ee579c0622
Author: Alex A. Mihaylov <minimumlaw@rambler.ru>

> ASoC: tlv320aic32x4: Fix PLL P=3D8 readout and optimize P divider selecti=
on
>
> In Page 0 Register 5 (PLL P/R), a bitfield value of 0 encodes a divider
> of P=3D8 per TI SLAA463B section 2.6.2. Handle settings->p =3D=3D 0 prope=
rly
> when reading back PLL parameters.
>
> Additionally, instead of always picking the smallest P, search valid P
> values in [1..8] and evaluate candidate (P, R, J, D) tuples directly
> against datasheet limits (512 kHz..20 MHz and J in 1..63 for integer
> mode D =3D=3D 0; 10..20 MHz and J in 4..55 for fractional mode D !=3D 0),
> selecting the tuple with minimum frequency error via
> clk_aic32x4_pll_calc_rate().
>
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>

[Severity: Low]
This fixes a P=3D8 readout bug (and divide-by-zero in
clk_aic32x4_pll_calc_rate() when settings->p is 0).  Should this include:

  Fixes: 514b044cba66 ("ASoC: tlv320aic32x4: Model PLL in CCF")

> diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv3=
20aic32x4-clk.c
> index 9ab794de823fd..b54d2723a840d 100644
> --- a/sound/soc/codecs/tlv320aic32x4-clk.c
> +++ b/sound/soc/codecs/tlv320aic32x4-clk.c

[ ... ]

> @@ -153,38 +155,65 @@ static unsigned long clk_aic32x4_pll_calc_rate(stru=
ct clk_aic32x4_pll_muldiv *se
>  static int clk_aic32x4_pll_calc_muldiv(struct clk_aic32x4_pll_muldiv *se=
ttings,
>  				       unsigned long rate, unsigned long parent_rate)
>  {

[ ... ]

> +	for (p =3D 1; p <=3D 8; p++) {
> +		unsigned long pll_in =3D parent_rate / p;
> +		struct clk_aic32x4_pll_muldiv cand;
> +		unsigned long actual, err;
> +		u64 mult;
> +		u32 r;
> +
> +		if (pll_in > AIC32X4_MAX_PLL_CLKIN || pll_in < 512000)
> +			continue;
> +
> +		mult =3D (u64)rate * p * 10000;
> +		do_div(mult, parent_rate);
> +
> +		r =3D ((u32)mult / 640000) + 1;
> +		if (r > 4)
> +			continue;
> +		do_div(mult, r);

[Severity: Medium]
Can truncating mult with do_div() instead of rounding to nearest cause
-EINVAL near integer submultiples and skew P selection?

With parent_rate =3D 6144001 Hz and rate =3D 98304000 Hz, flooring mult
produces cand.d =3D 9999 instead of j =3D 16, d =3D 0, which the pll_in <
10000000 check below rejects with -EINVAL despite a 16 Hz error.

On non-exact fractional clocks such as 37 MHz -> 98.304 MHz, flooring
also inflates error and picks p =3D 2 (550 Hz error) instead of p =3D 3
(67 Hz error).  Using DIV_ROUND_CLOSEST_ULL() for mult and rounding to
nearest when dividing by r avoids both issues.

> +
> +		cand.p =3D p;
> +		cand.r =3D r;
> +		cand.j =3D (u32)mult / 10000;
> +		cand.d =3D (u32)mult % 10000;
> +
> +		if (cand.d =3D=3D 0) {
> +			if (cand.j < 1 || cand.j > 63)
> +				continue;
> +		} else {
> +			if (pll_in < 10000000 || cand.j < 4 || cand.j > 55)
> +				continue;
> +		}

[Severity: Medium]
Does fixing r to ((u32)mult / 640000) + 1 reject valid integer-mode PLL
configurations when pll_in < 10 MHz?

With parent_rate =3D 720000 Hz and rate =3D 92160000 Hz (ratio 128), p =3D 1
picks r =3D 3, yielding j =3D 42 and a spurious cand.d =3D 6666.  The pll_i=
n <
10000000 check rejects it, so aic32x4_setup_clocks() fails with -EINVAL
despite exact in-spec (P =3D 1, R =3D 4, J =3D 32, D =3D 0).

Iterating over valid r values in 1..4 inside the p loop avoids rejecting
these exact integer ratios.

> +
> +		actual =3D clk_aic32x4_pll_calc_rate(&cand, parent_rate);
> +		err =3D actual > rate ? actual - rate : rate - actual;
> +
> +		if (err < best_err) {
> +			best_err =3D err;
> +			best =3D cand;
> +			if (err =3D=3D 0 && cand.d =3D=3D 0)
> +				break;
> +		}

[Severity: Medium]
Does strict err < best_err prevent an exact integer-mode candidate from
replacing an earlier exact fractional one?

Once a smaller p hits err =3D=3D 0 with cand.d !=3D 0, best_err becomes 0 a=
nd
err < best_err is always false on unsigned long.  With parent_rate =3D
12288000 Hz and rate =3D 92160000 Hz (96/192 kHz), p =3D 1 sets best_err =
=3D 0
with d =3D 5000, so p =3D 2 (j =3D 15, d =3D 0) is discarded.

The PLL stays in fractional-N mode (higher phase noise and power), the
early break is unreachable, and the remaining iterations run as dead work.
Checking (err =3D=3D best_err && cand.d =3D=3D 0 && best.d !=3D 0) restores=
 the
tie-break.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-da719255f913@rambler.ru?part=3D2
