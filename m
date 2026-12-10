Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904263;
	b=YrU6KaXHJFLN9zzhR6ZzoPL4iKlWy6YA1Zo8dr3SqLHi1/FUAW8BbeObXJ9f4PGDZSk+
	 NELgex/9lRuuJGoOyCGIC3cPFJ9//DvOWkPX29XRglhqkkqag0a8SiJYXfBfNvZiSK7TW
	 WAVuJ+AZdUFAc3+YNxYze6B9WqroMRky0Vr4okYv4uNzYGcRyIqFkB7xWYkNbEj7X2mXB
	 Liumdx/d+O9mrAOSK0z51uBI2P05FH4TvqfWaOGqFUco75StSmS0Y05dRTXXAlEGOONSo
	 lSBQd9oKWZJkJtp8l27ld9gfmicDYvqfbRWWj+8D/JHmzxZLEUHNdnYsYqN2CfFptUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wohWEvunfkQ0AysGuVFpqHo05U9SLB4ZXw+TAeZNqxg=;
	b=V8aVBAlsUcqQE+ZJz5Q+jk9crQeYXgmOR+COKL4jNvaRh/VvGDfuZRv/ruwdX9HhXv4q
	 bfMc5x5XZHyy1oqa/So00ilvEtK45pqnvw6+rWZIIzFBXlYoAU98HXC0Nk51FaKl5Qxdj
	 wbFxmngMx0wAjZ06RfGiLEL59IE/SqfG1Zeymq5T0q9qGZl8EhPO9GGJVW13dYbLkkaP9
	 F0rDAE+WWLIupvt5DgxuvAosifNI+n4QbLmJdbq+olM5VfFq3aFENntS8DUhtCBLXY0d5
	 JP3O3pxFG+E6FTQYEPeZ0A2k4rzMtss9FL6/toV4Pa9uP7qqVCxNH2IDjT6x86hIElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2cZ80sG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0741C606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 12:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2cZ80sG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67C11F0092B;
	Thu, 10 Dec 2026 12:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904262;
	bh=wohWEvunfkQ0AysGuVFpqHo05U9SLB4ZXw+TAeZNqxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X2cZ80sGysYGG8a3MuUE+etQWGieT2SfSSzCuYtwZgJ7yqPWrS6zx2NArijz6e/oD
	 IpKE2zkXsZ1vFkVpdGoA5yYMpdd+kYKPH5s0vn66pT0MNUnbjFU0HYiebRTEDn4UaX
	 AjevpZsRzx1d9i20D3rJsjWvt/C+KDKrafKXmisNI1iM1pwv6WRXqfrALUlyHdwg2M
	 raRmcQygtGh3BDNWxjLWA/PhkHkIa/MLeLQ8mnMv3BrV0r1HoZMmfzTk8UMnCaTaHY
	 lpiATuYzNLLjAybHXniKykvCicxk2H07rTkhiQLYDDBttLT0YmaVN102QeixK1WN66
	 /Xb4EY05sTPug==
Message-ID: <sashiko-outbox-260979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ASoC: tlv320aic32x4: Fix PLL P=8 readout and
 optimize P divider selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-2-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
 <20261210-tlv320aic32x4-fixes-v1-2-243ae2f62b1a@rambler.ru>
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
Date: Thu, 10 Dec 2026 12:04:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: clk_aic32x4_pll_calc_muldiv() conflates remainder rem
  with D
- [Medium] ASoC: clk_aic32x4_pll_calc_muldiv() compares unscaled rem and
  drops R rem
- [Low] ASoC: clk_aic32x4_pll_calc_muldiv() duplicates math and dead
  error checks
- [Low] ASoC: tlv320aic32x4: missing Fixes trailer for P=3D8 readout fix
--

commit 3cf00143e12eb702dae91d844afa9e434db6daa4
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
> values in [1..8] respecting datasheet PLL_CLKIN limits (512 kHz..20 MHz
> in integer mode, 10..20 MHz in fractional mode) to find an exact integer
> solution (D=3D0) or the smallest fractional remainder.
>
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>

[Severity: Low]
The P=3D8 readout change in clk_aic32x4_pll_get_muldiv() fixes a bug where
reading back a register value of 0 left settings->p as 0 and caused a
division by zero in clk_aic32x4_pll_calc_rate().  Should this include:

  Fixes: 514b044cba66 ("ASoC: tlv320aic32x4: Model PLL in CCF")

Splitting the readout fix from the P-divider search optimization would also
make stable backporting cleaner.

> diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv3=
20aic32x4-clk.c
> index 9ab794de823fd..be2cf01d38ffc 100644
> --- a/sound/soc/codecs/tlv320aic32x4-clk.c
> +++ b/sound/soc/codecs/tlv320aic32x4-clk.c

