Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725820;
	b=KArlyt7SH0uc/s9Jdw83OwnFz2thTrFwpckpZjifP2LuE1f0mr2P9YjWpj1uVv/Y0x3P
	 49Yiw2akbsZJbI+rTzDRLf6uHQAg/WwB5mMvs/NnqFDdeqzBLJEi7o+KhB+ROfox8eI9I
	 YBqMA5j+XPmEGUBxUAEeVvRT/feZ5cRORQ5rmkfxmoCMNL/I85MlX26wHUyDHylipdvZJ
	 Q8WzMOQ7iDCLexUs9zCjqvTWll9yJQe6NN8oo7i/W5IVmuhdpnAsNjbTYBEeMV0ouFPJA
	 oJsulgVW9Z6RW/HBiIMmJdNuYyBQw42btTuug389PVLw2fGP0/DNhbYpykqd4GgGE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vSp3I8QRMfDw1FyR5IJqf/3XDbC5YiqyKKDazZzq37k=;
	b=zGLldxaGQ1Gfndh+S56YCX0unTEaS6PtfpYQC1xGTwYFXi5wPHzpftRyh0+DXBJKuQ+c
	 YD03HvjfpHTJr5uRruVlK+17pZdXO1hnzy4DTdU3sCbSo8yPGf7zxFnmaMw4OBrSO3o/B
	 jgu03DMGB6tyIWkEpoiF2VT0NKbrASSm3F6awNOiuI9Sy9gjSMt3ey9egIqTxfwH+G+ki
	 7F5WRoCJWbi5GU7ABwF5sLCho9jA2h/tw2pWZoKIR7rD9gAHa/3JfMlnVNmdtIe92+Eef
	 hSpme4nJeP+3bXvB7YAezsdNlM8fKieDbDiV3H45tBkct7ZHOlLs1KAX9WSPFDr8saA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My2TxCba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A226606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 10:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My2TxCba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2701F1F00936;
	Tue,  8 Dec 2026 10:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725820;
	bh=vSp3I8QRMfDw1FyR5IJqf/3XDbC5YiqyKKDazZzq37k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=My2TxCbauMyIJ+I12DIvvWx4qiT0hXRgmRRh8xUHKe+5EVELqh7IWeIkFA3aKmCDc
	 25DwZWAoGaEAa/KCyL/ZRcXVqnanVooQRcxbh0Yshz3K1JmNEKDQffIWJnYM4GBpq3
	 Q8pk4zoEznUL579B5kJ6wjBU3KIUgZtwVJKPXL3LeBDY0X4arG7pkx+pUpKDDsYkna
	 fz+KlCGQ8UB73jOqVAxYM7ACeQrTHHHJ2z6ED5YDs9r0zKdvmMnGPGD07MxIzZu1i0
	 khjX87PMrRMU2MDpT0FIG5aFU9lsMB1wxIiDbdpiFitjrNqibGa+ukVpzkhiZcThNM
	 3JZQBQHUz99Xw==
Message-ID: <sashiko-outbox-256196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: stm32: spdifrx: Balance refcount on control
 sync failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-2-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
 <20261208-upstream_spdifrx_patches-v1-2-0bcf1d1b1e8b@foss.st.com>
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
Date: Tue, 08 Dec 2026 10:30:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: stm32: spdifrx: refcount leak on trigger start sync
  failure
--

commit b7dcac22fcd1445aedfb3335310f53f0811a079a
Author: Olivier Moysan <olivier.moysan@foss.st.com>

ASoC: stm32: spdifrx: Balance refcount on control sync failure

This commit moves the spdifrx->refcount increment under spdifrx->lock
before enabling IRQs in stm32_spdifrx_start_sync(), and routes sync
failures in stm32_spdifrx_get_ctrl_data() through stm32_spdifrx_stop().

> diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
> index ff296c25e6b82..c54e910cb7340 100644
> --- a/sound/soc/stm/stm32_spdifrx.c
> +++ b/sound/soc/stm/stm32_spdifrx.c
> @@ -322,16 +322,17 @@ static int stm32_spdifrx_start_sync(struct stm32_sp=
difrx_data *spdifrx)
>  {
>  	int cr, cr_mask, imr, ret;
> =20
> +	guard(spinlock_irqsave)(&spdifrx->lock);
> +
> +	/* Callers always balance refcount with stm32_spdifrx_stop(). */
> +	spdifrx->refcount++;
> +
>  	/* Enable IRQs */
>  	imr =3D SPDIFRX_IMR_IFEIE | SPDIFRX_IMR_SYNCDIE | SPDIFRX_IMR_PERRIE;
>  	ret =3D regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_IMR, imr, imr=
);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can this leak spdifrx->refcount when stm32_spdifrx_start_sync() fails from
stm32_spdifrx_trigger()?

stm32_spdifrx_trigger() returns the error from stm32_spdifrx_start_sync()
without calling stm32_spdifrx_stop().  In snd_soc_pcm_dai_trigger(), a
negative return breaks out before soc_dai_mark_push(), so ASoC rollback
skips issuing a stop trigger on the failing DAI.

Upper ALSA layers do not always compensate either: on
SNDRV_PCM_TRIGGER_RESUME, snd_pcm_undo_resume() only sends
SNDRV_PCM_TRIGGER_SUSPEND when snd_pcm_running() is true, which is false
while the stream is still suspended.

Once spdifrx->refcount is leaked, stm32_spdifrx_stop() can never decrement
it to zero to disable SPDIFRX, clear SPDIFRX_CR_RXDMAEN, and mask the error
interrupts.

Rolling back refcount and register updates on error inside
stm32_spdifrx_start_sync() (rather than expecting callers to always call
stm32_spdifrx_stop()) would avoid both this leak and an underflow when
snd_pcm_action_single() does run its undo path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_s=
pdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com?part=3D2
