Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921098;
	b=3AU8I/R2hSMI04EPdNa5afO3j/7qToP41ADMQmps+oQGSlsuODg8PdVJtzbP0+jyV9VN
	 oR8uzO6N0jTAJk0sg4qHLJC8gxOY7mP80EKlZEr/fUpzZODLJRfjtWeVRLt/wOZhB+v38
	 7DIBGQrvs8w0wYWgXhEZscRyReAtk8ckSkV+fSt8dyFWPhWmSsximoxzXTswxojV1sqBy
	 p9p0tvF9hDi8tx6aQNZQpC84nm+aoHWMH5jZbRFJiBs+ADe6xZvDg2k/pmGFUASBTHomE
	 esVxt83wECqy8tuJAUk3QL5IQWWJYaFV4I5UGeehv9UHuTCcOcWKn3JWT0F6rOoST3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9byP9rakFRU7Ao+ALG9DiIb26fpO7r9hObz3rcHFUrM=;
	b=1KieITO7Mol1tW2RC/a263ibjsnKo3yvTJCQ1nXf5J1VsNw0Kij+tSjKkS9f775AcrnZ
	 r+maDw0iajmTVPUuAEI32eTIlaxpaMch+7mA4nwskuEz6oXmdZNbPX139+TO4w8+8xN4z
	 NJoaDKKduoPS4bBaIVeycv7iFGZN84QqLojgms7MYLi5aUov7n05QVcWThY05q4c+Qy8B
	 DM0Sym8pw8BA9LKnvqz/3GReJfLURAcCb19mC1nFi5YU+7Etqh/zkzlaDyYyYGJlB+YPz
	 H5hb4WsHx7haOWuzZKk6x/e9wMg2/1cBY6+D/wjMypEY/pBSkpkqKvpUXKbPaM5zBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR30n846;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF997606A31A;
	Thu, 10 Dec 2026 16:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR30n846
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DCC1F00A04;
	Thu, 10 Dec 2026 16:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921098;
	bh=9byP9rakFRU7Ao+ALG9DiIb26fpO7r9hObz3rcHFUrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NR30n8460B1dr+YGsWECXV8ireAbnZxuELD8fNEQaZMHVp5rhBSetGuGuc6O49Tum
	 3lTHAIGG9pWjOKcNgJVts6viT1o/w2Fzn3NTt8ZEqfMLD/0m1Jie1Wyy02Bv8zQ8Zz
	 AUc13gXcHlks1NcqEbfTMFEXwOdMioy5ZYpBCrWvHU5nT22lIlQYrN9lB/MCsgrtwE
	 lGGXErBLKumX7fSm8vfts8KdM7yhx5ob0DbOK+PLW1c2kgHAfknm8gK5Mi6joYwtAm
	 Jb1Bqu+2a6oMEQonS1Zb4xGTVmTKo09fvXKPq30R4zplA2dHcMnEX/nXRTeEhUQB5v
	 Px7gB++ynrn1g==
Message-ID: <sashiko-outbox-261655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/14] ASoC: qcom: lpass-platform: fix the interrupt
 handlers race with close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-11-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
 <20261210-topic-sm8650-lpass-cpu-fixes-v1-11-b90ed214e5f3@linaro.org>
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
Date: Thu, 10 Dec 2026 16:44:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: qcom: unmarked substream writes in open() race with IRQ
  READ_ONCE()
- [Low] ASoC: qcom: missing HDMI and inaccurate core Fixes trailers in
  commit
--

commit 77b2d0c855bbaf4da6e9a1af24806f3936468cb5
Author: Neil Armstrong <neil.armstrong@linaro.org>

> ASoC: qcom: lpass-platform: fix the interrupt handlers race with close
>
> The DMA interrupt handlers read the substream pointer twice without any
> locking while lpass_platform_pcmops_close() clears it, and nothing waits
> for a running handler before the substream runtime is freed, so a late
> period interrupt can pass a NULL substream or use a freed runtime.
>
> Load the substream once in the core LPAIF, HDMI, RXTX, VA and WSA
> interrupt handlers, clear it with WRITE_ONCE() in close and wait for a
> running handler with synchronize_irq() before releasing the DMA channel.
>
> While at it, check the irqstat register read in the RXTX and VA
> handlers like the other ones.
>
> Fixes: c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver")
> Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
> Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA int=
erface")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

[Severity: Low]
Are the Fixes tags complete and accurate?

This patch also fixes the HDMI substream race in lpass_platform_hdmiif_irq()
and lpass_platform_pcmops_close(), so it appears to be missing:

  Fixes: 7cb37b7bd0d3 ("ASoC: qcom: Add support for lpass hdmi driver")

In addition, c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver") had
neither a substream[] array nor lpass_platform_pcmops_close().

The per-channel substream[] double-read came from 4f629e4b8705 ("ASoC: qcom:
Add ability to handle interrupts per dma channel"), and clearing it in close
came from 022d00ee0b55 ("ASoC: lpass-platform: Fix broken pcm data usage").

> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platf=
orm.c
> index 7a264b0abf458..a4bfdb15f8bd2 100644
> --- a/sound/soc/qcom/lpass-platform.c
> +++ b/sound/soc/qcom/lpass-platform.c

[ ... ]

> @@ -1202,10 +1212,10 @@ static irqreturn_t lpass_platform_lpaif_irq(int i=
rq, void *data)
> =20
>  	/* Handle per channel interrupts */
>  	for (chan =3D 0; chan < LPASS_MAX_DMA_CHANNELS; chan++) {
> -		if (irqs & LPAIF_IRQ_ALL(chan) && lpaif->substream[chan]) {
> -			rv =3D lpass_dma_interrupt_handler(
> -						lpaif->substream[chan],
> -						drvdata, chan, irqs);
> +		struct snd_pcm_substream *substream =3D READ_ONCE(lpaif->substream[cha=
n]);
> +
> +		if (irqs & LPAIF_IRQ_ALL(chan) && substream) {
> +			rv =3D lpass_dma_interrupt_handler(substream, drvdata, chan, irqs);
>  			if (rv !=3D IRQ_HANDLED)
>  				return rv;
>  		}

[Severity: Medium]
Does hoisting READ_ONCE() above the channel interrupt mask check introduce a
data race with lpass_platform_pcmops_open()?

Previously, the short-circuit && checked LPAIF_IRQ_ALL(chan) first, so an
interrupt on an active channel did not read inactive channel slots.  Now all
five handlers (LPAIF, HDMI, RXTX, VA, and WSA) unconditionally load every
substream[chan] slot on every interrupt.

Meanwhile, lpass_platform_pcmops_open() still writes substream[dma_ch] using
unmarked plain stores across all five interfaces, and does so before setting
data->dma_ch, resetting LPAIF_DMACTL_REG, and configuring runtime hwparams:

CPU0                                 CPU1
lpass_platform_pcmops_open()
  /* channel B */
  substream[B] =3D substream;          lpass_platform_lpaif_irq()
                                       /* IRQ for active channel A */
                                       READ_ONCE(lpaif->substream[B])
                                         <-- data race with plain write
  data->dma_ch =3D B;

Opening a stream while another channel on the same controller is streaming
triggers a KCSAN data race and permits store tearing.  On HDMI, because
LPAIF_IRQ_HDMI_METADONE is not channel-specific, a concurrent interrupt can
pass a torn or uninitialized substream to lpass_dma_interrupt_handler().

Publishing substream[dma_ch] with WRITE_ONCE() after open initialization
succeeds, and checking the channel IRQ mask before READ_ONCE(), would avoid
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-sm86=
50-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org?part=3D11
