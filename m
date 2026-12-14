Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248418;
	b=uj66OXhkVjSaoKPcUqHdH96QuAerD9oFbtzql57ITKKBGRuLAQMsNRsAxAgiJUKxYH7l
	 p3wMln1AxbPNrKE5EMzaugGACFCYxqtRED9XDp41gzvDIfm+w4ylOP/AJUfH5QfrUFhh/
	 87oY7Zbd+hEQDaMdU+oSg+r8J5m8DCnWLL0XqeZSGtqPuqsKVNtNVbnl0MvFZU6hjnRp0
	 kO3UeTrVHOHDN8G1bwg+tykk02f0A6fECqt8LasfBQRL9uW+uSQDN7HwQfD6+8Gi+ACwZ
	 oR1/1zdQIAdkCyeCEbXmLoRYBrDP+zYxBn/vMMDh14+z9BYXMYcRVz4xndKscNBdXBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=weisX++V4+ggew7Lb6q/0cAgiB57o9F1eP6tqmYN+7o=;
	b=Ok9JzuOSUBii1zXLjxWp60MKt7W26JZ+mfQv9BCVrgxhkZrfjJfTH2AnKU8hXBw+PocP
	 HqetHRxJjqS2j39grfow69szlDGsegVc+0WVrGQg3mCqXa+y3Zr+kWz3oYlrN+Vao5PJW
	 OHmrdiJcZNRNnxO/A+u+c3/6NZWEX9ytQBu4gpZ2D1FWFvs55Ej8zUdRsacyTKScZqGoU
	 rrQcpjlvKN9ua4a9K0QPaXl1//J4tdESiwL5kkBM+yRvkWth6MqDCvS60JzqVfJl9dQyT
	 5d19ihACJMmxNAbyn2Paf3nGOUGd+KyFMMn0mRovzb9GEJ3Kp22EchtAkUlaGS6zvfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEN1qpN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A38606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEN1qpN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F551F01563;
	Mon, 14 Dec 2026 11:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248418;
	bh=weisX++V4+ggew7Lb6q/0cAgiB57o9F1eP6tqmYN+7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aEN1qpN1k6uLfb2rz5edh9J+ZEM2rZlZ6jXxX6Q0uKhpC4tNKAWJfdTYY5JSiV0rO
	 tPpU3grRM11Hwb+6PeQxqCDoLi1ydSQ0b/RTPD3rarx+/oFmfB41SiIetXu4ToXUYB
	 X2jWvVnw0xYYdjLdFvyY4kfoaIAY0lJNQJnpFlUXFrSCgElRMC4UWHnVYMdFIwqaCA
	 zqIR83CrN2ypCfhl1fubnbuX0rV4ETv9LMSsKCIeZv6ry0UoBWgPmvOj3Lgl3ItuDY
	 Ar4B4aAPlIrOtG77aLVYV5xlpfDLJ9AISgX//CG/BaLndEaDLvRNEWO9eyYVSY0q5Z
	 FisOfxDafhphg==
Message-ID: <sashiko-outbox-268456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM
 reference in IRQ handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214112640.532744-2-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
 <20261214112640.532744-2-phucduc.bui@gmail.com>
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
Date: Mon, 14 Dec 2026 11:40:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rockchip: level-triggered fsync IRQ storm during
  RPM_SUSPENDING
- [Low] ASoC: rockchip: missing Fixes trailer for bug-fix commit
--

commit f89dca5816e8f8c6a077b237c7c1d91074ee821e
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
>
> The SAI IRQ are shared, so the handlers may run while the device
> is runtime suspended, when the regmap is cache-only.
>
> Take a runtime PM reference with pm_runtime_get_if_active() in
> handler and return IRQ_NONE if the device is not active. This also
> prevents the device from suspending while a handler is running.
>
> Tested-by: bui duc phuc <phucduc.bui@gmail.com>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
This fixes a bug where the shared IRQ handler accesses registers while
the device is runtime suspended.  Should this include:

  Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) dr=
iver")

> diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockc=
hip_sai.c
> index 866b68cc706c1..d3f7ecb4ed92d 100644
> --- a/sound/soc/rockchip/rockchip_sai.c
> +++ b/sound/soc/rockchip/rockchip_sai.c
> @@ -1353,6 +1353,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void =
*devid)
>  	struct rk_sai_dev *sai =3D (struct rk_sai_dev *)devid;
>  	struct snd_pcm_substream *substream;
>  	u32 val;
> +	int pm_ret;
> +
> +	pm_ret =3D pm_runtime_get_if_active(sai->dev);
> +	if (IS_ENABLED(CONFIG_PM) && pm_ret <=3D 0)
> +		return IRQ_NONE;

[Severity: Medium]
Can this cause a level-triggered IRQ storm during runtime suspend in
slave mode?

rockchip_sai_prepare() enables the fsync lost and error interrupts, which
stay armed across stop and shutdown until rockchip_sai_runtime_suspend()
disables them.  rpm_suspend() sets runtime_status to RPM_SUSPENDING first,
so pm_runtime_get_if_active() returns 0 in that window:

rpm_suspend()
  __update_runtime_status(dev, RPM_SUSPENDING)
  rpm_callback(rockchip_sai_runtime_suspend, dev)
    <hardirq>
      rockchip_sai_isr()
        pm_runtime_get_if_active(sai->dev)  /* returns 0 */
        return IRQ_NONE;  <-- level IRQ stays asserted, re-fires

If an external clock provider stops FSYNC as runtime suspend begins, the
level-triggered IRQ can preempt rockchip_sai_runtime_suspend() before it
disables fsync detection.  Returning IRQ_NONE without clearing or masking
it causes an IRQ storm until the IRQ core disables the shared line.

Disabling fsync detection on stream stop or shutdown (and synchronizing
in-flight IRQs before suspend) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112640.5327=
44-1-phucduc.bui@gmail.com?part=3D1
