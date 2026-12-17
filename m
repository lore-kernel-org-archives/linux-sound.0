Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502918;
	b=ncURO5gw93LNCz9W0Yq54I+wRZC7NMcn8a8DIrXk14paiV8Q9I8kQ9SdhidEktnLF3kA
	 QGeNkVJpxEfTsy41IzvdA03wDSK8PdmYWZhu0q1VG1bZUNi64EWa4RvzK7ffrZfa+c/cW
	 G9rW7wN5oNR9szUYpM4cpK5pLV8vaWXP3SwVp00zXJVBzi3aw14zwEMxHGYjhHwqOAgHr
	 puPlLO2EDZoWTutleGiwP7JElaxctTCm3gcad5AQ/opPdu9vnnoj1bRjecwkSQl72Sab9
	 eL2LPqTX8Jn17VDWUdv1xGcf9POqAVixqNvzp9d1iT5hzsZOFm0BeFvy7IIcSreM/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502918;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EZUFxkygHakKeyEguTguS2u3CPCIIbXiYbP/XGcB3NY=;
	b=XWTWNv3OlOt62R6oAZqPDMuG3Dy9FvAZieCI9yGLBa/Th0CKdqkTdX/fPtO+z3RuZV6y
	 tXUXwG4A+NX6rmjT7Kn/bDoiUKKCnd6TSIC90Q3UujAm+2KM5SR4hGuJZyMvqZA6aDa40
	 NzbztWIyzhAiADYavJxEVwWe+csYnBtX9Xw8RfCxy9QqP+S4mGrbwnTc7QDGDGTmSA/4d
	 fwT3rj/3XcbKE1SPhqspn95Ca32Hx+Oe+3SjSvtKiouZNUvyTGU3FS66QhebqTb784/pg
	 g0tWQDjb5/MKQPxtrLfRhcCCr6wM3xI5dF+N6760SYheSPoA/eyFFgiDMfw0NOQGmWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qdX6DwJ8;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85781606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 10:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85781606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qdX6DwJ8
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xD43PfGkLZ/MkxJ/cUr3EJVEmxHwNR1zdTJ1Tym0Lm4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797502915; v=1; x=1798107715;
 b=qdX6DwJ8g8OQZf/ImEBxMswyFb4CaUM1tQ8AbeaCIqE4BvjM62lf1I4qR6RaN6Ypmut/c0fW
 sCu2SGZnAJyq3g8j7ssSLj495KADPaqPUnb6Tyb1MA93dp9ZtaPbvpuR9yKdwc+suznqSF5xsTH
 DJI8uZL2g8RiKYM1Z1yFla5U=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a1d14e55f404ed1d;
	Thu, 17 Dec 2026 10:21:55 +0000
X-Mizu-Trace-ID: a1d14e55f404ed1d
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
Date: Thu, 17 Dec 2026 11:20:00 +0100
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
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
 <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
 <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>>> The SoundWire controllers in the LPASS can't be accessed while the
>>> audio DSP is down. On the Lenovo Yoga Slim 7x, stopping the ADSP
>>> through the remoteproc sysfs interface while audio is playing triggers
>>> a hard reset of the machine about 10 seconds later, when the controller
>>> runtime suspends and reads its command FIFO status. Stopping the ADSP
>>> while audio is idle is fine, as nothing accesses the controllers then.
>>
>> Maybe a stupid question but why are you trying to stop the audio DSP
>> while something that depends on the DSP is active?
> 
> Thank you for the reviewing, Pierre-Louis!
> 
> Not a stupid question. Two reasons:
> 
>  - The ADSP can crash at any time, and remoteproc then restarts it,
>    whatever is using it. Playback is the most likely moment for that.
>    Stopping it through sysfs is how I reproduce the crash case.

I don't completely disagree with the problem statement, just that if the
DSP crashes then why not restart cleanly from a clean slate assuming
that nothing is actually operational on the SoundWire side.

>  - The remoteproc sysfs interface lets user space stop and start the
>    ADSP whenever it wants, and the kernel has no say in when that
>    happens. Whatever the timing, that must not leave audio broken, let
>    alone hard reset the machine, which is what happens today on the
>    Yoga Slim 7x.

The sysfs interface may be used at any time, but you do control what
happens if a restart is requested. You could very well have a structured
power-down/power-up sequence that models dependencies and timing.

