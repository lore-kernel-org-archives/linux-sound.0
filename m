Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748260;
	b=OM4+LeZRhqX1ug/L0m05wABgmVkf6e+XuOKrIE4DGPPv/SDtwdS4ASAT5RMCQrsjL2gq
	 8LOV4BtnEwQmHt5560GInQMjfQpqtQMXyz6r6jD2+uZ13Daz5YSGT1pN+5AIZs6/Zd2dM
	 iHUlTmZwNvusU3WGk4kQfJR42lpZHaa+XK2P3138NGVPe0xny0fmZFE2KIe0jCqhhoo2t
	 X14Uy4GFrjREBI/yr+wlLvKujUy1pVgvwDxRjXE4EMpggtEvURdHdLrxYfxRgIi2/LFmO
	 89mLFsv1Xl5DaOiGTs0XPU8/+4rY3fwPbTQ1ECmTWZEJR6bJTZYoTlho2ZEH0Xe64bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xkV+iWl229y6nDyer7N/lWpTSHevIQ1xgJNGai5ON4M=;
	b=btoEGn1+u/Rw8O5i6JWYOcNgVtfTz4kxe7/rGnIUMCZXtDBziKyKcUMSlX00CfIWjmzK
	 /ejENTIfduB3OzhFilz51QiyzREdGYaf4Igl00S0Z0DUXSx2v9EwYSAlWGPowKso6FuZZ
	 AXA3jpnhTU5xuFSEjV0vvY9XrQKTwMOhSG0ntllQJGrWBVSYg++mRW6bKW/fHotZRc3hA
	 WQnZ2ao7PYSecdKRLN++mzabWuU+6zgpduZ+eh7HJPcI4Qbj6r9fSJevNLJw3O6wxdRNC
	 irramAr55JR2Llefy7BrfgCF0s/jmDKsE4CeBcCvsj8MylOEVHWS4zyFyZjraU/zeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6rVlnTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CD3606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6rVlnTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FD81F0092B;
	Tue,  8 Dec 2026 16:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748260;
	bh=xkV+iWl229y6nDyer7N/lWpTSHevIQ1xgJNGai5ON4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6rVlnTP+ChHltbZ2JvnbroYK+JJyaDJ9AG+3wDT5m5JuNH/F8mWRLBiCzuv31HML
	 /CcEn2bWqxMVkPaEkhGMYOzqK7ImLfHUDCOr1GEktTm95Jykpu8nTTwm0uLZ0BUO5h
	 CRlZOZPA8hz6iB0ieQS0gS1oamHsaNdBky9sQROlTHx0RpUjouPYNrvAW3D8KA48EG
	 3QsUBDnOOBiztjocujFzalKpRbwQZ4nOmUoDQiFUmwiGV7RO7rwo1sC5VJbBVSze5N
	 ApltnHXsahjK+W4YaosfPK7LGRH4HhZvHvQe2Vewa/bJ8SA/hhP8ZVr3E54U5u26Bs
	 8ALLxGynjRpqw==
Message-ID: <sashiko-outbox-257063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: stm32: spdifrx: Balance refcount on
 control sync failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208-upstream_spdifrx_patches-v2-2-a99668ea19f8@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <20261208-upstream_spdifrx_patches-v2-2-a99668ea19f8@foss.st.com>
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
Date: Tue, 08 Dec 2026 16:44:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: stm32: spdifrx: refcount leak on trigger start sync
  failure
- [Low] ASoC: stm32: stm32_spdifrx_trigger() leaks refcount on
  start_sync() error
--

commit 245b7b565fbed7e20602f0e0a4dcd90a2820c29d
Author: Olivier Moysan <olivier.moysan@foss.st.com>

ASoC: stm32: spdifrx: Balance refcount on control sync failure

This commit moves the spinlock guard and spdifrx->refcount increment
before enabling IRQs in stm32_spdifrx_start_sync(), and routes
synchronization errors in stm32_spdifrx_get_ctrl_data() through
stm32_spdifrx_stop().

> diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
> index 59088e7159fff..a05febf817d54 100644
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

[Severity: Low]
Is this caller contract true for stm32_spdifrx_trigger()?

stm32_spdifrx_trigger() returns errors from stm32_spdifrx_start_sync()
without calling stm32_spdifrx_stop().  On SNDRV_PCM_TRIGGER_RESUME,
snd_soc_pcm_dai_trigger() skips rollback on the failing DAI and
snd_pcm_undo_resume() skips suspend while the stream is not running.

A regmap failure there permanently leaks spdifrx->refcount, so later
stm32_spdifrx_stop() calls can never disable the peripheral.

> +	spdifrx->refcount++;
> +
>  	/* Enable IRQs */
>  	imr =3D SPDIFRX_IMR_IFEIE | SPDIFRX_IMR_SYNCDIE | SPDIFRX_IMR_PERRIE;
>  	ret =3D regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_IMR, imr, imr=
);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can this early return leak spdifrx->refcount when called from
stm32_spdifrx_trigger()?

Previously, a regmap_update_bits() failure on STM32_SPDIFRX_IMR returned
before incrementing spdifrx->refcount.  Now both STM32_SPDIFRX_IMR and
STM32_SPDIFRX_CR failures return with spdifrx->refcount incremented.

For linked PCM streams, snd_pcm_action_group() stops undoing before the
failing stream and snd_soc_pcm_dai_trigger() skips unmarked DAIs, so
stm32_spdifrx_stop() is never called.  This permanently leaks
spdifrx->refcount and leaves SPDIFRX_IMR_OVRIE and SPDIFRX_CR_RXDMAEN set.

Rolling back spdifrx->refcount and partial state inside
stm32_spdifrx_start_sync() on error would avoid the leak without risking
an underflow on unlinked start failures where snd_pcm_undo_start() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_s=
pdifrx_patches-v2-0-a99668ea19f8@foss.st.com?part=3D2
