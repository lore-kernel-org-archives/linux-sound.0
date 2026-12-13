Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797149493;
	b=RDccOwzVsXhddzmAy4h+V+9B2OnEcbG1mlWt2Qd3EEMQ4/aWt+i4pFetNifHPZhRzziP
	 dFeRH0+GeIsVdvENXSdVteKVjOf7pjVsK+XbSTfpssHkiKM9l/9Ip1rs2YoZpC/jy7d1L
	 RTmgClis8Hx3ErrQ3ckKXZecK2zQtBwdQuh+3Ztj3uVFDYwpQ+zZPIU7oZlG613mZyxDx
	 n8oU8PMg14vyqqefMYWcFTFkwEfm9bbW5DKZIlI/hKmgQhjVQ3xzzGN8x6JVeVGHZc2S2
	 Kn9bp51zY/qaYA4u698iebGRBX5fTp6jh+hfoNMx2/S+eCnma5jo3ZmVe0YQXnjztSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qlKJeIHbHD8XoFzwnYOfEYG2BPaykKQ8GIYuE89Qwcc=;
	b=CQM3pWwDzKqab9k5Biv4Wn4YCXIBYW8xDVfjChiP9Y1m8OISIhfkqxX5zgFSSr9aeTkX
	 1t+Of42BhRnZX1/K2hkDceXMiMGTxpJv8C/gFa6XFLw01wZ+7M0LyfBrPxY3Qz8cW/Fk2
	 6VqI+LZTGRO3rfU4zcQfegZzX0ZUyavfkZwRTGjfIctg0ARDiYoA3rSQ3pSw9JhcCufli
	 6dsrgCkf/GJJpy5HPfRd3FBCZna0U2b/41rod6WHo+w5QGX0HAMR0kmZyp8mrqUBYTgdI
	 jcdmDLP1ouGyn/tdOUIH6gTzOE/nsrOBckzLyaFz5CN2ZPJDLQ1IXPIlXWSM/taTk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+ox8Xaz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEE5606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 08:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+ox8Xaz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7B81F00936;
	Sun, 13 Dec 2026 08:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797149493;
	bh=qlKJeIHbHD8XoFzwnYOfEYG2BPaykKQ8GIYuE89Qwcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L+ox8XazODLIf+L6sUTbRqAwVUj8n6PbWFgrJOcDOV3HQt31ya1C2alywLzHu7iaa
	 T1DFbIWoqMRJKT4rQHzjgDI7N1ldPI35b2HEMo0CBf8Tks/fJVhXrirNxWerrOH322
	 bOGGnCjBwMTa5SeXKrd9qmv19bJ6AxkElI2z4hIz4tmn7ej05IDcVZ6QE9mDRTfx01
	 nY7VN1CVqJMfrnqVVqtgjykTtPLGWzLRvLM+eQI7gd8OgmYZ4k+kKfhvmxR3MG6yoA
	 Wh0P9P983co2V0GNZFvzPF5g7EVH/FCl419sbak/ShOma1kQcW9VCmpFAfRSj+hI7+
	 9EMxtGx6M8y6A==
Message-ID: <sashiko-outbox-266419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] soundwire: qcom: force runtime suspend across
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopi Chandra Sekhar Reddy Kanala" <gopi.kanala@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-4-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
 <20261213-qcom-swr-system-sleep-v4-4-1f94cd0d842d@oss.qualcomm.com>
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
Date: Sun, 13 Dec 2026 08:11:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] soundwire: qcom: primary stays RPM_ACTIVE when dependent
  resume fails
- [Medium] soundwire: qcom: TOCTOU race on clock_stop_not_supported in
  swrm_suspend()
- [Medium] soundwire: qcom: slave alert IRQ stays unmasked during
  swrm_suspend()
--

commit 4d143f565eb55f447db0954e8770eaaa5d7cc9b0
Author: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

soundwire: qcom: force runtime suspend across system sleep

This commit adds system sleep callbacks to force the Qualcomm SoundWire
controller into runtime suspend across system sleep when clock stop is
supported and no stream is active, and skips programming a multi-master
dependent's MM_SYNC registers if the dependent failed to resume.

> diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
> index 7ca2613a65f6f..5b2f4295fe2f1 100644
> --- a/drivers/soundwire/qcom.c
> +++ b/drivers/soundwire/qcom.c

[ ... ]

