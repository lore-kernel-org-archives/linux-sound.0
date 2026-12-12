Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088068;
	b=OnB2QgPUgeVT+pOQpgEDPBdKRFz6eEYDd/vs5LugPlOssRjoeIINqdgucvr8PqyNGZgu
	 quCYF5mcVnoY4tFvwVDYhrZyZ6DRqPeeRHBVtCoQqM3k3m2R5Aje5+85QOJHOB2I+Lz4b
	 TW51uy+xim4brdvD4Vo+3MEAzCjv6ucFvM0Abmy8Iagaeez6fqc5ypyfKQaWwZ6H6uTcr
	 mV6k56MD7eymrq9OCTNyNULyL56FL7p4lYfpx+ggc/sGaUnnMOanfyLHhz5wrXntdgQlK
	 rZtEa3jnzaB4tEe3aSvViXHTXqYP2S4XoNGTDvzBwv/lFOb9xpE08sUBDUNpFWgGjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IaGUTirjabr9NRQ6Yd2xueR/VsBqAgbBM9btuZfOmU8=;
	b=1axAxYsG2ns8O9AU20JXfcotReHFGkupaQ4gwjlE62J5U3mT8hLbtKJElYZv05KrWYbv
	 lQFZsRjstwXWlwnrQEN+1r+gE9HYgBTa92uGRH+YgeDo49vZDAZwsd1KTWtoLA6DmlYkD
	 NQQsg0WRnpQnEv9eKhIx3K0mtPqkNGCOU/TbVtDtV5KpYFzuNqkd7/31xF8d8qquiLGk5
	 QAOGcqGEI3t7mq8WhGuawA2YTvvcwZZRrzvoDcG/WvL/e51bGh7z8FSxr/2yBJLJfGlCX
	 EWWM1f8tJJ/AI8JHMC6EKzJbq8PC1+hU6J4KTOZ/VqlSbeGohXhZuCVPU+L1gZWQo7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln2M6dHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9D3606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 15:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln2M6dHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965CD1F00936;
	Sat, 12 Dec 2026 15:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088067;
	bh=IaGUTirjabr9NRQ6Yd2xueR/VsBqAgbBM9btuZfOmU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ln2M6dHXHxILtQWBs7dcA32L3sJCWlZjF17I4mhl9Cio/FusK7Oqg73lCHtI1lONP
	 zZt2iJ7TB8JDOsnAPO6UHrkhy5v+nOSTl6ISh6onPg6SR/ygqSV68Vz6zhM2WvC3K/
	 op7rMdlSzcFe66RAPGBuz3KCLL6u6fdtu/Z8trC599n3n9BQL76b5PkARIzlsJUv0l
	 kHLn3tvyZaywSXBZzoB2Id/C6vuHyTR0WbEB3ErM8RLtni4ClEV8j3LLWebYEeVu3B
	 1tOqcjj0qCNv7ik+JjUscgy5rUqOPMXxVUbklfMt0s0aUaqeB16Tug84s+zpRd2Jvj
	 EKpC+pm1bTkKg==
Message-ID: <sashiko-outbox-265700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] soundwire: qcom: unmask a wake IRQ masked during
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopi Chandra Sekhar Reddy Kanala" <gopi.kanala@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-2-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
 <20261212-qcom-swr-system-sleep-v3-2-b4d5d0237c39@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 15:07:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: qcom: TOCTOU race in swrm_resume() can unmask
  wake_irq while active
- [Low] soundwire: qcom: missing Fixes trailer for commit 04d46a7b3837
--

commit f3bce4185cb05967f09e4d406e4a0c440dbf27e0
Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

> soundwire: qcom: unmask a wake IRQ masked during system sleep
>
> The wake IRQ handler cannot resume the controller while runtime PM is
> disabled for system sleep: pm_runtime_get_sync() returns -EACCES and
> the handler only masks the wake IRQ.
>
> The PM core disables runtime PM from suspend_late to resume_early, and
> device interrupts are resumed before resume_early. If a peripheral
> signals a wake while the controller is runtime suspended across system
> sleep, the wake IRQ fires in that window and gets masked. Nothing
> unmasks it until the controller is runtime resumed for another reason,
> so the wake is never serviced and later wakes are missed as well. With
> a WCD93xx headset codec on the bus, jack and button events are lost.
>
> Add a system resume callback, which runs after runtime PM is enabled
> again. Wait for a wake IRQ handler that may still be running, and then,
> if the controller is runtime suspended with its wake IRQ masked, unmask
> it. The peripheral keeps the data line high until the bus clock
> restarts, so the wake IRQ fires again and the handler resumes the
> controller.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-240601@kernel.org
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm=
.com>

[Severity: Low]
This fixes a bug introduced when in-band wake interrupt support was added.
Should this include:

  Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt supp=
ort")

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index ef4fc95cc4acc..fdea800f3a4e8 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c
> @@ -2202,7 +2202,22 @@ static int swrm_runtime_suspend(struct device *dev)
>  	return 0;
>  }
> =20
> +static int swrm_resume(struct device *dev)
> +{
> +	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);
> +
> +	if (ctrl->wake_irq > 0) {
> +		synchronize_irq(ctrl->wake_irq);
> +		if (pm_runtime_status_suspended(dev) &&
> +		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
> +			enable_irq(ctrl->wake_irq);
> +	}

[Severity: Medium]
Can this race with a concurrent runtime resume and leave ctrl->wake_irq
unmasked while the controller is active?

device_resume_early() re-enables runtime PM before swrm_resume() runs, so
the runtime PM status can change concurrently and
pm_runtime_status_suspended() cannot be trusted without synchronization:

CPU0                              CPU1
swrm_resume()
  synchronize_irq(ctrl->wake_irq)
  pm_runtime_status_suspended()
    /* true */
                                  pm_runtime_get_sync(ctrl->dev)
                                    swrm_runtime_resume()
                                      disable_irq_nosync(ctrl->wake_irq)
                                      /* status becomes RPM_ACTIVE */
  irqd_irq_disabled(...)
    /* true */
  enable_irq(ctrl->wake_irq)      <-- unmasked while active

The same happens if ctrl->wake_irq was already masked during sleep and
CPU1 finishes swrm_runtime_resume() before CPU0 calls enable_irq().
Leaving the level-high wake IRQ unmasked while active causes spurious wake
interrupts and runtime PM churn until the handler masks it again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-qcom-swr-s=
ystem-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com?part=3D2
