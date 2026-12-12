Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088658;
	b=AM1ho+f2j0iJhlEgqTHzcGiRIcnV5MpeZtG2rhn3DWr9nP+ss52nfjri8X4rLBP0c+Aj
	 o6UsjL0VFXZZ+bv+jYdPqxEuuFq+d+Wqz5W93GBU1IVJrIjysfx0mJzCYCndWCnr8WCRs
	 a+WEdEnupFJs+evNPWJ6L90qPjAKY82m0rKbv2aAMLmtrWrYq0FVja9+g4ex0QbHoq5EZ
	 5EnWqqMAyYdNzAKwczVL7G6pXdMiO1i7yNYX3jlcwE204Q5sSlS6TkUKkkYiVqvoWQE61
	 mzH3wW69MrWlkUTp89eXezCYROXkcSBqOQ0t01MgE2162k1cLLBDPmqiMEHnEHKL+Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bh6wQXSpxfYWb9FlzUTFhESBixq3d/I3jp19CpnLNNI=;
	b=CeQd8ejLrqrJ1L2XgmpRVobn8mmY1f5tnTwjP4gKt6LZ5r2CNag8/FPTiMv31PKii8MQ
	 SbEyGqu0SRgJBUMPw10Y51wW46xRivuKo9d0MZi0Ii9OEMZmhza7Dm+aK3L6Nj8ALFgy4
	 PTbGcnN2yjVQho0JOfoO+LmEmiLUYUCuJ1IbYjLEWVaqbcksJw2e9U+kI6QlO/Vdt+DkQ
	 AL3PgRKkdS1BL3TCcL6jz9ocwOx+Mu6U80fEx2oqh4kpYxL0eC1bLzeCPPO4UMjR1pin1
	 C3mcssm/yYQNWWdlxfPcSyeretBKLAKGecrg7qVleV9c7RtVmYfWmfQ4JGEcYaiqOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuWQbd4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE46606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 15:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuWQbd4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E2D1F00936;
	Sat, 12 Dec 2026 15:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088658;
	bh=Bh6wQXSpxfYWb9FlzUTFhESBixq3d/I3jp19CpnLNNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QuWQbd4Hgkfvjd6gOxWOsXxUfd3OkDcxTaa98B4odskk22IXYDgOpXD+yChMhd9S4
	 lue/woJN/2w6ZZ/MxVRXn66Mf8Jq3w4sUkYtAGeYu1OAeN6T6Hu2hBwKaKLW6pyH8z
	 Q0MojxoBOVOfnJXh+k7dYKb8JsB+3Q+ERWjjInNPmRj8phDUm+RtJNRU5LVYGyxqSj
	 V0+iKM7GUCBoMEwlZA5VLWcFD5+V1SdHJpbB9is/OmVP+GVOcs6Anm7e8i40E+xsYy
	 7Gq0wMlazz604YA5zGFt21YJ1bRhM9T7pto7QBEJheAJK5TsstlmkVccqkLo0vSTyb
	 KwmVZcVLWVaLw==
Message-ID: <sashiko-outbox-265716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopi Chandra Sekhar Reddy Kanala" <gopi.kanala@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
 <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 15:17:37 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] soundwire: qcom: swrm_suspend() skips active dependent if
  primary suspended
- [Medium] soundwire: qcom: swrm_suspend() TOCTOU race with wake IRQ
  before suspend_late
- [Medium] soundwire: qcom: unclocked peer MMIO when dependent
  swrm_resume() fails
- [Medium] soundwire: qcom: TOCTOU race in swrm_resume() unmasks
  wake_irq while active
- [Medium] soundwire: qcom: race on clock_stop_not_supported in
  swrm_suspend()
- [Medium] soundwire: qcom: wake IRQ double-disable race in
  swrm_resume()
- [Medium] soundwire: qcom: slave irq stays enabled during
  swrm_suspend()
--

commit 731559a2134a6a541d93d9bf974ee17eb2b6724f
Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

soundwire: qcom: force runtime suspend across system sleep

