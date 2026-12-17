Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507118;
	b=SQNWNFMB4vbka2gHBnyMcwpvRdWdhQyDyaoji/vB3aEol8k/vj+gtsb//F7aJxUmXk3g
	 UWu7UIOrYwEKRAA2XHQfgl02BoeUC63cwFU1j1ltH+AAOR5XDBvfNOSQG8eEl975CThqA
	 OxCkelkOuSZ0KgIhInm9zBPmFmuti2sd2DZ6eEHKlIcl2dD6YkqVhf7GV8TiQdGWeHYbI
	 4hDJ2LMniViIuSPzYwnTLWoILk6p5SVv8SXPZSphj0bcIXTd2IV8GT5XM89BxieIM/mK9
	 BpzH0kLyAbyz4lRldgz7b2ora2Gws1TIjPDvHNkPk3Md7CxYRLfZe8es6Teig0ZyLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AgZAeWyZ3VkbrCH0D11J5E58Ij3akGdwT84AW11s2c8=;
	b=IKpGqu5BE6bitMOH63QJjFko8ZPksBqICfPNSYDslAeZB3mvZT4A2XOgljl6JnVUZ99F
	 WE7BBd0whrl4CDTQoSYFCPgmKe1dTIlKhEqw6f7HMcc2GpLhGWnjEMHx6SVzNtd3OZj/4
	 DWJZjFPCn62n7Z5sbcGpo+vBJqGWdt+J77s5U3QGeH7zXYtU57+A/gdCy88qHFumikZkY
	 jJrOUL5w48PpbYgxalbAefdCbgbu3JxX9Zdl03eVX8U32LjYsd5dNNZbyKO/jVITfp+An
	 OOprDyVMHMtrMcYAmkrsM118JqCUkCrkZOvSq3Q+NbKEtJhnIcOOU5AOySA8uYJIsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zri9gkCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DAE606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zri9gkCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695E11F00936;
	Thu, 17 Dec 2026 11:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507117;
	bh=AgZAeWyZ3VkbrCH0D11J5E58Ij3akGdwT84AW11s2c8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zri9gkCei1gcuq1R8bbUqFiM/XBjtc3y+g6fVZ0wC1uKvANpMkFup5KMCChRyJ0xk
	 rphgvYp+EZ64sO1EEPUeYWQONsx+1ijD7RxiNYa0ZvELmG3VvgWXV548ydFVEMHga+
	 5V6QG7DSWJtgykoFC3hLXMjt/6+COyRP2w8/z4HiVvA+I/+cGNQfRMFsX9EqSqJhyL
	 SeA3C5IlQykr6zQAY7zAysnaDWajvjjYgZ+bXBvaTBW2BCR4/LphcjoMa4EQ4jkpFy
	 HegPvFn3SETawP+7mhlrF4psruAxK77ogfcHGQ2msVM7F9mECM9D6GT8kdwIcMmk4A
	 Y9K5KxIBGdaKA==
Message-ID: <sashiko-outbox-275139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 20/23] soundwire: amd: fix interrupt gate and work
 drain ordering in PM ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-21-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-21-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:31:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] soundwire: amd: runtime PM ABBA deadlock in
  amd_suspend_runtime()
- [Medium] soundwire: amd: interrupts re-enabled after failed
  amd_sdw_clock_stop()
- [Medium] soundwire: amd: missing IRQ sync before cancel_work_sync() in
  suspend
- [Medium] soundwire: amd: amd_suspend_runtime() clears wake status
  after arming wake
--

commit 6b6fb3ca58e1541790f84dc8bd812e49c96e5ba1
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: fix interrupt gate and work drain ordering in PM ops

This commit reorders interrupt masking, workqueue draining, and wake
enablement in amd_suspend() and amd_suspend_runtime() for both
CLK_STOP_MODE and POWER_OFF_MODE.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index 78fbd664f5e3d..89ef2a7ae1766 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1454,17 +1454,20 @@ static int __maybe_unused amd_suspend(struct devi=
ce *dev)
>  	}
> =20
>  	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
> +		amd_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>  		cancel_work_sync(&amd_manager->amd_sdw_work);

[Severity: Medium]
Can an in-flight parent ACP hard IRQ still re-queue amd_sdw_irq_thread
after cancel_work_sync() returns?

amd_disable_sdw_interrupts() clears ACP_EXTERNAL_INTR_CNTL and the mask
registers with posted writel() calls without a readback flush or
synchronize_irq() on the parent ACP IRQ before cancel_work_sync() (in
both amd_suspend() and amd_suspend_runtime()).  The parent hard IRQ
handler, such as acp63_irq_handler(), schedules amd_sdw_irq_thread
without checking interrupt_enabled:

CPU0                                CPU1 (<hardirq>)
amd_suspend()                       acp63_irq_handler()
  amd_disable_sdw_interrupts()        readl(ACP_EXTERNAL_INTR_STAT)
  cancel_work_sync(&irq_thread)
                                      schedule_work(&irq_thread)
  amd_enable_sdw_interrupts()
  ... parent PCI enters D3hot
                                    amd_sdw_irq_thread()
                                      readl(STATUS_8TO11) <-- 0xffffffff

