Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518762;
	b=3l/bHXB86ScZ78QR4Jzh6Lov31FKRxW6/JC8vo1iKGq7Mr4l1Wk2fAe/bBrAmQj5yl14
	 FkKF5uS5uSE6eX7A82lpzJ2afHPH2qY7j8BSyrfLlJ9BeYsgrTF6QJGQZBrfLJN7aN9to
	 cPgddyWoZz18rTP4VrkYwF6kR1f8f1kg4eC4IwJk1mrt5slTqI/KSNmxQAp4K4hU8WB4W
	 0YaZWYIzEW/LyARFJ5I+Z0ZRz5MtMHCj12GjTVIbW18L+j7J8HeVDHxVSIEPChyTHKwvk
	 cz3VdRulOyxq8qOtwwHOs08oyP0W4FRWotjSAwyzNGczYX9dB12ve1RWuMLbQBjuuPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518762;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LdamqQxIZOBbmZ45Zt8Kp8TBNxDml6tJT7pBxQWHTvE=;
	b=NVNUmLv5BY+EglOS9oWavojtXoPDdwvOKEmjqXb9qNXwRw8/Sfw1GDbDUtCmrCGvtNzN
	 cTzKCK2YGKmuJ+T/Xf1qJIOW+J4mqe9LD0eGzuqgNE2BerGtXkoJmV/V5ktT9zb14oEmL
	 EaU8phlVNeLQ2edlT4xUJdpBRtTVUnyu497FAw/kiy8P8wqVf0V55OWwC5xyDuyr2axoX
	 8mmDrm0kaOk1piuNlE88VfBbZS52sBF+As7yHLjajRuGn5hEzy/FRK6N+HdlQjKuohXNB
	 kGlF+KxBGcwp6+FhoIxmQYx5wpXvmmPqySUM0q5jeXjEYSXruXktlOvfz1AXnGjDAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="sOi/RR/0";
	arc=none smtp.remote-ip=95.215.58.197
Received: from mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F52606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sOi/RR/0
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2p5SfkZZHTZ3Kg8Dg+7Q6jbX0KEri+YIEBUJPs38WhE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518759; v=1; x=1798123559;
 b=sOi/RR/05Swhab8GmkuIU0oeAA6fJLtm0jXBsnpTePFv4I1eGeLJqAQQSDEFNQIOFRJXW4Zn
 cNB/aogJgA52dEAjy3ieB0DZ3oi6b0eTOX7zxT98IN0Ov/zYcPAHaWj7/zJPwC1rD9bv1ZEaF+I
 VGKvSewpLNaJiMOt+NF3tUEk=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7b286d442df77efe;
	Thu, 17 Dec 2026 14:45:59 +0000
X-Mizu-Trace-ID: 7b286d442df77efe
X-Migadu-Flow: FLOW_OUT
Message-ID: <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
Date: Thu, 17 Dec 2026 15:21:48 +0100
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
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +static u32 amd_sdw_set_initial_frame_shape(u32 rows, u32 cols)
> +{
> +	u32 val = 0;
> +	int c;
> +	int r;
> +
> +	r = sdw_find_row_index(rows);
> +	c = sdw_find_col_index(cols);
> +	val = FIELD_PREP(AMD_SDW_MCP_FRAME_SHAPE_ROW_MASK, r);
> +	val |= FIELD_PREP(AMD_SDW_MCP_FRAME_SHAPE_COL_MASK, c);
> +	return val;
> +}

...

> +	/*
> +	 * Sync rows_index/cols_index and bus params from the already-selected
> +	 * default_row/col. For dynamic_frame, these were set by compute_params()
> +	 * in the frequency switch-case; for static frame, they come from firmware.
> +	 * Both set_frameshape() and pre_bank_switch() rely on these fields.
> +	 */
> +	amd_manager->cols_index = sdw_find_col_index(prop->default_col);
> +	amd_manager->rows_index = sdw_find_row_index(prop->default_row);
> +	bus->params.col = prop->default_col;
> +	bus->params.row = prop->default_row;
> +	val = amd_sdw_set_initial_frame_shape(prop->default_row, prop->default_col);
> +	writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK0);
> +	writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK1);

nit-pick: why not use amd_acp7x_sdw_set_frameshape(), or at least avoid
to call sdw_find_col_index/sdw_find_row_index twice


