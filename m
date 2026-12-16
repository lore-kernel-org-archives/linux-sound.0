Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431267;
	b=wEGo8zP5rFn+lLiwbGBwBHRNiY4fm/Kil5L/M4RL9Kdk4fBWll5PKwNhxCG32ohT6wfi
	 cAmjCnOED8lj7MlSgCGH/Ef1o5HKTy0gPUhssFWMsTRNNkFaBMhEx7blgKbb53GPhs2id
	 uHT0lluXIDuShM0xS3sLEBw000bN7C/Am0kvhiTUJugpxSc7d5L9OP2X33UqYwkKCOtV7
	 afuID9frXRoUxOqb8AJlqG9vl1FRcO9gpnI1huVDGYPYXAp21IEpP/PrSzLlZaTFQXqhv
	 WukBtkHMAHFVYxOzeq2/amt6+cgjilC3vdb2rGTAAZ0KIN4ftoBOAmijexegMsJynCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431267;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/d7mRZhFgy2u2W9IXiMmJm5nfAZsKUY6UJhroN/j+Kc=;
	b=dPqbI0ddZXeBEZGzmBoqcN6aHCe7YI5obVZS3tpbhgHAweZ3L+KHGLXDfb+KlU/XgklI
	 Woj96NmVyqAiC/no17Trb+KxhPDQEQnXOdDaI6r5bWy6ESmprdBKhvGnGd2PHnIUq3TXT
	 raXTeFfgU5IK+JbAaE3/H2szanHRmtcZfWhojH8BY/GiCPo37ZVm6BeL/Y7HaMk3Sy0XK
	 KOcTAse8xefFU8ALbY8jR7i7z7Xb33ri/IOREjGoZJVV+hR17zW+WQi8y0G4u/Abk8QO1
	 aX7PK4JiPMTb8WuaXWqB/ScwLXCM3hBr1hQ1YnOgLR3muNQXZtMTNwT8b+8GZDGaUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=COUMuGjX;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9CD606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9CD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=COUMuGjX
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rnkoSsaoZkaGdPdiTO5MuVlhL6VbPBpqv7+R1H7LL54=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797431264; v=1; x=1798036064;
 b=COUMuGjXJ/8fzV9eUVVfeAxhRvtl6XIiQRWS2QKJCqN7mQpVr3yhp4kWaCy2OD3C1RjEhFAb
 0+fy5a+qbmqgWCH03ICw+waroJfgzMotaLLiDVIiP4Y0m2ljemwsWhde390KHm1djcl+mbC9ELU
 xFcacnk+oG7qUo101tFkqAZM=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8acca2f276b6aa55;
	Wed, 16 Dec 2026 14:27:44 +0000
X-Mizu-Trace-ID: 8acca2f276b6aa55
X-Migadu-Flow: FLOW_OUT
Message-ID: <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
Date: Wed, 16 Dec 2026 15:26:19 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soundwire: qcom: Stop accessing the controller while the
 audio DSP is down
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 14:58, Shawn Guo wrote:
> The SoundWire controllers in the LPASS can't be accessed while the
> audio DSP is down. On the Lenovo Yoga Slim 7x, stopping the ADSP
> through the remoteproc sysfs interface while audio is playing triggers
> a hard reset of the machine about 10 seconds later, when the controller
> runtime suspends and reads its command FIFO status. Stopping the ADSP
> while audio is idle is fine, as nothing accesses the controllers then.

Maybe a stupid question but why are you trying to stop the audio DSP
while something that depends on the DSP is active?

This entire patch feels like the device model and power/clock
dependencies between DSP and controller aren't quite right.
> Register for the LPASS SSR notifications. Before the DSP shuts down,
> while it is still running, stop accessing the controller and take a
> runtime PM reference so that it doesn't suspend. If it is active, also
> disable its interrupt and turn off hclk then. Once the DSP is up again,
> suspend the controller without accessing it. Its next resume enables
> hclk, which fails until the LPASS clock votes are restored, then marks
> the peripherals unattached, since they lost sync with the bus or were
> reset with it, and resets and enumerates the bus.

