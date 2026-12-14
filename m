Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=xilrBF+waKLoqjX0+QA4Rok0RDq0rvXiJjGeTweIC/R3SL9i6sQ8LuEI+aeIF45r1y5v
	 XqqdY8N97CuUHXTNy6Cxj7eZn0NR1keMD2aLnzYy/x+sI34G3kcJPOkGODx91psh4+tG1
	 0XK6VMamGGgWLv39SpSA9zeu6m4L9s42aqrgMgnP7/MdAef+p0ZSVq/s3fLUlerJ402C5
	 YAgN/zOg3Py0Fvzq1G9ozfVHonsw11ZCr3vwPN+eaCXHhi17MHUyMz7aexqaMVZsauCab
	 ZQen2f9Ki34kYkAAWeiJH1bhCooDPcMPTB0LQdpubtadd3DfV/3J9oSB0aBCStP7p8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kB3N5CLaKkIOaVEsVdoq7ELfH2IKzvuyft8p8AvPFBc=;
	b=r/9oGyLFjJbfhBK9VzioRHNjp8aZdSASEEjwhTdEjlXNVQQsZKjv9Xpy8rfEQfrUzfiH
	 VcXqXy3lTzvqqYupe4iMdNrJfogy+k9nWyoTRt8WZ82OYMxUM826NTlBcCOabpE0lV9CH
	 DQkuKzZIasxqaN5bKzVRxHLKxv7m012fXiDUapC1Xf6pc2KqRwXSBiNgaeuK6WJwp4x0o
	 ZOM6cx4OIby8nTceWpkgNDyPpRQEMmD6qiUueh89eaULeEj50FHbqsEBKTO+he294ZLu8
	 qnKsNEqI+kvr5vVoTNfdTdPf6pAAvteuJKapSAD8o6DnCA0WvEp3bQIs34/iy5wFomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbt9c2o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696D8606AF12;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbt9c2o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C8D1F0180C;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=kB3N5CLaKkIOaVEsVdoq7ELfH2IKzvuyft8p8AvPFBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RXbt9c2oAQCxDROKnd4Wip2ro5uAk9LKtEyRVpJ8VByQRVuWcyYN6oHyNxMl/Nv9L
	 lJslDrjWRjJNBAUfLTzWKmCfWhhPsTwijnfsnrBQYQrxZ858VL+Ux1M87p3ENu85Sb
	 nKyTF773IRCF8hHSAKD6gMHPaQqWi7i1DJHo47ZRQmfFC4UFva9s2bvLCQfD5uMX2o
	 E4z5gwi7zEhIvIUg21gkcKC/uxP++i9gfjPhmO1QUr/1D/n5Ks3g5XVGN/f76bSP4L
	 B4lOtp+f4UjZNwkcOPWasNCi47O8NrVVv6vuNGzsfMTELhm2GMslvtoKHhzbTOW9VD
	 mWkNW/MauwUGw==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Takashi Iwai <tiwai@suse.com>, 
	linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [PATCH v2] ASoC: uda1380: cancel the flush work on remove
Message-ID: <20261214-piquant-generous-dingo-c52dfd@quoll>
References: <20261212092918.2753391-1-haojiang@stu.pku.edu.cn>
 <20261213141624.3543623-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261213141624.3543623-1-haojiang@stu.pku.edu.cn>


