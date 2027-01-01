Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830655;
	b=dq9QY2njB3OeFJ4M77NuVuHlNc8CBS0Lh9i79YBd8colz+kCYYzzc/giWr2byo6uZsdx
	 hPz2I2I/HVUlMSeYFeHpXnvJSFBE6ybO91jvmjG6HqDPC2pn7wkymvIbZLcrVwVh44Xl1
	 TstIHuM1dYp9/tbpjtAtx7lC+hcGp2jPxem7XfugeFUR8XQbVbnA0geK/zghUautPtP8h
	 SPPQVmG7aaAVYPyzkHjK0J29+mkXFJ2Bw3aXCi5VCu67y1RXJCbUvC+pFIQjqHY+rn744
	 Lo9M+l8HCpXEVfMyiW34mMN/evPECvKKSGtHH0ZtkVb2+hsFVc2KfyhOqLL61GoOZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YM4fdqZ5IYzM+R/9T+9rZuUNqhGeXAGihwbOeHUh6Cg=;
	b=XOhrSmx7RICzkhfLa+JUzOFIC3qwtS+aeHLsUG4lYcwF3dL5eko+0pM5O0KyMp1C9Ztw
	 /kFcE4u0uDcajAyvaP+JK7CHuYIC4HzhF+joYme3sotkunGqXW8HTDPBV66M1ZsFqsQYk
	 XnIFOzfizGUUh8l7OpVK9fz9qcXjrlZs32JpWCSSpHTqRW6ucnn6xF+uO0LV9lne6vWm8
	 Z7dLKsEKX0zLjs4gwjagCvI/0n229rBWaUAlaV+ZOehfmKgT38VaVu5Wonv3nyG8WqgOC
	 HhHIbBIa3GY1Vuw6eOUCkD5vZ7QW7HWY3uzpJu3uKgTVH8CFjq1pzfPhqtLorPaPozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai1CYSoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BAA606A31F;
	Fri,  1 Jan 2027 19:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai1CYSoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD60A1F000C4;
	Fri,  1 Jan 2027 19:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830655;
	bh=YM4fdqZ5IYzM+R/9T+9rZuUNqhGeXAGihwbOeHUh6Cg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ai1CYSoSaO0gQ+nhO6dI8GVpAG5huZj5oEJJX49NTrmm/a6u1zHHIASp3vjqWtGS9
	 XYNYC8L5SfsVNIz/YiHqDmi7+PujN+SEQXLQylPP5oFHZjlMEEFt/SKqCGtOXF4RkT
	 fb21cjZWI3Lw1gB2n79I9zZW/KJXm+iMey9MTEL1xfaogJgQasvsvMIS83kmkb8WwM
	 cCKx704nNbtRUd1+/gzYYg7+G3cnm3TcsbzajJm26HT4TYqMXpQDapHGmvZj0NK5tK
	 8GFNAgxZ1XoKbgsdAIhBcwV6xfwtdTAqA3TW6rhoDSZiBgkSTmCmPbDqZfG9S+AWHo
	 i9BDSPxLvSakA==
Message-ID: <sashiko-outbox-294960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] soundwire: qcom: defer slave status handling to a
 workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicola Nicodemo" <nicola084@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20270101184239.41819-3-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
 <20270101184239.41819-3-nicola084@gmail.com>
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
Date: Fri, 01 Jan 2027 19:10:54 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] soundwire: qcom: qcom_swrm_status_work() drops attach/detach
  transitions
- [High] soundwire: qcom: qcom_swrm_update_intr_mask() writes CPU_EN
  without mmio
- [Medium] soundwire: qcom: qcom_swrm_read_slave_status() uses
  uninitialized val
- [Medium] soundwire: qcom: qcom_swrm_status_work() error leaves
  SLAVE_PEND_IRQ masked
- [Medium] soundwire: qcom: qcom_swrm_status_work() late IRQ clear can
  drop alerts
- [Medium] soundwire: qcom: qcom_swrm_irq_handler() stale intr_sts can
  drop alerts
- [Low] soundwire: qcom: qcom_swrm_status_work() races with
  SLAVE_PEND_IRQ mask
--

commit 5158c08f7111bcf63bc02b7fd8275c7340f61757
Author: Nicola Nicodemo <nicola084@gmail.com>

soundwire: qcom: defer slave status handling to a workqueue