> +static int amd_acp7x_sdw_suspend(struct amd_sdw_manager *amd_manager)
> +{
> +	struct sdw_bus *bus = &amd_manager->bus;
> +	int ret;
> +
> +	if (bus->prop.hw_disabled) {
> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
> +		return 0;
> +	}
> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
> +		acp_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);
> +		acp_sdw_wake_enable(amd_manager, false);
> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
> +		if (ret)
> +			return ret;
> +		ret = amd_sdw_clock_stop(amd_manager);
> +		if (ret)
> +			return ret;
> +		acp_enable_sdw_interrupts(amd_manager);
> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
> +		acp_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);
> +		acp_sdw_wake_enable(amd_manager, false);
> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
> +		if (ret)
> +			return ret;
> +		ret = amd_sdw_clock_stop(amd_manager);
> +		if (ret)
> +			return ret;
> +		ret = acp_disable_sdw_manager(amd_manager);
> +		if (ret)
> +			return ret;
> +	}
> +	return acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
> +}

this routine doesn't seem to have anything specific to ACP7, is this a
missed opportunity to move the code to common parts?
> +
> +static int amd_acp7x_sdw_suspend_runtime(struct amd_sdw_manager *amd_manager)
> +{
> +	struct sdw_bus *bus = &amd_manager->bus;
> +	int ret;
> +
> +	if (bus->prop.hw_disabled) {
> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
> +		return 0;
> +	}
> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
> +		acp_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);
> +		acp_sdw_wake_enable(amd_manager, true);
> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
> +		if (ret)
> +			return ret;
> +		ret = amd_sdw_clock_stop(amd_manager);
> +		if (ret)
> +			return ret;
> +		acp_enable_sdw_interrupts(amd_manager);
> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
> +		acp_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);
> +		acp_sdw_wake_enable(amd_manager, true);
> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
> +		if (ret)
> +			return ret;
> +		ret = amd_sdw_clock_stop(amd_manager);
> +		if (ret)
> +			return ret;
> +		ret = acp_disable_sdw_manager(amd_manager);
> +		if (ret)
> +			return ret;
> +	}
> +	ret = acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
> +	if (ret)
> +		return ret;
> +	if (amd_manager->wake_en_mask) {
> +		u32 val = readl(amd_manager->acp_mmio + ACP_PME_EN);
> +
> +		if (!val) {
> +			writel(1, amd_manager->acp_mmio + ACP_PME_EN);
> +			dev_dbg(amd_manager->dev, "ACP_PME_EN enabled\n");
> +		}
> +	}

same here, the only hardware-specific part seeems to be this one, can
this routine be pushed to common parts?

> +	return 0;
> +}
> +
> +static int amd_acp7x_sdw_resume_runtime(struct amd_sdw_manager *amd_manager)
> +{
> +	struct sdw_bus *bus = &amd_manager->bus;
> +	u32 wake_en;
> +	int ret;
> +
> +	if (bus->prop.hw_disabled) {
> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
> +		return 0;
> +	}
> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
> +		if (ret)
> +			return ret;
> +		ret = acp_sdw_clock_stop_exit(amd_manager);
> +		if (ret)
> +			return ret;
> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
> +		mutex_lock(amd_manager->acp_sdw_lock);
> +		wake_en = readl(amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
> +		wake_en &= ~BIT(amd_manager->instance);
> +		writel(wake_en, amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
> +		mutex_unlock(amd_manager->acp_sdw_lock);

isn't this in a helper already?

> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
> +		if (ret)
> +			return ret;
> +		sdw_clear_slave_status(bus, SDW_UNATTACH_REQUEST_MASTER_RESET);
> +		ret = acp_sdw_clk_init_ctrl(amd_manager);
> +		if (ret)
> +			return ret;
> +		ret = acp_init_sdw_manager(amd_manager);
> +		if (ret)
> +			return ret;
> +		acp_enable_sdw_interrupts(amd_manager);
> +		ret = acp_enable_sdw_manager(amd_manager);
> +		if (ret)
> +			return ret;
> +		acp_sdw_set_frameshape(amd_manager);
> +	}
> +	return acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D0);
> +}

again this looks like a candidate for a common helper, you've done 95%
of the work but stopped short of making this code shareable between
generations.

> +static int amd_acp7x_sdw_post_bank_switch(struct sdw_bus *bus)
> +{
> +	u32 frame_size, frame_rate;
> +	u32 us_delay;
> +
> +	frame_size = bus->params.row * bus->params.col;
> +	if (!frame_size || !bus->params.curr_dr_freq)
> +		return 0;
> +
> +	frame_rate = bus->params.curr_dr_freq / frame_size;
> +	if (!frame_rate)
> +		return 0;
> +
> +	/* Wait for one frame period after switching banks. */
> +	us_delay = 1000000 / frame_rate;
> +	udelay(us_delay);
> +	return 0;
> +}

this is interesting, is the delay to
a) prevent a new command from being sent?
b) prevent any status from being read?
c) all of the above and more?



