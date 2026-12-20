Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736350;
	b=kOqioFBztHfQsk4rOOt2lRThqBgO2BsvwbQcXn84QztVRB2DJ3sploEthxarTAhOqDFS
	 RZWtOKLMLYFDm2hPlAXyi4hUH8lc3aKoKNF2sHAVCcdprMpyKxA9+rihT7Clqdkiw6BB1
	 Xuszwev8oEjB06B9LJFmvjWXgRUtEEP31LOUPTAHx9MYmldmYUav9OP4Zd5ts4x8OIod/
	 9dPdhXPtudj3hHfy2a9BesCUqkQ20bauMGkjkVHOmPitCSVfRqSpgN6jhGmdPIiSayFyH
	 eqq+LTr6C2sp+y8OsSGNVtqTFA1fVdQnHB6nRcSZ77lKSMtXfvsQF2F+7+c5Ok45BdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+cdjCpIBANz5BNNiF1ZSKpdL41nxngvUHdiHPI/Ilvo=;
	b=ECbO3F0GHLMdh/s4/qk7HwjaQ1BLv35TtMln2RV3KFfAk16dhZGYUCC5HviP7NTRbyZK
	 Jih9LhdX5txjM1JdC9A8Z/nKqXEd17VODdLuAsK5gkSQljhj07WsMwjsSVjPwZ0M5uQd8
	 BYJySAZfcmV8EDhfjHAYWrjYP6yO3T9nkJ5gTwj2pu8tL7TisWfTVnstyl72zmd/KFVS7
	 eSA4cU5B1njThXp7lPbG5KDOvJv5zEeZjM6WnbXkPVhW4AnCrMaYAnGy7ymQVn/deBwgW
	 010TE+vrxW1jtWTCDIo++nrvWIDrjUX+JMaalqqkek62wBP1L+tlQtkju1x+IRJhNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU+MFNuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E50606A31A;
	Sun, 20 Dec 2026 03:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU+MFNuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B747C1F000D9;
	Sun, 20 Dec 2026 03:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797736350;
	bh=+cdjCpIBANz5BNNiF1ZSKpdL41nxngvUHdiHPI/Ilvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bU+MFNuykfhm9DrholXw5O4YyhMUsAW0eHCui9XpDZC7mimesiOiAFxMYhKK0wz9x
	 +MU5PDszVZqxm6LHldO+iCqcBzPE+1aAAJ8mSYsR5gbFkFG/U0xgQRo/ggtn5LsmHL
	 3sqV40f4HYKXs4+29K42zo2xzHc+m3SwmhGMQvqOrRSXdnspdmlv1T+yOZDb9H7MWd
	 uvhZ2xz2Dryo1WfcE4iZ27vMWBiJXLQ5CTzAuTCTeQKplS6t4tDKP3P8B0bWJSacjl
	 eqHg6mH+awD8t899LZz6jDF4vq/LcVAHp/Y7tzVGu03eR9GUZMGf8UlQLXlXbJ/I7r
	 EQ0gFBIX4Rzag==
Message-ID: <sashiko-outbox-280069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/11] ASoC: codecs: aw88461: use named delays and
 poll timeouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220030550.1032198-8-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261220030550.1032198-8-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 20 Dec 2026 03:12:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: aw88461: numeric _US delay enums contradict purpose-naming
  commit goal
--

commit a634897b57a19d4474243b906e83c827b0f8595d
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: use named delays and poll timeouts

This patch introduces enum aw88461_delay_us and AW88461_FADE_STEP and
replaces numeric delay, fade step, and poll timeout literals in
sound/soc/codecs/aw88461.c.

> diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
> index 2391e54d6bbef..4d07bbb15cbfe 100644
> --- a/sound/soc/codecs/aw88461.c
> +++ b/sound/soc/codecs/aw88461.c
> @@ -45,12 +45,23 @@
>  #define AW88461_I2SSR_48KHZ	8
>  #define AW88461_MUTE_VOL	1023
>  #define AW88461_VOL_MIN_DB	(-9623)	/* 0.01 dB units */
> +#define AW88461_FADE_STEP	64
>  #define AW88461_NOISE_GATE	BIT(0)
>  #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
>  #define AW88461_BOOST_READY	BIT(9)
>  #define AW88461_SWITCHING	BIT(8)
>  #define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))
> =20
> +enum aw88461_delay_us {
> +	AW88461_100_US		=3D 100,
> +	AW88461_500_US		=3D 500,
> +	AW88461_1000_US		=3D 1000,
> +	AW88461_2000_US		=3D 2000,
> +	AW88461_10000_US	=3D 10000,
> +	AW88461_20000_US	=3D 20000,
> +	AW88461_100000_US	=3D 100000,
> +};
> +
>  struct aw88461 {
>  	struct aw_device aw_dev;
>  	struct gpio_desc *reset;

[Severity: Low]
Does enum aw88461_delay_us actually name what these delays and timeouts are
for?  The commit message says bare numbers hide the purpose of each delay,
but constants like AW88461_1000_US and AW88461_100000_US just restate the
microsecond values.

Because the names encode durations instead of roles, AW88461_1000_US and
AW88461_2000_US are reused across unrelated steps (reset, post-PWDN settle,
and both poll intervals), and the usleep_range() calls still keep raw + 200
and + 500 slack literals.

Naming each constant after the hardware timing it represents (for example,
AW88461_MUTE_DELAY_US, AW88461_PLL_LOCK_TIMEOUT_US,
AW88461_READY_TIMEOUT_US, and AW88461_POLL_INTERVAL_US) would match the
stated goal and let individual timings be adjusted in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220030550.1032=
198-1-xiaqinghuan@mail.ustc.edu.cn?part=3D7
