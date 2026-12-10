Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891227;
	b=0J/498v1DBtsmTKjz9E+TKq1awGVWaD3iuA5tvtnjgSg7CklVtfJ+WgJjqQqtBQnuG2v
	 gRgOiGUkp30qWlvtxyQtsLVxmHz+b1ma8fI+IvJIjxCNB1RWnDSlCluQQAWDBb74VTYFc
	 9TrfwdHW439k7k1loiPh2dNHDdwuSF0rh+d0z5gKmchBo4mSFs1/6y6uJQ+OkDCRlPvwr
	 zT7rif0Gl77jb3o+glSCrzjLxWNkVRnZ5HuCKUpEJC0iLvxmkIVfg9kRk225hHZaD1Z08
	 GTkGehOVF3wEiotGi6/o8TahNEj7nE/2ehTJw4pbPQS5BPSj8wjr56FsH3uRt1BS6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WKAhinvdwKYyCCmRvOPATnhBvdERyOnXVHHgYUtnkXY=;
	b=oQQle67wad/O/PHnHh0t6U3r6FOiK3yf0I5L3kSLIqfUmZcKinSI5HfuA6Lm/qsdkgZf
	 AHiidsG1PHRczVXVEYmfvoWmWnSqT9pWJur8MHxsDNTT65di9wO0KCB7m0Ve1ueM6bUzv
	 eUWA8YLZWjTALuLnKFz4OWac2l+kGyaVIVleY1PK7ttUtBqn3RW7uA0QNHmn7LUVD5M62
	 uP42BRq8VRsmIbiq4iXvKQgV56KK0USfTOHip+WUd8uWDYCtNdM7fgN1W/aC0UomHwlbk
	 QxHi7AeWOGkk1AKIVNXP8T3g/MOtAvQi2PtMdnxj+Xy3YvS16PH54X2e13GAlutxvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIVeUvG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF10606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIVeUvG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD6B1F0092B;
	Thu, 10 Dec 2026 08:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891227;
	bh=WKAhinvdwKYyCCmRvOPATnhBvdERyOnXVHHgYUtnkXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FIVeUvG02ywQLRUAp3tl1U/CDZ9OV+V2g5ECFIvFkD65m9cgwMJfKl3RGjAZt0+mw
	 0+kh5ErusH/2nmLWFHcygU0Pj5uqGjT++Aze2/KzxGlxRGZodDwzKRGOSEbqoe1z7I
	 2qmQ6E+WMg+dEcM5+TcHpjzClYOe/PQBY1/WlsrHC3HZeJusE2hIjqyxHNciA/zs2Z
	 evGPUhaZLK6toHbEgQgbP0+WcNtWz059iTyuFtxW/yOF2KfuekzryZ1RbrsNL1QXUZ
	 tq0WVN7uqrdgzXtJssLPRirKbSSDHzjRwMDkbcmcp8syWQGikwK8oIkWLMfGd/Xf7/
	 jkLoPQ+nStWag==
Message-ID: <sashiko-outbox-260528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
References: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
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
Date: Thu, 10 Dec 2026 08:27:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] soundwire: bus: sdw_handle_slave_alerts() deferral drops alerts
  or hangs IRQ
- [High] soundwire: bus: deferring alerts livelocks
  qcom_swrm_irq_handler()
- [Medium] soundwire: TOCTOU race on -EINVAL from
  pm_runtime_get_if_active()
--

commit 984c07d03989028713090cd031190547b50dd800
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()

This commit checks the manager device runtime PM state with
pm_runtime_get_if_active() in sdw_handle_slave_alerts() before resuming the
slave, deferring with -EAGAIN when the manager is not active and consuming
-EAGAIN in sdw_handle_slave_status().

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
As reported by Pierre-Louis Bossart on v2 [1], does deferring alerts without
clearing SDW_SCP_INT1 permanently lose alerts on state-change-triggered
managers?

On AMD managers, amd_resume_runtime() keeps mgr_dev in RPM_RESUMING until
the callback returns, and pm_request_resume(mgr_dev) is a no-op returning
-EINPROGRESS in that state:

