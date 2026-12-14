Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=VqqLzFKLFhNCAKWXcJWBAJfZoz4cuDnQnLZcGnaj+8b2I1exd7qLI5p/xDg6EUggXEuv
	 PevuNK2TvSASrfoiJCCc/6brsBIprtvlPK43iseCNBnHQGpFsYvs/nO7Iyi8LeBJCjSwg
	 U6Untryk2/zHOPB8lOQ1/ru0TjtbGFncIHHk+tJWX5+8NTM+ytQM8dVY5DVwS6/EmbaUp
	 VmUcVUSn+wR/D3jDDeWJOz6XS8J++56fjiRQq5YGyPFydHsmjLAa/e79VpobqGEWcyao2
	 +m9MZ41PJHYg00Sv2IuTrxKuXR8h3/4gj5xCNQKSxRtaEaA5g/27wStw0hV2nMq0j1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=APpgZCQL2zbbTtkYXz2EZnfwHxAM4tBJrMB0rbg0ICI=;
	b=S+XppZlKV59e9CXlE3SS6W0yzBcitDR1Uz3yPRkgXf3xwCGZY2PFQHZIqOO2WakS3ZWy
	 i8oYDk+gGz7JHLaaU1GbkPdH9nhESqr+R97K3uxgakUtKp4TEWE9saDqZNwD6+ColHcME
	 CD74ARyPxaIr+/02N9H3VwCsTVeHYUKcyokS8hw48qYVV2vNi1/fFoVyDx3Ux7IXio032
	 5N5ht3HxiKyXRfDfLkkb4peYTbcTwnjF8+Zw2CmpnfHcx511YUrNmwdI6Dg4hssWxguNV
	 nt7kXsLM2dpQjgWixDtzc8mUMa37SrA/qbDJ6Bw5jT3TBx/NDGsecg6t7Bg+AnJtDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRdhzLvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1DA606DF0F;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRdhzLvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5B01F01574;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=APpgZCQL2zbbTtkYXz2EZnfwHxAM4tBJrMB0rbg0ICI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XRdhzLvDVXrBeTI4qEOIAM4WhtZeOr81Do4edPVLyanL1WDnrJAalWxWktKHEMT3e
	 CmIuAzcQSM5x8H15l+AJY1EI5z9+wdPLIHQKgF3mAj9wQ/N4wl2GHtFHZIEVE/allG
	 gPJdvJWlO2KkEnMosXSW2argrr0rZmjqE44u8bANeWC9fsPj7ZDzQlz1v3dXlE6h/W
	 EKphhRDVH55HpxqhS6jPk3LaujpdzZpKhpkhzSTG7yBbpqiPxU3rkOH7o0hYMsZWgN
	 WDgarjah6Nb/f1L1Bh8fxlXDuCpRy8pDfvNRJ+Gf9DbeNa/wp3GFVJ0BssIPQ/h52w
	 1oF3MkryQoVTw==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mark Brown <broonie@kernel.org>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-kernel@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [PATCH] ASoC: uda1380: cancel the flush work on remove
Message-ID: <20261214-solemn-viridian-stoat-d32bc5@quoll>
References: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:29:18 +0800, Hao Jiang wrote:
> uda1380_i2c_probe() allocates struct uda1380_priv with devm_kzalloc_flex(),
> and uda1380_probe() initializes uda1380->work with INIT_WORK().  The DAI
> trigger uda1380_trigger() queues that work with schedule_work() on PCM
> start and stop.  The i2c driver has no .remove callback, so nothing
> cancels the work before i2c_device_remove() calls devres_release_group()
> and frees the uda1380 data.  A work item that is queued but has not run
> yet then executes uda1380_flush_work() on the freed data, reads
> uda1380->component and uda1380->i2c, and calls uda1380_write(), which
> reads the freed uda1380 again and sends i2c transfers for a client that
> is already gone.
> 
> A KASAN report in uda1380_write() obtained with the unmodified driver on
> Linux 7.4-rc6 is included below.
> 
> Add uda1380_i2c_remove(): unregister the ASoC component and then cancel
> the work synchronously.  i2c_device_remove() runs driver->remove()
> before devres_release_group(), so the uda1380 data and the component are
> still alive while cancel_work_sync() waits.  Unregistering the component
> first takes its DAIs off the global list, so no new trigger can queue the
> work once removal has started; cancel_work_sync() then also waits for an
> already queued or running instance.  remove() runs in sleepable context.
> 
> Fixes: ef9e5e5c31cb ("ASoC: UDA1380: change decimator/interpolator register handling")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LIST=y, CONFIG_PROVE_LOCKING=y; kasan_multi_shot=1 on the
> command line) with a test harness that binds the unmodified driver to a
> fake i2c adapter and drives the component probe and the DAI trigger.
> Without the patch the same sequence reports slab-use-after-free in
> uda1380_write() and uda1380_flush_work() (3/3 runs); with the patch
> applied the same sequence produces no KASAN report (2/2 runs).
> A reproducer is available privately on request.
> 
>  [    7.638566] BUG: KASAN: slab-use-after-free in uda1380_write+0x1de/0x310 [snd_soc_uda1380]
>  [    7.638574] Read of size 8 at addr ffff88800c1f1290 by task kworker/0:1/12
>  [    7.638592] Workqueue: events uda1380_flush_work [snd_soc_uda1380]
>  [    7.638601] Call Trace:
>  [    7.638654]  uda1380_write+0x1de/0x310 [snd_soc_uda1380]
>  [    7.638695]  uda1380_flush_work+0x91/0x110 [snd_soc_uda1380]
>  [    7.638702]  process_one_work+0x5a2/0xcf0
>  [    7.638782] Allocated by task 77:
>  [    7.638798]  devm_kmalloc+0x57/0x140
>  [    7.638802]  uda1380_i2c_probe+0x23/0x170 [snd_soc_uda1380]
>  [    7.638878] Freed by task 77:
>  [    7.638892]  kfree+0x31f/0x500
>  [    7.638899]  devres_release_group+0x144/0x1d0
>  [    7.638902]  i2c_device_remove+0x67/0xd0
>  [    7.638938] Last potentially related work creation:
>  [    7.638954]  queue_work_on+0x77/0x80
>  [    7.638957]  uda1380_trigger+0x99/0xe0 [snd_soc_uda1380]
> 
>  sound/soc/codecs/uda1380.c | 9 +++++++++
>  1 file changed, 9 insertions(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




