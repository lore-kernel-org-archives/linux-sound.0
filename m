Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548086;
	b=5oURsbs2EOXha3MHyAPe27Efdfb7Hb1ia1/hFg6hOn/9JhKhCrUHLIH4nqZgbAHMjgvv
	 rks3tzwyWTpYQs1V+vIAY5dQGIlZ49pGmMsJosltWk7IwGDs7y1uHYl3/ECffRpw/cs5X
	 +1s+9MaewcHnbaxE/IP5Qy2pcu1JCnFGltkqwPP5Lr7BPWHSTuiyA5F+u0/XIala0j8UA
	 DExM3O4PdNapAT+Dq57RrlMrMMtttgsCNaPxocYM/z2EnEPI4YV2xkjejDUom3L4oBHbo
	 Omb54yMh32th2yCbtJ4tzuQ8jbuoix5cDAmUussUYXjpuO1hn6ogk139kbytG/MW+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548086;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YgKjKTSRrOeNYQb2JPzwuPg9zsFS0LD0QfYLMb6Y3VU=;
	b=Ee+VOdWgNBL0bZsyi4/ZG3OJsOls+2veNdAp4gUdr0e9ejFAESwB5uAPdGGNiNBMwoYo
	 MiL+ElbMKvvSgbZ7hMK3VCEGUH4ewHQRoTOTqnrzcuA3DWx888MlQHPg1vzQV/HCaTr/V
	 dvLKf1JUGMEmrsiJettIjrFA6dZhBHUDr4wVr2hzjHKTFKFz3aLaJFMPxSVxYci2vNwKJ
	 R4PeKcJbfngVt3GTwAGDv7VtyVIYm/8G0mo+7bpxwu4ClWuAL4D22vTcOZ/j2N1EbKwuw
	 xmbioaRF82W6KwhQRSr+EA3dgi4O2Ysto0yIo1/ydGoz59N0SxswTMc9GVxbQgaslog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UxHTqkvz;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D648606A332
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D648606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UxHTqkvz
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dJ+maKtMJgJhYsjkJHAYQFK27tceTvljgiuDTWIspvo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548083; v=1; x=1798152883;
 b=UxHTqkvzAnyHrVzsKy38mcPbYJ80XnxjkTu9UcNdBo38WQLhGz/CbFe+y/YzIwQgoNykxtq2
 RIOEss+Q3yGb7qOKt0GnyNdKSZF3lUeB/Ux+/ah6O/YyLnVRUHm4dOWE1FvE6jUhuTFAjouoy2W
 M9BQLwQ/s/FANiKfFcL03L+Y=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 24c64b20c3fcdc7f;
	Thu, 17 Dec 2026 22:54:43 +0000
X-Mizu-Trace-ID: 24c64b20c3fcdc7f
X-Migadu-Flow: FLOW_OUT
Message-ID: <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
Date: Thu, 17 Dec 2026 23:42:47 +0100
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
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>>> +static int amd_acp7x_sdw_suspend(struct amd_sdw_manager *amd_manager)
>>> +{
>>> +    struct sdw_bus *bus = &amd_manager->bus;
>>> +    int ret;
>>> +
>>> +    if (bus->prop.hw_disabled) {
>>> +        dev_dbg(bus->dev, "SoundWire manager %d is disabled,
>>> ignoring\n", bus->link_id);
>>> +        return 0;
>>> +    }
>>> +    if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>>> +        acp_disable_sdw_interrupts(amd_manager);
>>> +        cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>> +        cancel_work_sync(&amd_manager->amd_sdw_work);
>>> +        acp_sdw_wake_enable(amd_manager, false);
>>> +        ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>>> +        if (ret)
>>> +            return ret;
>>> +        ret = amd_sdw_clock_stop(amd_manager);
>>> +        if (ret)
>>> +            return ret;
>>> +        acp_enable_sdw_interrupts(amd_manager);
>>> +    } else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>>> +        acp_disable_sdw_interrupts(amd_manager);
>>> +        cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>> +        cancel_work_sync(&amd_manager->amd_sdw_work);
>>> +        acp_sdw_wake_enable(amd_manager, false);
>>> +        ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>>> +        if (ret)
>>> +            return ret;
>>> +        ret = amd_sdw_clock_stop(amd_manager);
>>> +        if (ret)
>>> +            return ret;
>>> +        ret = acp_disable_sdw_manager(amd_manager);
>>> +        if (ret)
>>> +            return ret;
>>> +    }
>>> +    return acp_sdw_set_device_state(amd_manager,
>>> AMD_SDW_DEVICE_STATE_D3);
>>> +}
>> this routine doesn't seem to have anything specific to ACP7, is this a
>> missed opportunity to move the code to common parts?
> ACP7B/7E/7F use a completely different set of hardware registers
> across the entire suspend sequence compared to ACP6.3/7.0/7.1/7.2.
> The hw_ops dispatch table abstracts the register-level differences
> behind common call sites, but the underlying implementation is
> generation-specific throughout. Merging the two into a common
> helper would obscure that distinction without reducing the actual
> per-generation code.