On Sun, 13 Dec 2026 22:16:24 +0800, Hao Jiang wrote:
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
> Register the component with snd_soc_register_component() rather than
> with the devm helper so that ->remove() is the only owner of the
> unregistration: once ->remove() has unregistered the component, the
> helper's devres action must not unregister it again when the device's
> devres group is released.
> 
> Move INIT_WORK() from the component probe callback to the i2c probe
> callback.  The i2c device can be removed before any card is bound, in
> which case the component probe never ran and cancel_work_sync() would
> operate on a work_struct that was never initialized, triggering the
> WARN_ON(!work->func) check in __flush_work().  Initializing the work in
> the i2c probe makes it valid for the whole time ->remove() can run.
> 
> Fixes: ef9e5e5c31cb ("ASoC: UDA1380: change decimator/interpolator register handling")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the component with snd_soc_register_component() instead of
>   devm_snd_soc_register_component(), so that ->remove() is the only owner
>   of the unregistration.  The devm helper stores the component and adds a
>   devres action that calls snd_soc_component_unregister() when the device's
>   devres group is released, i.e. after uda1380_i2c_remove() has already
>   taken the component off the ASoC lists.  Reproduced with CONFIG_DEBUG_LIST
>   on linux-next 20261211 (b9e6e5246), see the list_del trace below.
> - Move INIT_WORK() to uda1380_i2c_probe() so that cancel_work_sync() in
>   ->remove() never runs on an uninitialized work_struct when the i2c
>   device is removed before any card is bound.  The v1 code triggers
>   WARN_ON(!work->func) in __flush_work() in that case; reproduced on
>   7.4-rc6 with CONFIG_DEBUG_LIST=y (kernel/workqueue.c:4609).
> 
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa; CONFIG_KASAN=y,
> CONFIG_DEBUG_LIST=y, CONFIG_BUG_ON_DATA_CORRUPTION=y) and on linux-next
> 20261211 (b9e6e5246, same debug options) with a fake i2c adapter and the
> unmodified uda1380 driver:
> 
> - v1 with the i2c device removed before any card is bound: WARN_ON in
>   __flush_work() on 7.4-rc6 and on linux-next, followed on linux-next by
>   the double unregistration BUG below.
> - v2 on both kernels: the same sequence is clean.
> - With a card bound and the flush work parked in an i2c transfer while the
>   i2c device is removed, the unmodified module reports the KASAN
>   use-after-free below (1/1) and v2 is clean (1/1).  With v2 the remove
>   waits for the parked work in cancel_work_sync() before the devres group
>   is released.
> 
> A reproducer is available privately on request.
> 
> The helper module that models the fake i2c device and drives the
> component/work lifetime adds the frames marked [test_env]; they are not
> part of the driver under test.
> 
> [    8.165920] WARNING: kernel/workqueue.c:4609 at __flush_work+0x6dc/0x700, CPU#0: insmod/77
> [    8.180260] RIP: 0010:__flush_work+0x6dc/0x700
> [    8.194913] Call Trace:
> [    8.199289]  cancel_work_sync+0x77/0x90
> [    8.199699]  i2c_device_remove+0x34/0xd0
> [    8.200103]  device_release_driver_internal+0x21b/0x2e0
> [    8.200660]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]
> 
> [    8.285056] list_del corruption, ffff88800c6c4c60->next is LIST_POISON1 (dead000000000100)
> [    8.285095] kernel BUG at lib/list_debug.c:56!
> [    8.285109] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> [    8.296888] Call Trace:
> [    8.297305]  snd_soc_component_unregister_unlocked+0x42/0xb0
> [    8.297796]  devm_component_release+0x2a/0x40
> [    8.298175]  release_nodes+0x55/0x90
> [    8.298491]  devres_release_group+0x144/0x1d0
> [    8.298877]  i2c_device_remove+0x67/0xd0
> [    8.299664]  device_release_driver_internal+0x21b/0x2e0
> [    8.300460]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]
> 
> [    7.825670] BUG: KASAN: slab-use-after-free in uda1380_write+0x1de/0x310 [snd_soc_uda1380]
> [    7.825677] Read of size 8 at addr ffff8880094bfe90 by task kworker/0:1/12
> [    7.825695] Workqueue: events uda1380_flush_work [snd_soc_uda1380]
> [    7.825703] Call Trace:
> [    7.825771]  uda1380_write+0x1de/0x310 [snd_soc_uda1380]
> [    7.825794]  uda1380_flush_work+0x91/0x110 [snd_soc_uda1380]
> [    7.825882] Allocated by task 76:
> [    7.825898]  devm_kmalloc+0x57/0x140
> [    7.825903]  uda1380_i2c_probe+0x23/0x170 [snd_soc_uda1380]
> [    7.825986] Freed by task 76:
> [    7.825998]  __kasan_slab_free+0x57/0x80
> [    7.826001]  kfree+0x31f/0x500
> [    7.826004]  release_nodes+0x6d/0x90
> [    7.826008]  devres_release_group+0x144/0x1d0
> [    7.826011]  i2c_device_remove+0x67/0xd0
> 
>  sound/soc/codecs/uda1380.c |   17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)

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