> @@ -2132,9 +2133,17 @@ static int swrm_runtime_resume(struct device *dev)
>  		reset_control_reset(ctrl->audio_cgcr);
> =20
>  		qcom_swrm_program_mm_sync(ctrl);
> -		/* dependent was resumed first via the device link */
> -		if (ctrl->mm_role =3D=3D QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
> -			qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
> +		/*
> +		 * The dependent is resumed first, through the device link or
> +		 * by system resume. Its hclk is still off if that failed.
> +		 */
> +		if (ctrl->mm_role =3D=3D QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl) {
> +			if (pm_runtime_status_suspended(ctrl->peer_ctrl->dev))
> +				dev_err(ctrl->dev,
> +					"multi-master peer not resumed, MM_SYNC skipped\n");
> +			else
> +				qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
> +		}

[Severity: Medium]
Should swrm_runtime_resume() fail when the dependent peer is still suspended
instead of returning 0?

If clk_prepare_enable(ctrl->hclk) fails while resuming the dependent,
pm_runtime_force_resume() marks it RPM_SUSPENDED with its hclk still off.
Returning 0 here leaves the primary RPM_ACTIVE with its device-link supplier
reference still held, so later pm_runtime_get_sync() calls on the primary
return immediately without resuming the dependent.

Subsequent qcom_swrm_pre_bank_switch() or qcom_swrm_port_reg_write() /
qcom_swrm_port_reg_read() calls then perform unclocked MMIO accesses to
ctrl->peer_ctrl->mmio, risking an SError or bus hang, while the dependent's
frame generator is never synchronized via MM_SYNC.

Returning an error from swrm_runtime_resume() when the dependent is
suspended would let pm_runtime_force_resume() roll the primary back to
RPM_SUSPENDED and drop its supplier reference.

[ ... ]

> +static int swrm_suspend(struct device *dev)
> +{
> +	struct qcom_swrm_ctrl *ctrl =3D dev_get_drvdata(dev);
> +	bool stream_set_up;
> +	int ret;
> +
> +	if (ctrl->mm_role =3D=3D QCOM_SWRM_MM_DEPENDENT) {
> +		/* no bus of its own; the primary is suspended first */
> +		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
> +			return 0;
> +	} else {
> +		scoped_guard(mutex, &ctrl->bus.bus_lock)
> +			stream_set_up =3D !list_empty(&ctrl->bus.m_rt_list);
> +
> +		if (ctrl->clock_stop_not_supported || stream_set_up)
> +			return 0;
> +	}

[Severity: Medium]
Can ctrl->clock_stop_not_supported race with qcom_swrm_enumerate() between
this check and disable_irq(ctrl->irq)?

swrm_suspend() reads ctrl->clock_stop_not_supported without locking while
ctrl->irq is still enabled, and qcom_swrm_irq_handler() ->
qcom_swrm_enumerate() updates it without synchronization:

CPU0                              CPU1
swrm_suspend()
  if (ctrl->clock_stop_not_supported || ...)
    /* reads false */
                                  qcom_swrm_irq_handler()
                                    qcom_swrm_enumerate()
                                      ctrl->clock_stop_not_supported =3D tr=
ue
  pm_runtime_force_suspend()
    swrm_runtime_suspend()
      if (!ctrl->clock_stop_not_supported)  <-- now true, skips clock stop
      disable_irq(ctrl->irq)
  ctrl->sleep_forced =3D true

If a clk_stop_mode1 peripheral enumerates in this window, swrm_suspend()
still forces suspend and sets ctrl->sleep_forced =3D true, causing
swrm_runtime_suspend() to skip clock stop or swrm_runtime_resume() to issue
SWRM_COMP_SW_RESET while attached peripherals were never runtime suspended.

> +
> +	/* even if runtime suspended, to disable runtime PM from here on */
> +	ret =3D pm_runtime_force_suspend(dev);

[Severity: Medium]
Can a slave alert interrupt fire during pm_runtime_force_suspend() before
swrm_runtime_suspend() calls disable_irq(ctrl->irq)?

swrm_runtime_suspend() masks only SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET,
leaving SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ enabled across
sdw_bus_prep_clk_stop() and sdw_bus_clk_stop(). Because
qcom_swrm_irq_handler() is an IRQF_ONESHOT threaded IRQ and is the only path
that completes ctrl->broadcast, an in-flight slave alert can block on
bus->msg_lock while clock stop waits on it:

CPU0                            CPU1
swrm_suspend()
  pm_runtime_force_suspend()
    pm_runtime_disable(dev)
    swrm_runtime_suspend()
      sdw_bus_clk_stop()
        lock(&bus->msg_lock)
        qcom_swrm_cmd_fifo_wr_cmd()
          wait_for_completion(&ctrl->broadcast)
                                qcom_swrm_irq_handler()
                                  /* SLAVE_PEND_IRQ */
                                  sdw_handle_slave_alerts()
                                    ... -> lock(&bus->msg_lock)  <-- blocks
          /* times out -> -ENODATA, ignored */
        unlock(&bus->msg_lock)
      disable_irq(ctrl->irq)
                                    /* issues transfers on stopped bus */

Because pm_runtime_force_suspend() already incremented
ctrl->dev->power.disable_depth, rpm_resume() on a suspended child slave also
skips waiting on ctrl->dev and can runtime-resume the slave after its system
suspend callback while incrementing ctrl->dev->power.child_count. In
addition, swrm_runtime_suspend() and qcom_swrm_irq_handler() modify
ctrl->intr_mask without locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-swr-s=
ystem-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com?part=3D4
