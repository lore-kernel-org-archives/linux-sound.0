Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505203;
	b=UqlOsSRfUljCdGP5prbXhf5AYAXbjt6PXlq1H52uu0cT+Z1JZq4vmmahLLkuir7dr+4Y
	 RsJX5vIgVwz/ILjITqi+q8vRQeuJYA/xVclL2Xe4i5HRX+KeF2XBxXJRCls2CfgyGV8UB
	 28ou9Ub6KPNhtOB/ZEt2chbnSoTZK0ZICoxuIcmvGgukCPApme7uYtgPJRKwYQjTvRtFq
	 mE8vjpGyxyjoKfCve5DzjV+xjlOjygMLXDU/+/T5CmZl9S+jy3ykxRyi8w+IRMHwNU6Xz
	 oPmawBNrh3v/lKkfaETJmNNxKshqxJRbgtlYNNr093vHBITUgQje+TKg+z+D8HvzU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f+Mumw3UVBH1wnr3NSmh6L3vCRpZiKgxQBY50xsY9Rk=;
	b=YrgBt11kOyCakk8Px9wdm4kBbqkdpq/R3mRB+iRK7ruCWrQUBUnr2QJlMKEie2dKeLUn
	 IK9CutbaKPQAOJl5je8vwSZvb13pJR+Y1LpD1FdW+DuCxf5YbfS4ZeDsXXBmRTVctfCIj
	 OxmW7GmZC7E3PP3ox30umVJ3qcIy+O7RS+J+yfY+RVu18my8+TSGEHtqysZ6jspyrNNVI
	 4aRatW6YlqQ7TqZU1QnsWYVQESV9DqNzctS/5G+fkfkjL6m1MeuGq680n+YEctnqdoiCS
	 mjTuBDnZifp4u+VRlQwSrq1mGxCAFGoi1uphaWE9AVkRn0v13u6n31e/qNe2BCqlyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpaNuKB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21577606A32F
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpaNuKB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC35C1F0156C;
	Thu, 17 Dec 2026 11:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505203;
	bh=f+Mumw3UVBH1wnr3NSmh6L3vCRpZiKgxQBY50xsY9Rk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jpaNuKB0KLgBtyTeLzwCaexYG4Y5Z0v28k0z6/LMhs1Gul/XkPqhK3olisrTMFns4
	 DkA18saRuowyrRiJ1fB6T8yGCON7ztFDSTYqr6pkbsPUT/oPBN20Q0tehbcojTcMQW
	 tWUPf6qgJqRFryqDYCgkpc8d8HIJSxBn0k/GDlXIigcZmqUfxGydhX5lMQ93HbqOSU
	 316rToMd2TO5xZwsY85TYUSe0Rr3C2d5lS2gpm9LgFCVZWOohxGHkrzCwf9JGXJvMi
	 FFhMTqDP6pmDe2OxxT2Qk768ewjxijo2h7nr/vYQlUJph2omXbAWy2E5mM9MDy/q9N
	 fFhGpDAVmNxfA==
Message-ID: <sashiko-outbox-275094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217104236.3493427-1-Vijendar.Mukunda@amd.com>
References: <20261217104236.3493427-1-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:00:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] soundwire: bus: alert deferral in sdw_handle_slave_alerts()
  drops alerts
- [High] soundwire: qcom: alert deferral livelocks IRQ and deadlocks
  runtime suspend
- [Medium] soundwire: intel: alert deferral during RPM_RESUMING adds 100
  ms wake lag
- [Medium] soundwire: bus: TOCTOU race on -EINVAL in
  sdw_handle_slave_alerts()
- [Low] soundwire: bus: sdw_handle_slave_status() notifies ALERT on
  failed resume
--

commit 7d10f2eb28e8dc43f71108d4a0c8c85772eafa6c
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()

This commit checks the manager device's runtime PM state with
pm_runtime_get_if_active() before resuming a peripheral in
sdw_handle_slave_alerts(), deferring with -EAGAIN if the manager is not
RPM_ACTIVE and moving sdw_modify_slave_status() after the slave resume.

> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
> index 15c66effbf4f4..2f7be5e286c22 100644
> --- a/drivers/soundwire/bus.c
> +++ b/drivers/soundwire/bus.c
> @@ -1667,15 +1667,46 @@ static int sdw_handle_slave_alerts(struct sdw_sla=
ve *slave)
>  	u8 buf, buf2[2];
>  	bool parity_check;
>  	bool parity_quirk;
> +	bool have_pm_ref =3D false;
> +	bool have_mgr_ref =3D false;
> +	struct device *mgr_dev =3D slave->bus->dev->parent;
> =20
> -	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
> +	ret =3D pm_runtime_get_if_active(mgr_dev);
> +	if (ret =3D=3D 0) {
> +		/*
> +		 * Manager is not RPM_ACTIVE. If it is RPM_SUSPENDING, its
> +		 * runtime_suspend() may be blocked in cancel_work_sync() waiting
> +		 * for this work, while this work would block in
> +		 * pm_runtime_resume_and_get() waiting for the suspend to finish.
> +		 * The state can also change after the check, so defer for every
> +		 * non-active state and request an async resume so the alert is
> +		 * re-serviced once the manager is active.
> +		 */
> +		pm_request_resume(mgr_dev);
> +		dev_warn_ratelimited(&slave->dev,
> +				     "Alert deferred: manager not RPM_ACTIVE\n");
> +		return -EAGAIN;
> +	}

[Severity: High]
As reported by Pierre-Louis Bossart on v2 [1], can returning -EAGAIN here
without clearing SDW_SCP_INT1 permanently drop peripheral alerts?