This commit adds swrm_suspend() and updates swrm_resume() to force runtime
suspend and resume across system sleep when clock stop is supported and no
stream is set up on the bus.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index fdea800f3a4e8..7935d16b59d67 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -2202,9 +2203,47 @@ static int swrm_runtime_suspend(struct device *dev)
>  	return 0;
>  }
> =20
> +static int swrm_suspend(struct device *dev)
> +{
> +	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	bool stream_set_up;
> +	int ret;
> +
> +	if (pm_runtime_status_suspended(dev))
> +		return 0;

[Severity: Medium]
Can a wake IRQ fire after this check and leave the controller runtime active
across system sleep?

When the controller is already runtime suspended, ctrl->wake_irq is enabled
and runtime PM stays enabled until device_suspend_late() calls
pm_runtime_disable(dev):

CPU0                              CPU1
swrm_suspend()
  pm_runtime_status_suspended()
    -> true, returns 0
                                  qcom_swrm_wake_irq_handler()
                                    pm_runtime_get_sync()
                                      swrm_runtime_resume() <-- active
device_suspend_late()
  pm_runtime_disable()

The handler's pm_runtime_put_autosuspend() cannot re-suspend because
device_prepare() holds a runtime PM usage count.  The controller then stays
active with hclk enabled, the bus clock running, and wake_irq disabled for
the whole sleep, holding LPASS clock votes and blocking CX/DDR collapse in
s2idle.  Disabling runtime PM before checking pm_runtime_status_suspended(),
as pm_runtime_force_suspend() does, would close this window.

> +
> +	if (ctrl->mm_role =3D=3D QCOM_SWRM_MM_DEPENDENT) {
> +		/* no bus of its own; the primary is suspended first */
> +		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
> +			return 0;

[Severity: Medium]
Will this skip suspending an active multi-master dependent when the primary
is already runtime suspended?

qcom_swrm_multi_master_setup() links the primary (consumer) to the dependent
(supplier).  When the primary runtime-suspends, rpm_suspend_suppliers() only
queues pm_request_idle() asynchronously for the dependent.  Because
dpm_prepare() runs on suppliers before consumers, device_prepare() can
increment the dependent's runtime PM usage count before that idle work runs
(or before the primary's autosuspend timer fires), leaving the primary
RPM_SUSPENDED while the dependent remains RPM_ACTIVE.

swrm_suspend() on the primary then returns early with sleep_forced false, so
the dependent sees !peer_ctrl->sleep_forced and stays active with hclk
enabled across system sleep, preventing CX/DDR collapse in s2idle.  Simply
checking pm_runtime_status_suspended(peer_ctrl->dev) is not enough on its
own either: if the primary leaves runtime PM enabled and resumes before
device_suspend_late(), rpm_get_suppliers() ignores -EACCES from a disabled
dependent and lets swrm_runtime_resume() access peer registers with
dependent hclk gated off.

> +	} else {
> +		scoped_guard(mutex, &ctrl->bus.bus_lock)
> +			stream_set_up =3D !list_empty(&ctrl->bus.m_rt_list);
> +
> +		if (ctrl->clock_stop_not_supported || stream_set_up)
> +			return 0;
> +	}

[Severity: Medium]
Can this read of ctrl->clock_stop_not_supported race with
qcom_swrm_enumerate()?

ctrl->irq is still enabled during swrm_suspend(), and qcom_swrm_irq_handler=
()
calls qcom_swrm_enumerate(), which resets ctrl->clock_stop_not_supported to
false before walking bus->slaves to set it back to true for clk_stop_mode1
peripherals:

CPU0                              CPU1
                                  qcom_swrm_irq_handler()
                                    qcom_swrm_enumerate()
                                      clock_stop_not_supported =3D false
swrm_suspend()
  if (clock_stop_not_supported)   <-- sees false
                                      clock_stop_not_supported =3D true
  pm_runtime_force_suspend()

If swrm_suspend() observes false in that window, it forces runtime suspend
on a bus with a mode-1-only peripheral.  On resume, swrm_runtime_resume()
then triggers SWRM_COMP_SW_RESET on peripherals that were never runtime
suspended, breaking their state across sleep.

> +
> +	ret =3D pm_runtime_force_suspend(dev);

[Severity: Medium]
Is ctrl->irq still enabled while pm_runtime_force_suspend() runs clock stop?

pm_runtime_force_suspend() increments ctrl->dev->power.disable_depth to 1
and calls swrm_runtime_suspend(), which leaves ctrl->irq enabled through
sdw_bus_prep_clk_stop() and sdw_bus_clk_stop():

CPU0                              CPU1
swrm_suspend()
  pm_runtime_force_suspend()
    pm_runtime_disable(ctrl->dev)
    swrm_runtime_suspend()
      sdw_bus_clk_stop()
        lock(bus->msg_lock)
        wait(ctrl->broadcast)
                                  qcom_swrm_irq_handler()
                                    sdw_handle_slave_alerts()
                                      pm_runtime_get_sync(&slave->dev)
                                      lock(bus->msg_lock) <-- blocks
        timeout -> -ENODATA
        unlock(bus->msg_lock)
                                      SoundWire I/O <-- clock stopped
      disable_irq(ctrl->irq)

Because ctrl->dev->power.disable_depth is 1, rpm_resume() on bus->md->dev
skips checking the parent controller, allowing a suspended slave to
runtime-resume after its system suspend callback (and even on -EACCES,
sdw_handle_slave_alerts() continues with bus I/O).  Because only
qcom_swrm_irq_handler() completes ctrl->broadcast, blocking on bus->msg_lock
causes the clock-stop broadcast to time out with -ENODATA, which
swrm_runtime_suspend() ignores before releasing bus->msg_lock with the clock
stopped.

[ ... ]

>  static int swrm_resume(struct device *dev)
>  {
>  	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (ctrl->sleep_forced) {
> +		ctrl->sleep_forced =3D false;
> +		ret =3D pm_runtime_force_resume(dev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
What happens on a multi-master setup if the dependent's swrm_resume() fails?

If clk_prepare_enable(ctrl->hclk) fails in the dependent's
swrm_runtime_resume(), pm_runtime_force_resume() marks the dependent
RPM_SUSPENDED with hclk still disabled.  Unlike normal runtime PM,
device_resume() still proceeds to resume the primary consumer after a
supplier error.

The primary's swrm_resume() then calls pm_runtime_force_resume() without
checking whether ctrl->peer_ctrl resumed, and swrm_runtime_resume()
unconditionally calls qcom_swrm_program_mm_sync(ctrl->peer_ctrl).  That
writes SWRM_V3_MM_SYNC_CONFIG and SWRM_V3_COMP_FEATURE_CFG to the
dependent's MMIO registers with hclk disabled, which can cause a bus error
or hang on Qualcomm SoCs.

[Severity: Medium]
Can pm_runtime_force_resume() race with qcom_swrm_wake_irq_handler() and
double-disable ctrl->wake_irq?

When pm_runtime_force_suspend() sets needs_force_resume (for example because
child bus->md->dev remained RPM_ACTIVE), resume_device_irqs() unmasks
ctrl->wake_irq before swrm_resume() runs, while dev->power.disable_depth is
still 1 and runtime_status is RPM_ACTIVE:

CPU0                              CPU1
swrm_resume()
  pm_runtime_force_resume()
    swrm_runtime_resume()
      if (!irqd_irq_disabled())   qcom_swrm_wake_irq_handler()
                                    pm_runtime_get_sync() -> 1
                                    if (!irqd_irq_disabled())
        disable_irq_nosync()
                                      disable_irq_nosync() <-- depth =3D 2

Because disable_depth > 0 with runtime_status and last_status both
RPM_ACTIVE, rpm_resume() returns 1 immediately instead of waiting for
swrm_runtime_resume().  Both CPUs can then call disable_irq_nosync(),
driving desc->depth to 2, so the single enable_irq() in the next
swrm_runtime_suspend() leaves wake_irq masked and silently drops peripheral
wake events.

> =20
>  	if (ctrl->wake_irq > 0) {
>  		synchronize_irq(ctrl->wake_irq);

[Severity: Medium]
Can the check after synchronize_irq() unmask ctrl->wake_irq while the
controller is runtime active?

When a controller remains RPM_SUSPENDED across sleep (including after
pm_runtime_force_resume() defers resume), runtime PM is already enabled when
swrm_resume() evaluates pm_runtime_status_suspended(dev) and
irqd_irq_disabled() without synchronization:

CPU0                              CPU1
swrm_resume()
  synchronize_irq(wake_irq)
  pm_runtime_status_suspended()
    -> true
                                  qcom_swrm_wake_irq_handler()
                                    pm_runtime_get_sync()
                                      swrm_runtime_resume()
                                        disable_irq_nosync(wake_irq)
  irqd_irq_disabled() -> true
  enable_irq(wake_irq)  <-- unmasked while RPM_ACTIVE

Because wake_irq is level-high, unmasking it while the controller is active
and driving the bus leads to spurious wake interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-qcom-swr-s=
ystem-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com?part=3D3