>> This entire patch feels like the device model and power/clock
>> dependencies between DSP and controller aren't quite right.
>>> Register for the LPASS SSR notifications. Before the DSP shuts down,
>>> while it is still running, stop accessing the controller and take a
>>> runtime PM reference so that it doesn't suspend. If it is active, also
>>> disable its interrupt and turn off hclk then. Once the DSP is up again,
>>> suspend the controller without accessing it. Its next resume enables
>>> hclk, which fails until the LPASS clock votes are restored, then marks
>>> the peripherals unattached, since they lost sync with the bus or were
>>> reset with it, and resets and enumerates the bus.
>>
>> again shouln't you have some kind of device_link or a strict
>> parent-child relationship so that the frameworks take care of power
>> management transition in an orderly fashion.
> 
> I agree it would be nicer if the frameworks handled it, but I don't see
> a dependency they could act on here. What the controller depends on is
> the LPASS clock votes, which the DSP drops when it stops. The DSP is a
> remoteproc whose platform device stays bound across a stop or a crash,
> and it has no runtime PM state that reflects whether it is running, so
> a device link to it would never trigger. The clock controller providing
> the votes is kept across DSP restarts on purpose, so that its consumers
> aren't torn down and probed again on every restart [1].
> 
> The SSR notifier is what other drivers in the LPASS use for this.
> qcom-ngd-ctrl, the SLIMbus controller, registers for the "lpass" SSR
> notifications, takes a runtime PM reference without resuming on
> QCOM_SSR_BEFORE_SHUTDOWN, disables the controller, and brings it back
> after QCOM_SSR_AFTER_POWERUP. This patch does the same for the
> SoundWire controller.

Without background on the hardware, this explanation is unfortunately
not very clear for me.

The part that I don't really understand is that even if you receive a
notification, you still have lots of minor steps (prepare/enable clock),
racy state variables (dsp_down, dsp_restarted, etc).

The use of suspend on power-down is questionable, in that suspend can
legitimately generate accesses to the bus.

You are also doing too much by checking if the DSP is still running in
the power_down notification, and suspending during the power_up. That's
very confusing. It'd be way simpler if you did things one step at a
time, e.g. power_down means a teardown and power_up a complete bus restart.