I think you missed my point. This is a hardware-specific helper with an
acp7x prefix that relies on other generic abstracted helpers. That mix
of hardware-specific flows and generic helpers is somewhat odd.

>>> +static int amd_acp7x_sdw_post_bank_switch(struct sdw_bus *bus)
>>> +{
>>> +    u32 frame_size, frame_rate;
>>> +    u32 us_delay;
>>> +
>>> +    frame_size = bus->params.row * bus->params.col;
>>> +    if (!frame_size || !bus->params.curr_dr_freq)
>>> +        return 0;
>>> +
>>> +    frame_rate = bus->params.curr_dr_freq / frame_size;
>>> +    if (!frame_rate)
>>> +        return 0;
>>> +
>>> +    /* Wait for one frame period after switching banks. */
>>> +    us_delay = 1000000 / frame_rate;
>>> +    udelay(us_delay);
>>> +    return 0;
>>> +}
>> this is interesting, is the delay to
>> a) prevent a new command from being sent?
>> b) prevent any status from being read?
>> c) all of the above and more?
> Neither (a) nor (b) — the delay is to prevent DMA from being
> enabled before the new banked parameters have settled in
> hardware.

Wow. I didn't expect this reply at all. The entire design philosophy
behind the bank switch mechanism was that the DMAs are armed and
enabled, FIFOs full. The bank switch done at a precise point is the
final trigger.

To enable a DMA *after* a bank switch makes me wonder how samples will
be aligned to the transport frames? You'll lose the deterministic
behavior we worked so hard to define in the standard... I don't quite
get how this would work in a synchronized multi-link setting that you
mentioned.

> After the bank switch response is received, the new banked
> transport parameters and channel enable settings take additional
> time to fully propagate in hardware on ACP7B/7E/7F. This affects
> clock scaling scenarios — both scale-up and scale-down —
> regardless of whether the frame shape is fixed or dynamic.
> Enabling DMA before the new parameters settle causes audio
> corruption, noise, and intermittent bus clash errors.

This is even more puzzling.

Are the problems for new streams, or would an existing stream be
impacted as well? The clock scaling does not change how quickly a given
stream pushes data on the link, and if a stream is already enabled the
DMA shouldn't expect any change of data rate if the frame size changes.
In theory a bank switch with a clock change should not result in any
audio glitches on existing streams that keep going.

> The one-frame period (1,000,000 / frame_rate us) was determined
> empirically and is sufficient across all tested configurations.
> The delay is applied unconditionally; in non-scaling scenarios
> it is at most a few tens of microseconds and has no measurable
> impact on stream startup latency.
> 
> We will update the comment to document this.

A software-defined delay is far from great, if this causes samples to be
handled in unpredictable manners and pushed in different frames.

You may want to let OEMs/integrators disable clock scaling if they do
need precise timing on the link?



