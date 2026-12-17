Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500580;
	b=UjHOR1PMQFTgprj8j8LgFTFRlvy/RhhtJbTG5sdJrp46O6nhS1NaGtpXuFo15f+S5G5p
	 mNsdOUDw4Zhgde+PTes1Yr1jSo7LjYYqYWcx7v+/akkjeNLLEnRck4nnK+d+1ra5NxQ8I
	 KIOEn+G9BOoB2ShrEsYAYf0Bf2Wai4VIDsIG8yo3uiHobJ3p/XAaSFkpabF+X87RfkOD9
	 uHy4gV1KpLEXej4zYKvk84Y50mTHg5V4Qu8QAWQV8h3mWLsxNIfwI+kOAjpduG8I0UUyM
	 LjSU2Jtr+hk6Pm2Y/l+EFcqD3NT8PeUMbBH/gFoHOEUj52h9AMquUGxZlewRYnE397g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oYQps7GF19wgtmUFX4QoP41lkTRzYO3MFDizypgSFOQ=;
	b=XHlBvZbcLptVvm5FtT/+C7YL5AB+0WteQQCmxaP0O5Ha/FxDOQ4ePntW7gEdffQoutxD
	 2xZcnK8qIfKp2ljMWJutMw8lq3H1uk+dujhqJP4tSS8pr8ixB3Yk262FzzvqxRjMaR7TX
	 BNh8JHNyq2DSNgIGOMaYmqqOQd/C2k9h2LQ0+FT9sjhKSVfgff4+Cj2SGa0smlC9IELnc
	 8Y8Qix1eSb6z1CKsKpRrtppQS1rH0kO5sNx615CIqGrS8iAodTSVQAy2nALDM+7gpE++Y
	 F7uSIIML/EZlYfyYDVLQwwD3MKMMB1BBr6aZXpxO7uLQpDwxRPnNfLtEoy+YjvwUkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCP8dmT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6293E606A31D;
	Thu, 17 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCP8dmT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2831F00936;
	Thu, 17 Dec 2026 09:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500579;
	bh=oYQps7GF19wgtmUFX4QoP41lkTRzYO3MFDizypgSFOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bCP8dmT5QPUPjDbvQk+LPMV20o+CbMU6OOJ4ueK8oYpDNzg9+3eCVPdOUJVwbB1Z6
	 hyiWfY+hLXEf5mFzihy/z/VqTICMIRhKt28icxX3Iu/0LDIWFWmHuCFuQiapubYeo+
	 winKasyY7CCjK443+fy4NojrkRTkqZudgfZwPk2UsO6X6sOmc3IefzBsz0irO9QX22
	 djtFxh6FQz389XXwkZe9Bs3BNe2WPxIQslZFCQ4h1yvsXpDzpo7YUp5QowhqEkq39f
	 KKGA54dXi9BN9jK3zfHJR873fXJVr45JZ0vZiF80fvFUepdqoI9KOTbeyjMO2lso0Z
	 HlaVD/8uVV3Vw==
Message-ID: <sashiko-outbox-274912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/15] ASoC: qcom: lpass-platform: fix the interrupt
 handlers race with close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-12-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
 <20261217-topic-sm8650-lpass-cpu-fixes-v2-12-e7923adc2ccc@linaro.org>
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
Date: Thu, 17 Dec 2026 09:42:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: qcom: missing release/acquire ordering when publishing
  substream in open()
- [Low] ASoC: qcom: inaccurate Fixes tag c5c8635a0471 in commit message
- [Low] ASoC: qcom: regmap_read() errno stored in irqreturn_t rv in CDC
  DMA IRQs
--

commit c675db0d2d502898719f90535228d450de9c1501
Author: Neil Armstrong <neil.armstrong@linaro.org>