>>> +/*
>>> + * The controller sits in the LPASS, which is unclocked while the audio DSP is
>>> + * down. Accessing it then resets the SoC, so don't.
>>> + */
>>>  static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
>>>  				  u32 *val)
>>>  {
>>> +	if (READ_ONCE(ctrl->dsp_down)) {
>>> +		*val = 0;
>>> +		return SDW_CMD_FAIL;
>>> +	}
>>> +
>>
>> and what now? how are upper layers supposed to deal with a communication
>> failure?
>>
>> Shouldn't the whole point be to *prevent* such situations from occurring?
> 
> Preventing it is the point, and the runtime PM reference does that for
> the access that resets the machine today, the one in runtime suspend.
> The check on register access is for the crash case: there, the DSP is
> already gone at QCOM_SSR_BEFORE_SHUTDOWN, and the stream teardown that
> follows when the sound card goes away still disables and deprepares the
> stream, which transfers on the bus. Failing those transfers is the only
> safe option, and the teardown carries on regardless, as the card is
> being removed. I'll document it as that in v2.

Yeah but the entire stream state machine assumes the hardware is
functional. It doesn't make sense to disable/deprepare a stream if the
hardware is gone already. Somehow you need a kill switch for the whole
SoundWire bus/streams, where you only deal with clock/power usage. On
restart you assume that it's a hardware/bus reset and work from there.

>>>  	*val = readl(ctrl->mmio + reg);
>>>  	return SDW_CMD_OK;
>>>  }
>>> @@ -461,6 +481,9 @@ static int qcom_swrm_cpu_reg_read(struct qcom_swrm_ctrl *ctrl, int reg,
>>>  static int qcom_swrm_cpu_reg_write(struct qcom_swrm_ctrl *ctrl, int reg,
>>>  				   int val)
>>>  {
>>> +	if (READ_ONCE(ctrl->dsp_down))
>>> +		return SDW_CMD_FAIL;
>>> +
>>>  	writel(val, ctrl->mmio + reg);
>>>  	return SDW_CMD_OK;
>>>  }
>>> @@ -1862,6 +1885,69 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
>>>  	return ret;
>>>  }
>>>  
>>> +/*
>>> + * The audio DSP owns the LPASS clocks, so the controller can't be accessed
>>> + * from when the DSP starts going down until the clock votes are restored
>>> + * after it is back, which is later than QCOM_SSR_AFTER_POWERUP. Keep the
>>> + * controller from suspending meanwhile, as suspending accesses it, and reset
>>> + * the bus on the next resume, whose clock enable only succeeds once the votes
>>> + * are back.
>>> + */
>>> +static int qcom_swrm_ssr_notify(struct notifier_block *nb,
>>> +				unsigned long action, void *data)
>>> +{
>>> +	struct qcom_swrm_ctrl *ctrl = container_of(nb, struct qcom_swrm_ctrl,
>>> +						   ssr_nb);
>>> +
>>> +	switch (action) {
>>> +	case QCOM_SSR_BEFORE_SHUTDOWN:
>>> +		if (ctrl->dsp_down_pm_ref)
>>> +			break;
>>> +
>>> +		/* No transfer in flight from here on */
>>> +		mutex_lock(&ctrl->bus.msg_lock);
>>> +		WRITE_ONCE(ctrl->dsp_restarted, true);
>>> +		WRITE_ONCE(ctrl->dsp_down, true);
>>> +		mutex_unlock(&ctrl->bus.msg_lock);
>>
>> yuck. what does the lock used for messages on the bus have to do with
>> power dependencies?
> 
> Fair. It was there to make sure no transfer was in flight when the
> controller is marked down, but that isn't needed: after a crash the DSP
> is gone already, and on a stop it is still running at that point, so
> an in-flight transfer is still safe. I'll drop it in v2.
> 
>>> +
>>> +		if (pm_runtime_get_if_active(ctrl->dev) > 0) {
>>> +			/*
>>> +			 * The DSP is still running, so hclk can still be
>>> +			 * turned off. Do it now, so that resuming after the
>>> +			 * restart can only enable it, and access the
>>> +			 * controller, once the LPASS clocks are back.
>>> +			 */
>>> +			disable_irq(ctrl->irq);
>>> +			clk_disable_unprepare(ctrl->hclk);
>>> +			ctrl->hclk_released = true;
>>> +		} else {
>>> +			pm_runtime_get_noresume(ctrl->dev);
>>> +		}
>>
>> that's also weird, the use of get_if_active() and get_noresume() on two
>> sides of a branch doesn't sound good to me - all kinds of race
>> conditions could happen.
> 
> Agreed, a runtime suspend or resume can be in progress between the
> check and the action. I'll rework it in v2 so that it is serialized
> against the runtime PM callbacks.
> 
>>> +		ctrl->dsp_down_pm_ref = true;
>>> +		dev_dbg(ctrl->dev, "audio DSP going down, controller disabled%s\n",
>>> +			ctrl->hclk_released ? " while active" : "");
>>> +		break;
>>> +	case QCOM_SSR_AFTER_POWERUP:
>>> +		if (!ctrl->dsp_down_pm_ref)
>>> +			break;
>>> +
>>> +		ctrl->dsp_down_pm_ref = false;
>>> +		pm_runtime_mark_last_busy(ctrl->dev);
>>> +		/*
>>> +		 * Suspend now, without accessing the controller, so that the
>>> +		 * next user resumes it and resets the bus. If a peripheral is
>>> +		 * still active, suspend once it isn't.
>>> +		 */
>>> +		if (pm_runtime_put_sync_suspend(ctrl->dev) < 0)
>>> +			pm_request_autosuspend(ctrl->dev);
>>> +		break;
>>> +	default:
>>> +		break;
>>> +	}
>>> +
>>> +	return NOTIFY_OK;
>>> +}
>>> +
>>>  static int qcom_swrm_probe(struct platform_device *pdev)
>>>  {
>>>  	struct device *dev = &pdev->dev;
>>> @@ -2051,6 +2137,18 @@ static int qcom_swrm_probe(struct platform_device *pdev)
>>>  	pm_runtime_set_active(dev);
>>>  	pm_runtime_enable(dev);
>>>  
>>> +	/* Only an MMIO controller is in the LPASS */
>>> +	if (ctrl->mmio) {
>>> +		ctrl->ssr_nb.notifier_call = qcom_swrm_ssr_notify;
>>> +		ctrl->ssr_cookie = qcom_register_ssr_notifier("lpass",
>>> +							      &ctrl->ssr_nb);
>>> +		if (IS_ERR(ctrl->ssr_cookie)) {
>>> +			dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
>>> +				 PTR_ERR(ctrl->ssr_cookie));
>>> +			ctrl->ssr_cookie = NULL;
>>> +		}
>>> +	}
>>> +
>>>  #ifdef CONFIG_DEBUG_FS
>>>  	ctrl->debugfs = debugfs_create_dir("qualcomm-sdw", ctrl->bus.debugfs);
>>>  	debugfs_create_file("qualcomm-registers", 0400, ctrl->debugfs, ctrl,
>>> @@ -2082,6 +2180,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
>>>  {
>>>  	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(&pdev->dev);
>>>  
>>> +	if (ctrl->ssr_cookie)
>>> +		qcom_unregister_ssr_notifier(ctrl->ssr_cookie, &ctrl->ssr_nb);
>>> +
>>>  	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
>>>  		pm_runtime_disable(&pdev->dev);
>>>  		if (!pm_runtime_status_suspended(&pdev->dev))
>>> @@ -2161,15 +2262,53 @@ static int swrm_runtime_resume(struct device *dev)
>>>  	int ret;
>>>  
>>>  	/* no bus of its own; the primary restarts the link */
>>> -	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
>>> -		return clk_prepare_enable(ctrl->hclk);
>>> +	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
>>> +		ret = clk_prepare_enable(ctrl->hclk);
>>> +		if (!ret) {
>>> +			WRITE_ONCE(ctrl->dsp_restarted, false);
>>> +			WRITE_ONCE(ctrl->dsp_down, false);
>>> +		}
>>> +		return ret;
>>> +	}
>>>  
>>>  	if (ctrl->wake_irq > 0)
>>>  		qcom_swrm_mask_wake_irq(ctrl);
>>>  
>>> -	clk_prepare_enable(ctrl->hclk);
>>> +	/*
>>> +	 * hclk can't be enabled without the LPASS clock votes, e.g. while the
>>> +	 * audio DSP is down, and the controller can't be accessed without it.
>>> +	 */
>>> +	ret = clk_prepare_enable(ctrl->hclk);
>>> +	if (ret) {
>>> +		dev_err_ratelimited(dev, "failed to enable hclk: %d\n", ret);
>>> +		if (ctrl->wake_irq > 0)
>>> +			qcom_swrm_unmask_wake_irq(ctrl);
>>> +		return ret;
>>> +	}
>>>  	enable_irq(ctrl->irq);
>>>  
>>> +	if (READ_ONCE(ctrl->dsp_restarted)) {
>>> +		WRITE_ONCE(ctrl->dsp_restarted, false);
>>> +		WRITE_ONCE(ctrl->dsp_down, false);
>>> +		dev_dbg(dev, "audio DSP restarted, resetting the bus\n");
>>> +
>>> +		/* The peripherals lost sync with the bus, or were reset with it */
>>> +		sdw_clear_slave_status(&ctrl->bus,
>>> +				       SDW_UNATTACH_REQUEST_MASTER_RESET);
>>> +		reset_control_reset(ctrl->audio_cgcr);
>>> +		swrm_restart_link(ctrl);
>>> +
>>> +		/* swrm_restart_link() only enumerates without clock stop */
>>> +		if (!ctrl->clock_stop_not_supported) {
>>> +			wait_for_completion_timeout(&ctrl->enumeration,
>>> +						    msecs_to_jiffies(TIMEOUT_MS));
>>> +			qcom_swrm_get_device_status(ctrl);
>>> +			sdw_handle_slave_status(&ctrl->bus, ctrl->status);
>>
>> this is super-odd, this should be done by the SoundWire core. Drivers
>> aren't supposed to deal with enumeration and device status directly.
> 
> This is the sequence the qcom driver already uses: the controller
> enumerates in hardware, and the driver passes the result to the core
> with sdw_handle_slave_status(), in probe, in the interrupt handler, and
> in runtime resume for buses without clock stop. The patch reuses it for
> a bus that was reset. A core helper for re-enumerating after a manager
> reset would be cleaner, and I'm happy to look at one, but it would also
> change the existing callers.
Humm, not sure what enumeration means for a controller. The enumeration
sequence is defined in the SoundWire spec only for peripherals.
