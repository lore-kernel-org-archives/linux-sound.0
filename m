Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=ieKzNmCbED2FeCrvWHbGY6OafxVE+3K+E7df7kBpM+ADYaDTah90oxaBk6DoNoscxxBm
	 GkOnaY6/2PSvl8a6vLV6HrOZtSafE7P6Ur+N27wz2Ljz8bKHnzeGfptTUoz4k6nTTNh1k
	 kjMCC7Bm3B7+UieCLrBjclzEp0fZhFlAzrZk5P/cEuDBfTzSHkAQxV80B9whRg4+vm08E
	 2varzxNcs3z3e5vW3mYgvpVDMvTN6kDGMcc+gNCic0VMsom9fZE9YMsjpaneAByY1aCXu
	 +ckOCvSxp786J78OmwBSRUiQwBLzcP1lzxWYvVKb20nOSaofI+lxRfwrBvcxpkGUWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AMaJgtmJFrtXXl1/AusTh8A9xydDLUYs3eNhe9ElKWU=;
	b=g/tkmbhfhE13+uJJg4Q/bYaw6NqckRXkq+S5+v9EXn9+Ub6qVa1FXwHlKPE+NVnDIfux
	 Wt6ayokyAYhd/b5PFMdkS9xqzUwKhQ4674Bvt1xB/CVZjO5GXRQ64WOqJfjTrrLCPI0N5
	 A+QS47Ot8d23DkCmXp5KUy7LDpRdmKR8Vm6fK6cESHIC7WzR/sXOtIarGiv7+qVeJwKla
	 xHtmeHS56Wc58+fipN9j8EZhwtfheRF3jF+pzSX5MKQD4Uyr9tgUp3hG/CUPN7Sw3fz4M
	 3Lw/uDL/CsIF3yvG4GTmZn8reQfRxwTiK3/Hgvdth5Nvlw/Nx7nFWexeGGiBaYVBmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkFP7CHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91815606FA1B;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkFP7CHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD501F02822;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=AMaJgtmJFrtXXl1/AusTh8A9xydDLUYs3eNhe9ElKWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TkFP7CHBxQIMwMEhDdTlU3b5CbWvd8ueQ8z187YPYIJQKTBccgN7Pa/RBsVTF1j0W
	 XlVXXpIxehVQF/oESED/GVGOfHgwEsBVmi3VKCSuLBO+uAofvOhtMY0pFFM04S7G+O
	 VNfZxgqI3dQAUvmQkBYbA9NcGxLTFVcHXCkekH7qkZtxrdWpurLliaHktmiT/+DDTf
	 RXbcCjKxSG0/1UiiIsWgwjsjCtuQEd7yIbWeZTtIXeBLuqJgQnTrHbw1i0aUm3BVW0
	 weoc7veIMQzuiRiNkfD2A9LJ1pKAZ6e0aPRwlW9ovOxFvbyRzzZNr4tlzWtOV03zH9
	 Ok9GgdfSm1iyA==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-arm-msm@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-kernel@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH] ASoC: wcd-mbhc-v2: cancel button work before freeing
 MBHC data
Message-ID: <20261214-hot-influential-bull-35fd1c@quoll>
References: <20261212093157.2754847-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093157.2754847-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:57 +0800, Hao Jiang wrote:
> wcd_mbhc_deinit() frees the MBHC data but does not cancel
> mbhc_btn_dwork.  The delayed work is queued by
> wcd_mbhc_btn_press_handler() with a 400 ms delay when a headset
> button is pressed.  If the codec is removed or its component is
> unbound while the button is still held, wcd_mbhc_deinit() frees the
> struct wcd_mbhc while that work is still pending.  When the timer
> expires, wcd_btn_long_press_fn() runs on the freed object and reads
> mbhc->current_plug, mbhc->buttons_pressed and mbhc->jack.
> 
> The window is deterministic rather than a narrow race: the work is
> armed 400 ms before it runs, and nothing in wcd_mbhc_deinit()
> cancels it.  The accesses are inside the driver, so this is a
> use-after-free of the driver's own object.  A kernel with
> CONFIG_DEBUG_OBJECTS enabled can hide the problem: timer_fixup_free()
> deletes the pending timer while kfree() checks the object, so only
> the "ODEBUG: free active" hint is printed.  The KASAN report below
> was obtained with debugobjects disabled, as on production kernels.
> 
> Cancel the delayed work before freeing the MBHC data.  free_irq()
> for mbhc_btn_press_intr already runs earlier in wcd_mbhc_deinit(),
> so the threaded handler cannot queue the work again after that
> point, and cancel_delayed_work_sync() then removes a pending timer
> and waits for a running instance to finish.  The cancel is
> unconditional, so it covers every codec that tears down through
> this helper, and it does not change any lock ordering.
> 
> Fixes: a5475829adcc ("ASoC: codecs: wcd-mbhc-v2: fix resource leaks on component remove")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_OBJECTS=y; booted with no_debug_objects because
> debugobjects would otherwise cancel the pending timer and hide the
> use-after-free, while KASAN, lockdep and the other checks stay
> enabled).  The window was opened by unbinding the codec through the
> driver core; a fake codec provider calls wcd_mbhc_init() and
> wcd_mbhc_start() from probe and wcd_mbhc_deinit() from remove, the
> same calls wcd938x makes, so the freed object is the driver's own
> struct wcd_mbhc.  Without the patch the signature appears in
> wcd_btn_long_press_fn() (4/4 runs, including an unbind issued
> immediately after the button interrupt); with the patch the same
> sequence produces no KASAN report and no ODEBUG hint (2/2 runs).
> A reproducer is available privately on request.
> 
>  [   13.078484] BUG: KASAN: slab-use-after-free in wcd_btn_long_press_fn+0x15/0x50 [snd_soc_wcd_mbhc]
>  [   13.078491] Read of size 1 at addr ffff88800b9e3a00 by task kworker/0:1/12
>  [   13.078504] Workqueue: events wcd_btn_long_press_fn [snd_soc_wcd_mbhc]
>  [   13.078550]  wcd_btn_long_press_fn+0x15/0x50 [snd_soc_wcd_mbhc]
>  [   13.078557]  process_one_work+0x5a2/0xcf0
>  [   13.078625] Allocated by task 77:
>  [   13.078639]  wcd_mbhc_init+0x97/0x630 [snd_soc_wcd_mbhc]
>  [   13.078704] Freed by task 72:
>  [   13.078718]  kfree+0x31f/0x500
>  [   13.078749] Last potentially related work creation:
>  [   13.078760]  __queue_work+0x743/0xaa0
>  [   13.078764]  call_timer_fn+0x120/0x3a0
>  [   13.078767]  __run_timers+0x30f/0x560
>  [   13.078830] The buggy address belongs to the object at ffff88800b9e3800
>  [   13.078830]  which belongs to the cache kmalloc-1k of size 1024
> 
>  sound/soc/codecs/wcd-mbhc-v2.c |    1 +
>  1 file changed, 1 insertion(+)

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