pm_runtime_get_if_active(mgr_dev) returns 0 in RPM_RESUMING as well as
RPM_SUSPENDING, where pm_request_resume() is a no-op returning -EINPROGRESS.
Because sdw_handle_slave_status() swallows -EAGAIN, manager drivers never
learn the alert was deferred and cannot reschedule it.

On Qualcomm, swrm_runtime_resume() calls sdw_handle_slave_status() in
RPM_RESUMING, deterministically dropping alerts.  On AMD,
amd_sdw_irq_thread() clears state-change latches before amd_sdw_work runs
and amd_resume_runtime() never re-polls, leaving future alerts suppressed.

On Intel/Cadence, if intel_suspend_runtime() fails after a deferral during
RPM_SUSPENDING, rpm_suspend() clears deferred_resume and skips
intel_resume_runtime(), stranding the cleared transition-triggered status.

[Severity: High]
Will deferring without clearing SDW_SCP_INT1 livelock
qcom_swrm_irq_handler() and deadlock swrm_runtime_suspend() on Qualcomm?

When ctrl->clock_stop_not_supported is true, swrm_runtime_suspend() skips
clock stop so PING frames keep running, then blocks in disable_irq().
Meanwhile qcom_swrm_irq_handler() (a SCHED_FIFO threaded IRQ) loops while
intr_sts_masked is non-zero:

CPU0 (pm_wq)                      CPU1 (irq thread)
swrm_runtime_suspend()
  // ctrl->dev is RPM_SUSPENDING
                                  qcom_swrm_irq_handler()
                                    sdw_handle_slave_status()
                                      sdw_handle_slave_alerts()
                                        pm_runtime_get_if_active() =3D=3D 0
                                        return -EAGAIN  // INT1 not cleared
  disable_irq(ctrl->irq)            write SWRM_REG_INTERRUPT_CLEAR
    // waits for irq thread         read SWRM_REG_INTERRUPT_STATUS
                                      // SLAVE_PEND_IRQ still set
                                    loop forever  <-- livelock / deadlock

Similarly, swrm_runtime_resume() calls enable_irq(ctrl->irq) while
ctrl->dev is still RPM_RESUMING; because sdw_handle_slave_alerts() no
longer sleeps on mgr_dev->power.wait_queue, the SCHED_FIFO IRQ thread can
busy-spin and starve swrm_runtime_resume() from reaching RPM_ACTIVE.

[Severity: Medium]
Does deferring during RPM_RESUMING add a 100 ms wake-to-alert latency
regression on Intel platforms?

intel_resume_runtime() -> intel_start_bus_after_clock_stop() enables
Cadence interrupts and sleeps 1-1.5 ms in sdw_cdns_check_self_clearing_bits=
()
while mgr_dev is still RPM_RESUMING.  Wake alerts in that window now defer
and stall until attach_dwork polls 100 ms later, logging a spurious warning.

> +	if (ret > 0)
> +		have_mgr_ref =3D true;
> +	/*
> +	 * ret < 0 (-EINVAL): PM is disabled (CONFIG_PM=3Dn or disable_depth > =
0).
> +	 * Proceed without a manager reference.
> +	 */

[Severity: Medium]
Does falling through without a manager reference on -EINVAL leave a TOCTOU
window that still allows the circular deadlock?

When disable_depth > 0 is transient (for example, intel_resume() starts the
bus and enables interrupts before pm_runtime_enable(), and qcom_swrm_probe()
does the same), mgr_dev can be re-enabled and enter RPM_SUSPENDING before
sdw_handle_slave_alerts() reaches pm_runtime_resume_and_get(&slave->dev):

CPU0                              CPU1 (alert work)
intel_resume()
  sdw_intel_start_bus()
                                  sdw_handle_slave_alerts()
                                    pm_runtime_get_if_active() =3D=3D -EINV=
AL
                                    // have_mgr_ref =3D false
  pm_runtime_enable(dev)
...
intel_suspend_runtime()
  // mgr_dev is RPM_SUSPENDING
  cancel_work_sync(&cdns->work)
                                    pm_runtime_resume_and_get(&slave->dev)
                                      rpm_resume(mgr_dev)  <-- deadlock

Also, the comment above is inaccurate for CONFIG_PM=3Dn: the stub
pm_runtime_get_if_active() in include/linux/pm_runtime.h returns 1, not
-EINVAL.

[ ... ]

> @@ -1979,6 +2015,10 @@ int sdw_handle_slave_status(struct sdw_bus *bus,
>  				continue;
> =20
>  			ret =3D sdw_handle_slave_alerts(slave);
> +			if (ret =3D=3D -EAGAIN) {
> +				ret =3D 0;
> +				continue;
> +			}
>  			if (ret < 0)
>  				dev_err(&slave->dev,
>  					"Slave %d alert handling failed: %d\n",

[Severity: Low]
Should this also skip sdw_update_slave_status() when
sdw_handle_slave_alerts() fails with an error other than -EAGAIN?

Now that sdw_modify_slave_status(slave, SDW_SLAVE_ALERT) runs after
pm_runtime_resume_and_get(&slave->dev), a failed slave resume leaves
slave->status unchanged, yet sdw_handle_slave_status() still breaks out of
the switch and notifies the driver with SDW_SLAVE_ALERT.

[1] https://lore.kernel.org/r/3cdb895d-bb14-4925-92b8-0f267eb124cf@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217104236.3493=
427-1-Vijendar.Mukunda@amd.com?part=3D1
