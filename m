Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344456;
	b=uyqrel/waIcc8A8eDhA4yM3vjhWRHbFWVaiiRoR2P17hU9dwft8Dp3PWl4JikoTTzOLf
	 LL9xLyA6IBpnAuG9V6Fc4MPmfWVS2Dq8ehey05dRdSrXTECNL3egC6yZ5gMs474T+Caxa
	 Jz3flU/lcgSy3t6ZV0cYGdTnbY4HyQLf4tgCmiQp8siP90nS1Y7YgFfOmK6LY3VAU2VOv
	 UfaTn9t60JLLe5CW1NPXNDntxhr7v3goLoTTAsLqQoh1/ahO9PoFuS5Qm6M67M4CZZx2U
	 jqmqiQo77HdRTXaihN6fqhIgIJHZpk52smySeE2icDXJ2mR3DJ+rlBsTf4TPjd6l/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=N/V3JEwSoy1tttJDChAS8y7KkK33ZC9qYkH8x4cUjCE=;
	b=OAfppz2MZnTAl2lOYhPXdK8jlAqmfXO1WaZsadwPUK26ySlKGkX44aEOfgy0RwYkmCC4
	 54pUA53czSYf7WQB1KtJd4bv9uvWtJjjCpv4cnWASa8k158cNsmejYN05Bu+FoBk8y+LR
	 qCUsKa5XzwgTU+AX0ZG56TXGZHSHcmJh0Gb9VQoWYr6UsfdD3EPSmjoxO095NbyAhZxrU
	 SP7CfW6sLKH5Ud7JbstWAAlDDh8dSMlf7w2PkLMwc6kdXGSKMmoJrAyNfPAXYS09Moxj8
	 +JF8DwAB7lz3V8ZXelOTRIm0dOziu3n+xRb0JQt5OdQ1n/D3z/fINTLNHfjEQjMLPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RO0P/3Vx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C4C606A31F;
	Tue, 15 Dec 2026 14:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RO0P/3Vx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EEA1F0156D;
	Tue, 15 Dec 2026 14:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344455;
	bh=N/V3JEwSoy1tttJDChAS8y7KkK33ZC9qYkH8x4cUjCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RO0P/3VxDRckMCKIsTYmTP1HEU2vRVi+j/ldjR1hmnMV5yiAqagZtRnZ4Ds2wEjrm
	 GAK6/OZ5bc8JpNK/5KVAgqJPFOHPWGkQbJv/kLbUQPTW9pnKFBc2U1voWYLcyoi59d
	 Hamvp8LiqsbAFMTFt2Wj0i+t12fdQa1Slb+LIPqbEA4dXFp75fmmuebjlZHBmj4Kya
	 urDDmACzhQODBPQv3XLRh3WLkG8rDGjL1s1uZawtEnVZRhrGXT+dTCWDJBc9yU6lYc
	 vl/zJJ8ntT/wihy40UBV2ij4MhYRhh/PBQvC/AKicZwTMAkWoBm0LkIuHbytoNWNqk
	 K06lesNbvYT2Q==
Date: Tue, 15 Dec 2026 14:20:51 +0000
From: Lee Jones <lee@kernel.org>
To: fabricioakio@gmail.com
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
Message-ID: <179681568742.43862.10317206818155894808@kernel.org>
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
X-AI-Review-Draft: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>

On Thu, 03 Dec 2026, Fabricio Akio via B4 Relay wrote:

> From: Fabricio Akio <fabricioakio@gmail.com>
>
> The reset GPIO is set by raw value, low asserting reset, and the probe
> releases it after turning on the chip's core supplies. It is requested
> as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
> device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
> reset released.
>
> Request the GPIO as is, then make it an output driving the line low
> whatever its polarity.
>
> Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Madera codecs")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
> Tested on a CS47L35, the Motorola Moto X4, with the GPIO flagged
> GPIO_ACTIVE_LOW and 0.
> ---
>  drivers/mfd/madera-core.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mfd/madera-core.c b/drivers/mfd/madera-core.c
> index 2f74a8c644a3..461136e1425a 100644
> --- a/drivers/mfd/madera-core.c
> +++ b/drivers/mfd/madera-core.c
> @@ -389,15 +389,24 @@ EXPORT_SYMBOL_GPL(madera_of_match);
>  static int madera_get_reset_gpio(struct madera *madera)
>  {
>  	struct gpio_desc *reset;
> +	int ret;
>
>  	if (madera->pdata.reset)
>  		return 0;
>
> -	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_OUT_LOW);
> +	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_ASIS);
>  	if (IS_ERR(reset))
>  		return dev_err_probe(madera->dev, PTR_ERR(reset),
>  				"Failed to request /RESET");
>
> +	/* Assert reset, driving the line low whatever its polarity */
> +	if (reset) {
> +		ret = gpiod_direction_output(reset, gpiod_is_active_low(reset));

Would gpiod_direction_output_raw() make this cleaner?

> +		if (ret)
> +			return dev_err_probe(madera->dev, ret,
> +					     "Failed to assert /RESET\n");
> +	}
> +
>  	/*
>  	 * A hard reset is needed for full reset of the chip. We allow running
>  	 * without hard reset only because it can be useful for early
>
> ---
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a
> change-id: 20261203-madera-reset-request-d61e537c5573
>
> Best regards,
> --  
> Fabricio Akio <fabricioakio@gmail.com>
>
>

-- 
Lee Jones