CPU0                            CPU1
amd_resume_runtime()            /* mgr_dev is RPM_RESUMING */
  amd_sdw_clock_stop_exit()
                                amd_sdw_irq_thread()
                                  schedule_work(&amd_sdw_work)
                                  clear ACP_SW_STATE_CHANGE_STATUS_*
                                amd_sdw_update_slave_status_work()
                                  sdw_handle_slave_alerts()
                                    pm_runtime_get_if_active() -> 0
                                    pm_request_resume() /* no-op */
                                    return -EAGAIN  <-- alert dropped
/* returns -> RPM_ACTIVE */

Because AMD does not re-poll slave status after resume and the peripheral
stays latched in SDW_SLAVE_ALERT with no new transition, the alert is lost
and further state-change alerts from that peripheral are suppressed.

On Intel/Cadence, an alert arriving during intel_resume_runtime() after
sdw_cdns_enable_interrupt(cdns, true) stalls for 100 ms until attach_dwork
re-polls, and if intel_suspend_runtime() fails after a deferral during
RPM_SUSPENDING, rpm_suspend() clears deferred_resume without running resume
or attach_dwork, losing that alert as well.

> +	if (ret > 0)
> +		have_mgr_ref =3D true;
> +	/*
> +	 * ret < 0 (-EINVAL): PM is disabled (CONFIG_PM=3Dn or disable_depth > =
0).
> +	 * Proceed without a manager reference.
> +	 */
> =20
> -	ret =3D pm_runtime_get_sync(&slave->dev);
> +	ret =3D pm_runtime_resume_and_get(&slave->dev);

[Severity: Medium]
Can falling through without a manager reference on -EINVAL still hit the
circular dependency this patch tries to prevent?

Both qcom_swrm_probe() and intel_resume() enable alert interrupts before
calling pm_runtime_enable(dev) while disable_depth is still 1, so an alert
arriving in that window proceeds with have_mgr_ref =3D false:

CPU0                              CPU1
intel_resume()                    /* mgr_dev disable_depth =3D=3D 1 */
  sdw_intel_start_bus()
                                  cdns_update_slave_status_work()
                                    sdw_handle_slave_alerts()
                                      pm_runtime_get_if_active() -> -EINVAL
  pm_runtime_enable(mgr_dev)
...
intel_suspend_runtime()           /* mgr_dev enters RPM_SUSPENDING */
  cancel_work_sync(&cdns->work)
                                      pm_runtime_resume_and_get(&slave->dev)
                                        rpm_resume(mgr_dev)  <-- deadlock

Also, under CONFIG_PM=3Dn, pm_runtime_get_if_active() returns 1 rather than
-EINVAL, so the comment above is inaccurate.

Calling pm_runtime_get_noresume(mgr_dev) before pm_runtime_get_if_active()
(dropping the duplicate reference when ret > 0, or dropping it before
returning -EAGAIN when ret =3D=3D 0) would keep mgr_dev pinned across the
-EINVAL path.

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

[Severity: High]
Will consuming -EAGAIN here cause qcom_swrm_irq_handler() to livelock and
deadlock swrm_runtime_suspend()?

When ctrl->clock_stop_not_supported is set, swrm_runtime_suspend() skips
sdw_bus_clk_stop() so ping frames keep running, then blocks in
disable_irq(ctrl->irq) while ctrl->dev is in RPM_SUSPENDING:

CPU0                            CPU1
swrm_runtime_suspend()          /* ctrl->dev is RPM_SUSPENDING */
  /* pings keep running */      qcom_swrm_irq_handler()
  disable_irq(ctrl->irq)          do {
    /* waits for irq thread */      sdw_handle_slave_status()
                                      sdw_handle_slave_alerts() -> -EAGAIN
                                    write SWRM_REG_INTERRUPT_CLEAR
                                    read SWRM_REG_INTERRUPT_STATUS
                                  } while (intr_sts_masked) <-- spins forev=
er

Because -EAGAIN leaves SDW_SCP_INT1 uncleared on the peripheral while pings
continue, SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ immediately re-asserts and
qcom_swrm_irq_handler() never exits, permanently deadlocking
swrm_runtime_suspend().  The same busy-spin occurs during
swrm_runtime_resume() after enable_irq(ctrl->irq) runs while ctrl->dev is
still in RPM_RESUMING.

[1] https://lore.kernel.org/r/3cdb895d-bb14-4925-92b8-0f267eb124cf@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080704.6315=
33-1-Vijendar.Mukunda@amd.com?part=3D1
