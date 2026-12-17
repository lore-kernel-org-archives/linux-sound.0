Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506378;
	b=lIfJoMT8Im2LnLKwPLyMR8LZLNnC+D0Gg6p6q8+KaO1UJWwBL6jFtWLTlC3TNzJ1IHyK
	 uKD96CXf36/irh5KUuCoPpUkEs2Bxads0/1z+A/wAURY6ncXqN+Gl+JJGi+ex6XygwB+6
	 eW9Leqv8QAqESAoivcujJm52Q6g9WYucmOpURMTw0NJ0JIcNfUDOjJmazBlUMftZQvBMJ
	 L9KcJ1t1/cYxDGOJ75o+F06GDtjAAgM/cYdVxIME9Xw2X1Gl+1OvS1YQns1UsyGHzrAsE
	 euuKmnN04LxCMuYDsemOPcXbjsbg2HELZV9HQwBKiiAPw7v7sOokpceGF7+Zkw+OdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ek5eL7gpCU6Vhta2hy5BNOEVSGCjqsvlUvAZkw8yv+g=;
	b=hvwKLSo7Ax8PZm5SzKdU5fg8usNpe1DB6NvlJZG6AdPNywUhQEQW/yeur5a4fJ6RDi1S
	 LL4/AAL3vF1k2zz56L0TldLtWc7nTfHb8XALGHlT645xOX+U5qMxenkbiSN/7LzFNMI3V
	 E1veBrotx4PaFx2kkxtDU0tta/lf9F9DYOIhpGi6vSxkRTiPoXSo9nCrrnhsDP0aXDGzf
	 CCYCnC91Ya816AzKXEWz5C26wI7gnUgAoeuZjpXHF2uIrFHBnVkfQ6cjIqNkmiCB4m6GA
	 rC2j/Ikuf2gogiIQrCLoW8uBxC7hE10Og3ix9WsWBEqLhg5vcT+T4kH8vi4o7SoaH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS8ubVUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D29606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OS8ubVUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9A81F00936;
	Thu, 17 Dec 2026 11:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506378;
	bh=ek5eL7gpCU6Vhta2hy5BNOEVSGCjqsvlUvAZkw8yv+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OS8ubVUgLbh8e+FjwD1hrpwErSQJTU8U6DcncO2Kk8H32jLyKnSdD1ZrViB1A7c+R
	 9f0+uDC5k0MTvUPHmgXKdT3YVV58Fh0bhEZ0xzfioE7NvgHAd5AUG/JDKL+vZF4+Rl
	 RBkj7KFt06G9pmEs0YeGZlj3Y2PUUz/d/MNlWPII7+AcyJflmim8U+KM+IntmL9brX
	 kyfHPQ24UI94TlzBTjYWHLEOa54OzoL3OnGGTt7YSqkAl65gk7Q8duwHyVqPbxY8GN
	 KCc0QWHCuAhqX/5GWmhP0zOQAsh6RGnky/smuyosaQdE5sVIFng5C3xtRxK5bS8qI0
	 a0w3K7QRhgPZA==
Message-ID: <sashiko-outbox-275121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 12/23] soundwire: amd: fix work drain ordering in
 remove path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-13-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-13-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:19:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: amd: in-flight parent IRQ UAF race in
  amd_sdw_manager_remove()
- [Medium] soundwire: amd: posted MMIO mask writes and missing IRQ sync
  in remove
- [Low] soundwire: amd: Fixes tag omits introducing commit 65f93e4096a0
--

commit b4948288c50d669c70e30d381a10340500c28006
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