This commit moves sdw_handle_slave_status() out of qcom_swrm_irq_handler()
and swrm_runtime_resume() into a dedicated status_work work item to avoid
runtime-PM deadlocks when handling slave alerts.  It also masks
SLAVE_PEND_IRQ in the IRQ handler until status_work handles and clears the
alert, and disables the work item in probe error and remove paths.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index 4ff7004048ed7..c7045650e5692 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -834,6 +836,66 @@ static void qcom_swrm_complete_broadcast(struct qcom=
_swrm_ctrl *ctrl)
>  	}
>  }
> =20
> +static void qcom_swrm_update_intr_mask(struct qcom_swrm_ctrl *ctrl,
> +				       u32 clear, u32 set)
> +{
> +	guard(mutex)(&ctrl->intr_lock);
> +
> +	ctrl->intr_mask =3D (ctrl->intr_mask & ~clear) | set;
> +	if (ctrl->version < SWRM_VERSION_2_0_0)
> +		ctrl->reg_write(ctrl,
> +				ctrl->reg_layout[SWRM_REG_INTERRUPT_MASK_ADDR],
> +				ctrl->intr_mask);
> +	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CPU_EN],
> +			ctrl->intr_mask);
> +}

[Severity: High]
Should the write to SWRM_REG_INTERRUPT_CPU_EN be guarded by ctrl->mmio?

On SLIMbus-attached controllers (such as WCD9340/WCD9341 with WSA8815),
ctrl->mmio is NULL and writing SWRM_REG_INTERRUPT_CPU_EN over the AHB
bridge breaks slave enumeration, runtime resume, and playback.  Commit
ae0f780d10e3 ("soundwire: qcom: enable CPU interrupts only for MMIO
controllers") restored the ctrl->mmio guard in qcom_swrm_init(), and
calling qcom_swrm_update_intr_mask() from qcom_swrm_status_work()
unconditionally reintroduces that regression.

> +
> +static void qcom_swrm_read_slave_status(struct qcom_swrm_ctrl *ctrl,
> +					enum sdw_slave_status status[])
> +{
> +	u32 val;
> +	int i;
> +
> +	ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &val);
> +	status[0] =3D SDW_SLAVE_UNATTACHED;
> +
> +	for (i =3D 1; i <=3D SDW_MAX_DEVICES; i++)
> +		status[i] =3D (val >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
> +			    SWRM_MCP_SLV_STATUS_MASK;
> +}

[Severity: Medium]
Can this unpack uninitialized stack data into status[] if ctrl->reg_read()
fails?

On SLIMbus-attached controllers, qcom_swrm_ahb_reg_read() returns
SDW_CMD_FAIL without writing *val when regmap_bulk_write() or
regmap_bulk_read() fails.  Passing uninitialized status[] entries to
sdw_handle_slave_status() triggers undefined behavior and spurious slave
state transitions.  Checking ctrl->reg_read() and aborting status handling
on failure avoids this.

> +
> +static void qcom_swrm_status_work(struct work_struct *work)
> +{
> +	struct qcom_swrm_ctrl *ctrl =3D
> +		container_of(work, struct qcom_swrm_ctrl, status_work);
> +	enum sdw_slave_status status[SDW_MAX_DEVICES + 1];
> +	int ret;
> +
> +	ret =3D pm_runtime_get_sync(ctrl->dev);
> +	if (ret < 0 && (ret !=3D -EACCES || pm_runtime_status_suspended(ctrl->d=
ev))) {
> +		if (ret !=3D -EACCES)
> +			dev_err_ratelimited(ctrl->dev,
> +					    "pm_runtime_get_sync failed in %s, ret %d\n",
> +					    __func__, ret);
> +		pm_runtime_put_noidle(ctrl->dev);
> +		return;
> +	}

[Severity: Medium]
Does returning early here leave SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ
permanently masked?

qcom_swrm_irq_handler() clears SLAVE_PEND_IRQ in ctrl->intr_mask and
hardware and relies on status_work to re-enable it.  If status_work takes
this early return (for instance when swrm_runtime_resume() fails, or when
system suspend disables runtime PM while the controller is RPM_SUSPENDED),
SLAVE_PEND_IRQ is never restored.  On clock-stop-capable controllers,
swrm_runtime_resume() only restores MASTER_CLASH_DET, leaving all future
slave alerts silenced.

> +
> +	qcom_swrm_read_slave_status(ctrl, status);
> +	sdw_handle_slave_status(&ctrl->bus, status);
> +
> +	/*
> +	 * Clear any slave alert latched while status handling ran, then
> +	 * unmask SLAVE_PEND_IRQ so subsequent alerts are delivered.
> +	 */
> +	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CLEAR],
> +			SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ);

[Severity: Medium]
Can clearing SLAVE_PEND_IRQ after sdw_handle_slave_status() drop a
concurrent slave alert?