again shouln't you have some kind of device_link or a strict
parent-child relationship so that the frameworks take care of power
management transition in an orderly fashion.

> +/*
> + * The controller sits in the LPASS, which is unclocked while the audio DSP is
> + * down. Accessing it then resets the SoC, so don't.
> + */
>  static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
>  				  u32 *val)
>  {
> +	if (READ_ONCE(ctrl->dsp_down)) {
> +		*val = 0;
> +		return SDW_CMD_FAIL;
> +	}
> +

and what now? how are upper layers supposed to deal with a communication
failure?

Shouldn't the whole point be to *prevent* such situations from occurring?

>  	*val = readl(ctrl->mmio + reg);
>  	return SDW_CMD_OK;
>  }
> @@ -461,6 +481,9 @@ static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
>  static int qcom_swrm_cpu_reg_write(struct qcom_swrm_ctrl *ctrl, int reg,
>  				   int val)
>  {
> +	if (READ_ONCE(ctrl->dsp_down))
> +		return SDW_CMD_FAIL;
> +
>  	writel(val, ctrl->mmio + reg);
>  	return SDW_CMD_OK;
>  }
> @@ -1862,6 +1885,69 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
>  	return ret;
>  }
>  
> +/*
> + * The audio DSP owns the LPASS clocks, so the controller can't be accessed
> + * from when the DSP starts going down until the clock votes are restored
> + * after it is back, which is later than QCOM_SSR_AFTER_POWERUP. Keep the
> + * controller from suspending meanwhile, as suspending accesses it, and reset
> + * the bus on the next resume, whose clock enable only succeeds once the votes
> + * are back.
> + */
> +static int qcom_swrm_ssr_notify(struct notifier_block *nb,
> +				unsigned long action, void *data)
> +{
> +	struct qcom_swrm_ctrl *ctrl = container_of(nb, struct qcom_swrm_ctrl,
> +						   ssr_nb);
> +
> +	switch (action) {
> +	case QCOM_SSR_BEFORE_SHUTDOWN:
> +		if (ctrl->dsp_down_pm_ref)
> +			break;
> +
> +		/* No transfer in flight from here on */
> +		mutex_lock(&ctrl->bus.msg_lock);
> +		WRITE_ONCE(ctrl->dsp_restarted, true);
> +		WRITE_ONCE(ctrl->dsp_down, true);
> +		mutex_unlock(&ctrl->bus.msg_lock);

yuck. what does the lock used for messages on the bus have to do with
power dependencies?

> +
> +		if (pm_runtime_get_if_active(ctrl->dev) > 0) {
> +			/*
> +			 * The DSP is still running, so hclk can still be
> +			 * turned off. Do it now, so that resuming after the
> +			 * restart can only enable it, and access the
> +			 * controller, once the LPASS clocks are back.
> +			 */
> +			disable_irq(ctrl->irq);
> +			clk_disable_unprepare(ctrl->hclk);
> +			ctrl->hclk_released = true;
> +		} else {
> +			pm_runtime_get_noresume(ctrl->dev);
> +		}

that's also weird, the use of get_if_active() and get_noresume() on two
sides of a branch doesn't sound good to me - all kinds of race
conditions could happen.

> +		ctrl->dsp_down_pm_ref = true;
> +		dev_dbg(ctrl->dev, "audio DSP going down, controller disabled%s\n",
> +			ctrl->hclk_released ? " while active" : "");
> +		break;
> +	case QCOM_SSR_AFTER_POWERUP:
> +		if (!ctrl->dsp_down_pm_ref)
> +			break;
> +
> +		ctrl->dsp_down_pm_ref = false;
> +		pm_runtime_mark_last_busy(ctrl->dev);
> +		/*
> +		 * Suspend now, without accessing the controller, so that the
> +		 * next user resumes it and resets the bus. If a peripheral is
> +		 * still active, suspend once it isn't.
> +		 */
> +		if (pm_runtime_put_sync_suspend(ctrl->dev) < 0)
> +			pm_request_autosuspend(ctrl->dev);
> +		break;
> +	default:
> +		break;
> +	}
> +
> +	return NOTIFY_OK;
> +}
> +
>  static int qcom_swrm_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -2051,6 +2137,18 @@ static int qcom_swrm_probe(struct platform_device *pdev)
>  	pm_runtime_set_active(dev);
>  	pm_runtime_enable(dev);
>  
> +	/* Only an MMIO controller is in the LPASS */
> +	if (ctrl->mmio) {
> +		ctrl->ssr_nb.notifier_call = qcom_swrm_ssr_notify;
> +		ctrl->ssr_cookie = qcom_register_ssr_notifier("lpass",
> +							      &ctrl->ssr_nb);
> +		if (IS_ERR(ctrl->ssr_cookie)) {
> +			dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
> +				 PTR_ERR(ctrl->ssr_cookie));
> +			ctrl->ssr_cookie = NULL;
> +		}
> +	}
> +
>  #ifdef CONFIG_DEBUG_FS
>  	ctrl->debugfs = debugfs_create_dir("qualcomm-sdw", ctrl->bus.debugfs);
>  	debugfs_create_file("qualcomm-registers", 0400, ctrl->debugfs, ctrl,
> @@ -2082,6 +2180,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
>  {
>  	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
>  
> +	if (ctrl->ssr_cookie)
> +		qcom_unregister_ssr_notifier(ctrl->ssr_cookie, &ctrl->ssr_nb);
> +
>  	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
>  		pm_runtime_disable(&pdev->dev);
>  		if (!pm_runtime_status_suspended(&pdev->dev))
> @@ -2161,15 +2262,53 @@ static int swrm_runtime_resume(struct device *dev)
>  	int ret;
>  
>  	/* no bus of its own; the primary restarts the link */
> -	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
> -		return clk_prepare_enable(ctrl->hclk);
> +	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
> +		ret = clk_prepare_enable(ctrl->hclk);
> +		if (!ret) {
> +			WRITE_ONCE(ctrl->dsp_restarted, false);
> +			WRITE_ONCE(ctrl->dsp_down, false);
> +		}
> +		return ret;
> +	}
>  
>  	if (ctrl->wake_irq > 0)
>  		qcom_swrm_mask_wake_irq(ctrl);
>  
> -	clk_prepare_enable(ctrl->hclk);
> +	/*
> +	 * hclk can't be enabled without the LPASS clock votes, e.g. while the
> +	 * audio DSP is down, and the controller can't be accessed without it.
> +	 */
> +	ret = clk_prepare_enable(ctrl->hclk);
> +	if (ret) {
> +		dev_err_ratelimited(dev, "failed to enable hclk: %d\n", ret);
> +		if (ctrl->wake_irq > 0)
> +			qcom_swrm_unmask_wake_irq(ctrl);
> +		return ret;
> +	}
>  	enable_irq(ctrl->irq);
>  
> +	if (READ_ONCE(ctrl->dsp_restarted)) {
> +		WRITE_ONCE(ctrl->dsp_restarted, false);
> +		WRITE_ONCE(ctrl->dsp_down, false);
> +		dev_dbg(dev, "audio DSP restarted, resetting the bus\n");
> +
> +		/* The peripherals lost sync with the bus, or were reset with it */
> +		sdw_clear_slave_status(&ctrl->bus,
> +				       SDW_UNATTACH_REQUEST_MASTER_RESET);
> +		reset_control_reset(ctrl->audio_cgcr);
> +		swrm_restart_link(ctrl);
> +
> +		/* swrm_restart_link() only enumerates without clock stop */
> +		if (!ctrl->clock_stop_not_supported) {
> +			wait_for_completion_timeout(&ctrl->enumeration,
> +						    msecs_to_jiffies(TIMEOUT_MS));
> +			qcom_swrm_get_device_status(ctrl);
> +			sdw_handle_slave_status(&ctrl->bus, ctrl->status);

this is super-odd, this should be done by the SoundWire core. Drivers
aren't supposed to deal with enumeration and device status directly.