On paths that set interrupt_enabled back to true before suspend finishes
(CLK_STOP_MODE in both suspend callbacks, and ACP6.3 POWER_OFF_MODE in
amd_suspend_runtime()), the late worker passes the interrupt_enabled
check and reads 0xffffffff from MMIO after D3hot entry, triggering
spurious wake handling and queuing amd_sdw_work against a suspended
device.  Flushing the MMIO write and calling synchronize_irq() on the
parent IRQ before cancel_work_sync() would close this race.

> -		amd_sdw_wake_enable(amd_manager, false);
>  		ret =3D amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>  		if (ret)
>  			return ret;
>  		ret =3D amd_sdw_clock_stop(amd_manager);
>  		if (ret)
>  			return ret;
> +		amd_enable_sdw_interrupts(amd_manager);

[Severity: Medium]
Does this unconditionally re-enable all SoundWire interrupts even when
amd_sdw_clock_stop() fails and leaves the bus clock running?

amd_sdw_clock_stop() logs an error and returns 0 on all three failure
paths (sdw_bus_prep_clk_stop(), sdw_bus_clk_stop(), and the
AMD_SDW_CLK_STOP_DONE timeout), leaving clk_stopped false.  As a result,
the ret check never triggers, and amd_enable_sdw_interrupts() (here and
in amd_suspend_runtime() CLK_STOP_MODE) re-opens ACP_EXTERNAL_INTR_CNTL
and unmasks state-change and error interrupts on a live bus right before
suspending.

Because ACP_SW_EN stays enabled in CLK_STOP_MODE, parent ACP suspend
(snd_acp63_suspend() and snd_acp70_suspend()) skips acp_hw_deinit(),
leaving external interrupts active so live SoundWire interrupts can fire
and queue work during suspend.  In amd_suspend() CLK_STOP_MODE, wake is
also disabled and interrupts only need to be restored on resume in
amd_resume_runtime(), which currently omits amd_enable_sdw_interrupts().

[ ... ]

> @@ -1515,18 +1517,24 @@ static int __maybe_unused amd_suspend_runtime(str=
uct device *dev)
>  		return 0;
>  	}
>  	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
> -		amd_sdw_wake_enable(amd_manager, true);
> +		amd_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);

[Severity: High]
As reported by Liao, Bard on v9 [1], can
cancel_work_sync(&amd_manager->amd_sdw_work) in amd_suspend_runtime()
(in both CLK_STOP_MODE and POWER_OFF_MODE) ABBA deadlock with
amd_sdw_update_slave_status_work()?

CPU0                                CPU1
----                                ----
amd_suspend_runtime()               amd_sdw_update_slave_status_work()
  (amd_manager->dev RPM_SUSPENDING)   sdw_handle_slave_status()
  cancel_work_sync(&amd_sdw_work)       sdw_handle_slave_alerts()
                                          pm_runtime_get_sync(&slave->dev)
                                            rpm_resume(amd_manager->dev)
                                              wait_event(RPM_SUSPENDING)

 *** DEADLOCK ***

slave->dev has bus->dev as its runtime PM parent, and bus->dev has
amd_manager->dev as its parent.  If a peripheral alert is being handled
when amd_suspend_runtime() runs, pm_runtime_get_sync(&slave->dev)
propagates rpm_resume() to amd_manager->dev and sleeps uninterruptibly
waiting for RPM_SUSPENDING to finish, while amd_suspend_runtime() waits
in cancel_work_sync() for the worker to finish, permanently hanging both
workers and wedging subsequent PM transitions.

>  		ret =3D amd_sdw_host_wake_enable_by_rev(amd_manager, true);
>  		if (ret)
>  			return ret;
>  		ret =3D amd_sdw_clock_stop(amd_manager);
>  		if (ret)
>  			return ret;
> +		amd_enable_sdw_interrupts(amd_manager);
> +		amd_sdw_wake_enable(amd_manager, true);

[Severity: Medium]
As reported by Liao, Bard on v9 [1], can amd_enable_sdw_interrupts()
drop a peripheral wake event that arrives right after
amd_sdw_clock_stop()?

amd_sdw_clock_stop() arms hardware wake detection at the end by writing
0x01 to ACP_SW_WAKE_EN.  amd_enable_sdw_interrupts() then writes 0x00 to
ACP_SW_STATE_CHANGE_STATUS_8TO11, clearing AMD_SDW_WAKE_STAT_MASK before
amd_sdw_wake_enable(amd_manager, true) unmasks AMD_SDW_WAKE_INTR_MASK.

On ACP6.3, amd_suspend_runtime() performs no per-instance D3 transition,
and when a sibling SoundWire instance stays active the parent ACP PCI
device remains in D0, so wake detection is live as soon as ACP_SW_WAKE_EN
is set.  A wake event asserted in that window (and similarly before the
status clear in ACP6.3 POWER_OFF_MODE) is silently erased, leaving the
manager runtime-suspended.  Clearing stale status before writing
ACP_SW_WAKE_EN, or arming ACP_SW_WAKE_EN after enabling interrupts and
the wake mask, would avoid losing wake events.

[1] https://lore.kernel.org/r/SJ2PR11MB842479076E8A0800902D3494FF5F2@SJ2PR1=
1MB8424.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D20