> ASoC: qcom: lpass-platform: fix the interrupt handlers race with close
>
> The DMA interrupt handlers read the substream pointer twice without any
> locking while lpass_platform_pcmops_close() clears it, and nothing waits
> for a running handler before the substream runtime is freed, so a late
> period interrupt can pass a NULL substream or use a freed runtime.
>
> Load the substream once with READ_ONCE() in the core LPAIF, HDMI, RXTX,
> VA and WSA interrupt handlers, only for the channels with a pending
> interrupt, clear it with WRITE_ONCE() in close and wait for a running
> handler with synchronize_irq() before releasing the DMA channel.
>
> Open also published the substream before the channel and the runtime
> were initialized, and left it set when failing, so publish it with
> WRITE_ONCE() once open succeeded.
>
> While at it, check the irqstat register read in the RXTX and VA
> handlers like the other ones.
>
> Fixes: c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver")
> Fixes: 7cb37b7bd0d3 ("ASoC: qcom: Add support for lpass hdmi driver")
> Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
> Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA int=
erface")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

[Severity: Low]
Commit c5c8635a0471 ("ASoC: qcom: Add LPASS platform driver") did not
have the per-channel substream[] array, the double-read in
lpass_platform_lpaif_irq(), or the open/close substream slot handling.
Those were introduced in 4f629e4b8705 ("ASoC: qcom: Add ability to handle
interrupts per dma channel") and 022d00ee0b55 ("ASoC: lpass-platform: Fix
broken pcm data usage").  Should the c5c8635a0471 Fixes: tag be replaced
with:

  Fixes: 4f629e4b8705 ("ASoC: qcom: Add ability to handle interrupts per dm=
a channel")
  Fixes: 022d00ee0b55 ("ASoC: lpass-platform: Fix broken pcm data usage")

> diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platf=
orm.c
> index 7a264b0abf458..e77103702b925 100644
> --- a/sound/soc/qcom/lpass-platform.c
> +++ b/sound/soc/qcom/lpass-platform.c

[ ... ]

> @@ -376,6 +377,13 @@ static int lpass_platform_pcmops_open(struct snd_soc=
_component *component,
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * Publish the substream to the interrupt handlers only once the
> +	 * channel and the runtime are initialized.
> +	 */
> +	if (slot)
> +		WRITE_ONCE(*slot, substream);
> +
>  	return 0;
>  }

[Severity: Medium]
Can a concurrent DMA interrupt handler observe the published substream
pointer before the preceding runtime and channel initialization stores
become visible?

CPU0                                 CPU1
lpass_platform_pcmops_open()
  runtime->private_data =3D data;
  data->dma_ch =3D dma_ch;
  ...
  WRITE_ONCE(*slot, substream);      lpass_platform_hdmiif_irq()
                                       substream =3D READ_ONCE(...);
                                       lpass_dma_interrupt_handler(...)
                                         ... <-- stale or NULL runtime

On weakly-ordered ARM/ARM64 CPUs, WRITE_ONCE() does not order the prior
stores to substream->runtime, runtime->private_data, and data->dma_ch
before *slot becomes visible.  On a shared IRQ line (such as
LPAIF_IRQ_HDMI_METADONE in lpass_platform_hdmiif_irq(), or an uncleared
status bit while another channel is active), a handler reading the slot
with READ_ONCE() can pass substream to lpass_dma_interrupt_handler() and
dereference uninitialized runtime state.

Using smp_store_release(slot, substream) here paired with
smp_load_acquire() in the five interrupt handlers would order the
initialization stores before publication.

[ ... ]

> @@ -1254,16 +1281,25 @@ static irqreturn_t lpass_platform_rxtxif_irq(int =
irq, void *data)
> =20
>  	rv =3D regmap_read(drvdata->rxtx_lpaif_map,
>  			LPAIF_RXTX_IRQSTAT_REG(v, LPAIF_IRQ_PORT_HOST), &irqs);
> +	if (rv) {
> +		pr_err("error reading from rxtx irqstat reg: %d\n", rv);
> +		return IRQ_NONE;
> +	}

[Severity: Low]
Should regmap_read() store its return value in an int rather than
irqreturn_t rv?

regmap_read() returns a signed int errno, whereas rv is typed as
irqreturn_t (an enum with values 0..2) in lpass_platform_rxtxif_irq(),
lpass_platform_vaif_irq(), and the existing lpass_platform_wsaif_irq().
Using a separate int variable for regmap_read() avoids storing negative
error codes in enum irqreturn and passing it to %d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-topic-sm86=
50-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org?part=3D12
