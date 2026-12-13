Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797149514;
	b=PcWeX2bYKnRR2+AlRJpmolhFO3J5BYiAVWPiFbsIy6m2fQDu8207zSrnOt7Kub4jh78V
	 XzM025Kp+fQYX7zN96MAAq/1NZva5tblqyZlsXMQ89srAk2HYonXq9cCeBbUQICK+xkkJ
	 79wwVn3P8U0+wd6FlvpaoYfEFwsxypSAtxG5p6dJDIUFZbICFA/dOcUVDIAHTGI7Y2gze
	 3JDQfWaSvI3OnM3WTVEbhPlx6S5ASjsjIomlvFcoK2tgFFfYEZC4OjXuRrptlXlepBbXJ
	 A+yY0v4WyZnsQqY6/+lJWlBWj1/+I4BWsiSeI8cXdqIGTtGIgV6aNZ6lhiob4TgFJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ShSCu3g/2PwNeVRPwyhYaaNx5w07L7HpAyTHSD4DHpo=;
	b=5AQxtVEDrHnm62kMwNo4pBtXMqAzyrlSuvZdnfOF8TMK4safZTVFeJwqAtVwxH4+Nlfq
	 JD7FWXpnJ326xRn7JEsKjJs8EflQRKzLaYziZS2Tgnrmf32bDgb2BQdvBfMQ1Fdy46Vzq
	 3GTpz7HGthT52Rk/mvvZMTP/tJp1NP8eFOwh4H2PBVP7V9AZVQGkuBSoDwepGefjzGvaw
	 6EJFplEBlnm9aMQx3q6MXFrPuNKbQ6DqBbP1S/XTzEpo97dxmfiliVVMROhzJBFsUytfp
	 TjDfJ8aH2u1fefLVisi6ImmjwgQaM8ruU+HX2bYWpN5yWhR7FwltA0WT/8X2Gnk+Csg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkqFurfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5349A606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 08:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkqFurfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4CD1F01562;
	Sun, 13 Dec 2026 08:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797149513;
	bh=ShSCu3g/2PwNeVRPwyhYaaNx5w07L7HpAyTHSD4DHpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RkqFurfT85LAVTfePdRxNtUF8ohLvfChEcvRjsWxH10gNdEA7tUtK5G13pPF1pCZF
	 xhKVAfvgGLjetNimzXIeuM7+s3Ux5kml54XVHu7ZVbZrlB5RiFnRbQnhTuAp9MbmTh
	 hOXVX70Rm234lx0cm/DwLqEcOkmA968aUjGZwnYySrlPYqAIRHDfmobrFNvCMu64+h
	 Vid8eiXfp1yw03AAOxImNZqAvfiH79FirEi+HlUOM1yfrCNRtfvEOtxihB3L5ePtIS
	 Rvj148LJOIirjCAwGr671Vi1Ka9BB5Ayl1Pew6lSTcTNoNWjOC6+z1sv+V+CqPcFie
	 FWDK+VDsPqx1Q==
Message-ID: <sashiko-outbox-266420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] soundwire: qcom: unmask a wake IRQ masked during
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopi Chandra Sekhar Reddy Kanala" <gopi.kanala@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-3-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
 <20261213-qcom-swr-system-sleep-v4-3-1f94cd0d842d@oss.qualcomm.com>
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
Date: Sun, 13 Dec 2026 08:11:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: qcom: unlocked pm_runtime_status_suspended() in
  swrm_resume()
- [Low] soundwire: qcom: swrm_resume() omits QCOM_SWRM_MM_DEPENDENT
  early exit
- [Low] soundwire: qcom: unlocked irqd_irq_disabled() reads private
  genirq state
--

commit e24f762b84b3be9d8029135017b65a43768023bb
Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

soundwire: qcom: unmask a wake IRQ masked during system sleep

This commit adds a system resume callback to unmask a SoundWire wake IRQ
that was masked while runtime PM was disabled during system sleep, and
serializes wake IRQ mask/unmask operations with a new wake_irq_lock mutex.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index 7c505586aac45..7ca2613a65f6f 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -2200,8 +2213,22 @@ static int swrm_runtime_suspend(struct device *dev)
> =20
>  	usleep_range(300, 305);
> =20
> +	if (ctrl->wake_irq > 0)
> +		qcom_swrm_unmask_wake_irq(ctrl);
> +
> +	return 0;
> +}
> +
> +static int swrm_resume(struct device *dev)
> +{
> +	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);

[Severity: Low]
Should swrm_resume() return early for QCOM_SWRM_MM_DEPENDENT, like
swrm_runtime_suspend() and swrm_runtime_resume() do?

qcom_swrm_probe() requests ctrl->wake_irq before its QCOM_SWRM_MM_DEPENDENT
early return.  If a dependent DT node specifies a wake interrupt,
swrm_resume() can race with a runtime resume and unmask wake_irq while
swrm_runtime_resume() skips wake_irq_lock, leaving it unmasked while active.

>  	if (ctrl->wake_irq > 0) {
> -		if (irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
> +		synchronize_irq(ctrl->wake_irq);
> +		/* a runtime resume masks it under the same lock */
> +		guard(mutex)(&ctrl->wake_irq_lock);
> +		if (pm_runtime_status_suspended(dev) &&

[Severity: Medium]
Can pm_runtime_status_suspended(dev) here race with a concurrent
rpm_resume()?

By the time swrm_resume() runs, device_resume_early() has already re-enabled
runtime PM.  pm_runtime_status_suspended() reads dev->power.runtime_status
without dev->power.lock, while rpm_resume() updates it under dev->power.lock
outside ctrl->wake_irq_lock, causing a data race.

If a concurrent rpm_resume() fails before calling swrm_runtime_resume(), for
example in rpm_get_suppliers() on a multi-master dependent link or in a PM
domain callback, swrm_resume() can miss unmasking wake_irq:

CPU0                                  CPU1
swrm_resume()                         pm_runtime_get_sync()
                                        rpm_resume()
                                          runtime_status =3D RPM_RESUMING
                                          __rpm_callback()
                                            rpm_get_suppliers() -> err
  lock(&ctrl->wake_irq_lock)
  pm_runtime_status_suspended(dev)
    -> false; skips enable_irq()  <-- wake_irq stays masked
  unlock(&ctrl->wake_irq_lock)
                                          runtime_status =3D RPM_SUSPENDED

rpm_resume() reverts to RPM_SUSPENDED without running swrm_runtime_suspend(=
),
leaving the controller suspended with wake_irq masked and dropping later
in-band wakes.  Tracking the suspended state under ctrl->wake_irq_lock in
swrm_runtime_suspend() and swrm_runtime_resume() avoids both issues.

> +		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
>  			enable_irq(ctrl->wake_irq);
>  	}

[Severity: Low]
Does calling irqd_irq_disabled() here (and in qcom_swrm_mask_wake_irq() and
qcom_swrm_unmask_wake_irq()) race with genirq's updates to
irq_common_data.state_use_accessors?

irqd_irq_disabled() reads the private state_use_accessors field without
holding desc->lock, while genirq modifies it under desc->lock with plain
read-modify-write operations in mask_irq() and suspend_device_irq().

Since ctrl->wake_irq_lock already serializes all driver wake IRQ mask/unmask
sites, tracking a driver-owned boolean under ctrl->wake_irq_lock would avoid
both the data race and private genirq state access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-swr-s=
ystem-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com?part=3D3