[ ... ]

> @@ -154,35 +156,68 @@ static int clk_aic32x4_pll_calc_muldiv(struct clk_a=
ic32x4_pll_muldiv *settings,
>  				       unsigned long rate, unsigned long parent_rate)

[ ... ]

> +	for (p =3D 1; p <=3D 8; p++) {
> +		unsigned long pll_in =3D parent_rate / p;
> +		u64 mult;
> +		u32 rem, r;
> +
> +		if (pll_in > AIC32X4_MAX_PLL_CLKIN || pll_in < 512000)
> +			continue;
> +
> +		mult =3D (u64)rate * p * 10000;
> +		rem =3D do_div(mult, parent_rate);
> +
> +		/* Fractional mode requires Fin / P >=3D 10 MHz */
> +		if (rem !=3D 0 && pll_in < 10000000)
> +			continue;
> +
> +		r =3D ((u32)mult / 640000) + 1;
> +		if (r > 4)
> +			continue;
> +		do_div(mult, r);
> +
> +		if (mult < 10000)
> +			continue;
> +		if (rem !=3D 0 && (mult < 40000 || mult > 559999))
> +			continue;

[Severity: High]
Does this confuse the division remainder rem with the hardware fractional
divider D?

Here rem is only the sub-0.0001 remainder from dividing by parent_rate,
whereas D is (mult / r) % 10000.  When rem =3D=3D 0 while D !=3D 0, both
fractional-mode checks (pll_in >=3D 10 MHz and 4 <=3D J <=3D 55) are skippe=
d and
the loop breaks early.

During 44.1 kHz playback with a 12.288 MHz MCLK (aic32x4_setup_clocks()
requesting 101,606,400 Hz), p =3D 1 gives a valid fractional setup
(pll_in =3D 12.288 MHz, J =3D 8, D =3D 2687), but p =3D 2 yields pll_in =3D=
 6.144 MHz,
J =3D 16, D =3D 5375 with rem =3D=3D 0.  That overwrites best_p with an out=
-of-spec
configuration below the 10 MHz fractional-mode minimum, which can prevent
PLL lock or break audio playback.

Dividing mult by r after the pll_in check can also turn an integer pre-R
multiple into fractional D !=3D 0 without checking the 10 MHz or J range
limits.  Conversely, when D =3D=3D 0 with rem !=3D 0, valid integer-mode
candidates are falsely rejected as fractional.  Checking fractional-mode
limits against d =3D (u32)mult % 10000 after dividing by r (and breaking
early only when D =3D=3D 0 with zero error) would avoid this regression.

> +		if (rem < best_rem) {
> +			best_rem =3D rem;
> +			best_p =3D p;
> +			if (rem =3D=3D 0)
> +				break;
> +		}

[Severity: Medium]
Does comparing raw rem across different values of p pick a suboptimal
divider and ignore the remainder dropped by do_div(mult, r)?

The actual PLL output frequency error is (rem + rem_r * parent_rate) /
(p * 10000), where rem_r is the remainder discarded by do_div(mult, r).
With parent_rate =3D 705,600 Hz and rate =3D 90,316,800 Hz, p =3D 1 gives
rem =3D 0 and r =3D 3, but do_div(mult, 3) drops rem_r =3D 2 (141 Hz output
error) while the loop breaks early as if exact.

Even when r =3D=3D 1, raw rem omits the factor of p in the denominator, so a
smaller rem at a smaller p can produce a larger output clock error than a
slightly larger rem at a larger p.  Comparing the actual output rate error
(accounting for both rem_r and p) would select the more accurate divider.

[ ... ]

> +	settings->p =3D best_p;
>  	multiplier =3D (u64)rate * settings->p * 10000;
>  	do_div(multiplier, parent_rate);
> =20
> -	/*
> -	 * J can't be over 64, so R can scale this.
> -	 * R can't be greater than 4.
> -	 */
>  	settings->r =3D ((u32)multiplier / 640000) + 1;
>  	if (settings->r > 4)
>  		return -1;
>  	do_div(multiplier, settings->r);
> =20
> -	/*
> -	 * J can't be < 1.
> -	 */
>  	if (multiplier < 10000)
>  		return -1;

[Severity: Low]
Is this recomputation after the loop redundant?

The search loop already computes mult and r and enforces r <=3D 4 and
mult >=3D 10000 before updating best_p, so both return -1 branches here are
unreachable dead code.  Saving best_r and best_mult (or best_j and best_d)
in the loop would avoid duplicating the 64-bit divisions and dead checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-tlv320aic3=
2x4-fixes-v1-0-243ae2f62b1a@rambler.ru?part=3D2
