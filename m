Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506537;
	b=OENgTNy+4FzorGKtuBMtvz1ee1gPpgNnAu0XaLUGON5V+H3KWJ9kVz59LIzHtqJApe3I
	 GUCjeP5QHcJZ40dBtEPRyP8gHUCmRkHWgZxOb31MxTORwAhvusNsHZDl+1h3glbPPAQ2g
	 VwGw+GjLIrLOT6AipqELMdFDpLUpqA5hUocK8EK4T3/IZmjQ8zzlqtgsdGeFp5tE3TDEg
	 lIjysBnTsbFsyByXnxrZjMGwFjLe3T0yCAUd22+SQyJqE9ydrw1Byb9K3Z7+nNhAffcdf
	 hgxAreRfY76AdR58EBMNCSmn1NFBNiUjLVGG2Fvgk7xJLxLbNy/M5mx4B84ztMCUFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L9NH4dBNVo9kmOk3CeHYoAQBu/VNNFx3hcEzt+TU4og=;
	b=wZFzMmlyCqz6y/Day2wDR/DYo9gt68Sx5FQVEOCS5UgryJ9cf5LkXg4yB+gkCkbA4it8
	 El4LN/1QAC98fjh3YN4JtvpW/ZPihiY4vCZmXe+jm785FtrJEdIWejpiYydCgKG+UYfvy
	 PQAoCHP7OByOhUfQkfWR2Z6N1I7hFUvq3/UwMmwz0w85gkpZgdSZehx0UXE146rRm5oYv
	 pdqw25oXqeluHoNpJWkQQtYBF2cJWCGebPRXT4cZElKLZpEQ9M62FcNyoah81EBRcSKXM
	 pSm8Oj7QRW5A0fixGh8s/PjIzrB0dYA++2OQM0WnzMDkQ7R6YlETFL/RFmYcJOjC7Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYrBYfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED89606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYrBYfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C4B1F00936;
	Thu, 17 Dec 2026 11:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506537;
	bh=L9NH4dBNVo9kmOk3CeHYoAQBu/VNNFx3hcEzt+TU4og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYYrBYfJDGNqgCP6FfbK3kd4egP0TRmSZmBey828Ah2cHJ/ZtLAPt4GokFig1gRnv
	 OG2BlKAHaY0IDsvL+9h8MRRNZDJpF+1xWZoyUmEGCo35/wwlQ+i+tLsioOMsqOA66x
	 2L3GCV1ij38jvIXKNeUOsB9n4RJlsXBntKODCJnn8pUQywpkE0mZP8Iev+CKt7UfNZ
	 iCZSxPrNj2Z+JP9wMoPgItpoxUDzmCyWOmsw+ihPZ7t+jO5AY+MQWnzZgc/jh4D0W9
	 iVd9YaWhXF4JnBhu6O8c3dMHah/tbCpzW1lG2/Mq40cyLBenOYUdKbK1H0oPeA9Pvc
	 S8VYPtARpz1PA==
Message-ID: <sashiko-outbox-275127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 14/23] soundwire: amd: pm_runtime guard in remove
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-15-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-15-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:22:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: amd: racy pm_runtime_enabled() check in
  amd_sdw_manager_remove()
- [Low] soundwire: amd: commit message misstates
  platform_device_unregister() PM flow
--

commit a53c84b4d76d9f462fe0d5623dbe8bc7bf0a250a
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: pm_runtime guard in remove path

This commit guards pm_runtime_disable() in amd_sdw_manager_remove() with
pm_runtime_enabled() so runtime PM is only disabled if it was enabled.

> Guard pm_runtime_disable() so it is only called when runtime PM
> was actually enabled. amd_sdw_manager_start() calls pm_runtime_enable()
> only at the very end, after several fallible hardware init steps. If
> sdw_amd_startup() fails mid-loop (one manager started, the next fails
> before pm_runtime_enable()), sdw_amd_exit() triggers
> platform_device_unregister() for all managers. Calling
> pm_runtime_disable() on the partially-started manager finds
> disable_depth already at its initial value of 1, silently increments it
> to 2 and returns without a warning, so a later pm_runtime_enable() would
> only bring it back to 1 and leave runtime PM disabled. Use
> pm_runtime_enabled() to skip the call when it was never paired with an
> enable.

[Severity: Low]
Is the commit message accurate about how the unbalanced
pm_runtime_disable() affects a later pm_runtime_enable()?

platform_device_unregister() calls platform_device_del() (which runs
pm_runtime_remove() -> __pm_runtime_disable() unconditionally) and frees
the device via platform_device_put().  No later pm_runtime_enable() can
run on that struct device.

Keeping disable_depth at 1 across amd_sdw_manager_remove() instead matters
when the driver is unbound and rebound to the same struct device without
deleting it, such as under CONFIG_DEBUG_TEST_DRIVER_REMOVE in
really_probe() or via sysfs unbind/rebind.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 08790454a9197..40257a8d5884f 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1265,7 +1265,8 @@ static void amd_sdw_manager_remove(struct platform_=
device *pdev)
>  	struct amd_sdw_manager *amd_manager =3D dev_get_drvdata(&pdev->dev);
>  	int ret;
> =20
> -	pm_runtime_disable(&pdev->dev);
> +	if (pm_runtime_enabled(&pdev->dev))
> +		pm_runtime_disable(&pdev->dev);
>  	amd_disable_sdw_interrupts(amd_manager);
>  	cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>  	cancel_work_sync(&amd_manager->amd_sdw_work);

[Severity: Medium]
Can this unlocked pm_runtime_enabled() check race with
amd_sdw_manager_start() and leave an unbound device with runtime PM
enabled?

pm_runtime_enabled() reads dev->power.disable_depth without
dev->power.lock, and sdw_amd_startup() calls amd_sdw_manager_start()
without device_lock() after platform_device_register_full() has already
exposed sysfs unbind:

CPU0                                CPU1
sdw_amd_startup()
  amd_sdw_manager_start()
    pm_runtime_use_autosuspend()
    pm_runtime_set_active()
                                    sysfs unbind
                                      amd_sdw_manager_remove()
                                        pm_runtime_enabled() =3D=3D false
                                        /* skips pm_runtime_disable() */
    pm_runtime_enable()
                                      device_unbind_cleanup()
                                        pm_runtime_reinit()
                                          pm_runtime_enabled() =3D=3D true
                                          return;  <-- skips reset

Because sysfs unbind does not delete the platform_device, the unbound
device stays RPM_ACTIVE with use_autosuspend set and disable_depth at 0,
keeping the parent ACP PCI device's child_count elevated and blocking
parent runtime suspend.

The unlocked read of dev->power.disable_depth is also a data race against
pm_runtime_enable() in amd_sdw_manager_start(), and against
device_suspend_late() -> pm_runtime_disable() when sof_probe_work tears
down on error during system suspend.

Tracking runtime PM enablement with a driver-owned flag serialized between
amd_sdw_manager_start() and amd_sdw_manager_remove() would avoid relying
on pm_runtime_enabled().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D14