> soundwire: amd: fix work drain ordering in remove path
>
> amd_sdw_manager_remove() cancelled amd_sdw_work but not
> amd_sdw_irq_thread. Since amd_sdw_irq_thread() calls
> schedule_work(&amd_sdw_work), an in-flight irq_thread item can
> re-queue amd_sdw_work after its cancel returns, defeating the
> cancellation.
>
> Fix by calling amd_disable_sdw_interrupts() first to quiesce the
> hardware IRQ source, then cancel_work_sync() for amd_sdw_irq_thread,
> then cancel_work_sync() for amd_sdw_work. The existing
> cancel_work_sync(amd_sdw_work) is also moved to after
> amd_disable_sdw_interrupts() so that any work item queued between the
> old cancel position and the interrupt disable cannot escape draining.
>
> synchronize_irq() is deliberately not used before the
> cancel_work_sync() calls. Once SoundWire interrupts are masked, no new
> IRQ deliveries can occur. An IRQ handler already in flight may still
> queue amd_sdw_irq_thread, so cancel_work_sync() is used to drain both
> amd_sdw_irq_thread and any amd_sdw_work items it may have scheduled.
> This fully quiesces the driver workqueues, making synchronize_irq()
> unnecessary.
>
> Fixes: f93b697ed98e ("soundwire: amd: cancel pending slave status handlin=
g workqueue during remove sequence")
> Reported-by: Lee Jones <lee@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-9890e8dc-4b7d-44d3-bfb0-171dc421e=
28c
> Tested-by: Deep Harsora <deep.harsora@dell.com>
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

[Severity: Low]
Commit f93b697ed98e ("soundwire: amd: cancel pending slave status handling
workqueue during remove sequence") was only a partial fix; both
amd_sdw_irq_thread and amd_sdw_work were originally introduced without
remove-path cancellation in 65f93e4096a0 ("soundwire: amd: add SoundWire
manager interrupt handling").

Citing only f93b697ed98e prevents older stable branches that lack that comm=
it
from picking up this fix automatically.  Should this also include:

  Fixes: 65f93e4096a0 ("soundwire: amd: add SoundWire manager interrupt han=
dling")

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 60980d616b094..b3ac32cfdaa17 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1266,8 +1266,9 @@ static void amd_sdw_manager_remove(struct platform_=
device *pdev)
>  	int ret;
> =20
>  	pm_runtime_disable(&pdev->dev);
> -	cancel_work_sync(&amd_manager->amd_sdw_work);
>  	amd_disable_sdw_interrupts(amd_manager);

[Severity: Medium]
Can posted MMIO writes in amd_disable_sdw_interrupts() still allow a
SoundWire interrupt to fire after this call returns?

amd_disable_sdw_interrupts() updates ACP_EXTERNAL_INTR_CNTL(instance) via
amd_updatel() and writes zeros to ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7,
ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, and ACP_SW_ERROR_INTR_MASK with no
trailing readl() to flush the posted PCIe writes to hardware.

During a direct sysfs unbind of amd_sdw_manager (permitted because
amd_sdw_driver does not set suppress_bind_attrs), the parent PCI IRQ handler
remains active and can receive a late interrupt before the mask writes reach
the ACP hardware, scheduling amd_sdw_irq_thread after cancel_work_sync()
returns and causing a use-after-free once device_unbind_cleanup() frees
amd_manager.

Adding a trailing readl() in amd_disable_sdw_interrupts() would ensure the
interrupt mask writes reach hardware before work draining begins.

> +	cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +	cancel_work_sync(&amd_manager->amd_sdw_work);

[Severity: Medium]
Can an in-flight parent PCI IRQ handler still queue amd_sdw_irq_thread after
cancel_work_sync() returns, causing a use-after-free on amd_manager?

CPU0                              CPU1
                                  acp63_irq_handler()
                                    amd_manager =3D dev_get_drvdata(...)
amd_sdw_manager_remove()
  amd_disable_sdw_interrupts()
  cancel_work_sync(&amd_sdw_irq_thread)
  cancel_work_sync(&amd_sdw_work)
                                    schedule_work(&amd_sdw_irq_thread)
  sdw_bus_master_delete()
device_unbind_cleanup()
  devres_release_all()
  dev_set_drvdata(dev, NULL)
                                  kworker: amd_sdw_irq_thread()
                                    dereferences amd_manager
                                      <-- use-after-free

cancel_work_sync() only drains work already queued or running and leaves the
work item enabled on return; it does not wait for an in-flight parent IRQ
handler (such as acp63_irq_handler() in sound/soc/amd/ps/pci-ps.c or
acp_irq_handler() in sound/soc/sof/amd/acp.c) that has already fetched
amd_manager via dev_get_drvdata().

Because amd_sdw_driver does not set suppress_bind_attrs, direct sysfs unbind
can invoke amd_sdw_manager_remove() while the parent PCI IRQ handler is sti=
ll
registered, and device_unbind_cleanup() frees devm-allocated amd_manager in
devres_release_all() before clearing drvdata.

For the same reason, the commit message's statement that cancel_work_sync()
drains an in-flight IRQ handler and makes synchronize_irq() unnecessary is
inaccurate.  Using disable_work_sync() or synchronizing with the parent IRQ
(or setting suppress_bind_attrs if independent unbind is not supported) wou=
ld
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D12