While sdw_handle_slave_status() services one slave from the initial
snapshot, another slave on the bus can raise an alert and latch
SLAVE_PEND_IRQ while CPU delivery is masked.  Because the controller uses
pulse interrupts (SWRM_COMP_CFG_IRQ_LEVEL_OR_PULSE_MSK), clearing
SLAVE_PEND_IRQ here without re-checking SWRM_MCP_SLV_STATUS discards that
alert.  Clearing SLAVE_PEND_IRQ before reading SWRM_MCP_SLV_STATUS (or
re-checking after) avoids losing it.

> +	qcom_swrm_update_intr_mask(ctrl, 0, SWRM_INTERRUPT_STATUS_SLAVE_PEND_IR=
Q);

[Severity: Low]
Can this unmask SLAVE_PEND_IRQ prematurely while a newly queued alert is
still pending?

qcom_swrm_irq_handler() (on enumeration) and swrm_runtime_resume() schedule
status_work without masking SLAVE_PEND_IRQ, which allows the following
interleaving:

CPU0 (irq)                        CPU1 (kworker)
                                  qcom_swrm_status_work()
                                    qcom_swrm_read_slave_status()
                                    sdw_handle_slave_status()
qcom_swrm_irq_handler()
  SLAVE_PEND_IRQ:
  qcom_swrm_update_intr_mask()
    (masks SLAVE_PEND_IRQ)
  schedule_work(&status_work)
                                    qcom_swrm_update_intr_mask()
                                      <-- unmasks SLAVE_PEND_IRQ early

Because ctrl->intr_lock only protects each individual mask write, CPU1
unmasks SLAVE_PEND_IRQ before the re-queued status_work run services the
new alert, allowing spurious IRQ re-entry in the meantime.

[ ... ]

> @@ -864,7 +926,9 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, voi=
d *dev_id)
>  					dev_err_ratelimited(ctrl->dev,
>  					    "no slave alert found.spurious interrupt\n");
>  				} else {
> -					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
> +					qcom_swrm_update_intr_mask(ctrl,
> +						SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ, 0);
> +					schedule_work(&ctrl->status_work);
>  				}
> =20
>  				break;

[Severity: Medium]
Should SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ be cleared from the local
intr_sts variable here, as is done for SPECIAL_CMD_ID_FINISHED?

CPU0 (irq)                        CPU1 (kworker)
qcom_swrm_irq_handler()
  SLAVE_PEND_IRQ:
  qcom_swrm_update_intr_mask()
  schedule_work(&status_work)
  ... (handles other IRQ bits)    qcom_swrm_status_work()
                                    sdw_handle_slave_status()
                                    clear & unmask SLAVE_PEND_IRQ
                                  <new alert latches SLAVE_PEND_IRQ>
  reg_write(INTERRUPT_CLEAR,
            intr_sts)  <-- clears fresh SLAVE_PEND_IRQ

Because SLAVE_PEND_IRQ remains set in intr_sts, the trailing
SWRM_REG_INTERRUPT_CLEAR write at the end of the loop can clear a fresh
alert that latched after status_work already finished and unmasked the
interrupt, dropping that alert.

> @@ -878,7 +942,7 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, voi=
d *dev_id)
>  				} else {
>  					qcom_swrm_get_device_status(ctrl);
>  					qcom_swrm_enumerate(&ctrl->bus);
> -					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
> +					schedule_work(&ctrl->status_work);
>  				}
>  				break;

[Severity: High]
Can deferring to qcom_swrm_status_work() drop attach and detach
transitions?

qcom_swrm_enumerate() assigns dev_num while leaving slave->status at
SDW_SLAVE_UNATTACHED, and the snapshot in ctrl->status is discarded.  When
status_work later reads the live 2-bit SWRM_MCP_SLV_STATUS register, a
newly attached slave that raises an alert (such as an initial parity or
pending codec alert) has already overwritten SDW_SLAVE_ATTACHED with
SDW_SLAVE_ALERT:

drivers/soundwire/bus.c:sdw_handle_slave_status() {
	...
		case SDW_SLAVE_ALERT:
			if (slave->status !=3D SDW_SLAVE_ATTACHED &&
			    slave->status !=3D SDW_SLAVE_ALERT)
				continue;

			ret =3D sdw_handle_slave_alerts(slave);
	...
}

Because slave->status is still SDW_SLAVE_UNATTACHED,
sdw_handle_slave_status() skips both initialization and alert clearing,
leaving the peripheral permanently uninitialized and causing
initialization_complete waiters to time out.  A detach/re-attach bounce
before status_work runs is likewise missed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101184239.4181=
9-1-nicola084@gmail.com?part=3D2
