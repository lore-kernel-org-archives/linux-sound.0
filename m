Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=DCv1gL8r3PQDGxww9y1FOgpq/hnuFr14hhGqXw2F1aJGiOeb83lnjfME6t43C5fqxd1O
	 cU0ZYMLHcoKISBG2LIjtwgdfEs01BnZu/yAMFI43cpytempyZs61Fyp2yG4l/nEIUJkcE
	 4jymZRaaxLyLa8c+TMpXW7E1j2lqd5pq7Cdg5FlNtWTc8OqzdWoR1hCA52qWmjw3QnvnG
	 MP5BNnloJGedkl2eM8oX3zTVMNouN+R6Bfg/kcwaZbQ7Wcr9JJv7wzrU6M8crdOcZzzp7
	 HoojzbN2HwlS06xrwsFg1a/Am/vmZc1+kOT2VVOZbTr9/msxrJzVlM5GbLFcLyJBswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IzBlErIKrAXGSOJtlb0Ukr9ZUkCWFH2BOzxeBMyTMVI=;
	b=RmNW3dXLuGe2w4cC2cpepqlCbLTDGy+5rzxLKOMh8FYp1oPrRgFZNivD+exW1a0gFeYN
	 dxDFm5kZJb8kFpsTRv25C+2URHngfTXv25qvWfKnfdFUnb280+GlLdIGqKnX17E2wNYg8
	 1x/uTPhXP5Rs61p61VvWShlBury8WqUfyKbExLhaGfeCNk/ubHqv+dvgELuYs+HwF1Xmb
	 tnLV9dSeH5+eJOfYdQPNljpuq3T8GfUDBCX32Q3iyrSyz5ES/tShDDFvWnWV4+7iVsyhS
	 hWvpMs8zNS+RJCn6sxEfIwht1pkf0qlvtcqbc9PBLnt+aCX1ES42l4td8v3UWDWK0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLlojuyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877A8606FA24;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLlojuyt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6DA1F02812;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=IzBlErIKrAXGSOJtlb0Ukr9ZUkCWFH2BOzxeBMyTMVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLlojuytcMrk6bpS4rPasROQOTX7aO7YCyd/eVSR5ZijKWnjzOCwSLhTHoTew8/Fd
	 HeBuQH8WGpJYgG37Cm5QhxaVgsscTaihJVyhvBYtAAIG/JicJ8krY0lcAcniphZqqq
	 VsKxY4FP2oD0xYOZ1r1+7rfvCG76cfcz8OQbQNBHsmO1ihNkY4rONRgcawCDkwdrZj
	 94Ctn+WTQzHWUL8Id4HGKV1vlx5K16nlYwMB4fTIKwVkm+BoSgmsmGZxV6ReTdzswT
	 KxPoNljSFgujEPO4lxIZcKrXuZzKjxxf4t9VKOV1MgAXhU0k5ahPsPLftfJqj4HmnX
	 wzRXZFEf283zg==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>, 
	Oder Chiou <oder_chiou@realtek.com>, Mark Brown <broonie@kernel.org>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
	Takashi Iwai <tiwai@suse.com>
Subject: Re: [PATCH] ASoC: rt5663: cancel the jack detect work on remove
Message-ID: <20261214-heavy-solid-stallion-9ef34f@quoll>
References: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092902.2753302-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:29:02 +0800, Hao Jiang wrote:
> rt5663_i2c_remove() frees the IRQ and disables the regulators but does not
> cancel rt5663->jack_detect_work.  rt5663_irq() queues that delayed work with
> a 250 ms delay, and rt5663_set_jack_detect() queues the same work through
> rt5663_irq(0, rt5663).  If the work is queued before the driver is removed,
> its timer expires after the i2c core has released the device resources:
> i2c_device_remove() calls driver->remove() and then devres_release_group(),
> which frees the rt5663 data allocated in rt5663_i2c_probe().  The work then
> runs rt5663_jack_detect_work() on the freed object, first reading
> rt5663->component, and the timer and workqueue code also touch the freed
> memory while running the work.  rt5663_suspend() already cancels both
> delayed works; remove() does not.
> 
> A KASAN report in rt5663_jack_detect_work() is included below.
> 
> Cancel the work after free_irq() and before regulator_bulk_disable().
> free_irq() first makes sure no new interrupt can queue the work, and
> cancel_delayed_work_sync() then removes a pending timer and waits for a
> running instance to finish, so nothing can touch the object after
> regulator_bulk_disable() and devres_release_group().  remove() runs in
> sleepable context, the work is initialized unconditionally before the IRQ is
> requested, and the cancel is unconditional as well, which also covers the
> rt5663_set_jack_detect() queueing path.
> 
> Fixes: df7c52168ee1 ("ASoC: add rt5663 codec driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_OBJECTS_TIMERS=y; booted with no_debug_objects because
> debugobjects would otherwise cancel the pending timer and hide the
> use-after-free, while KASAN, lockdep and the other checks stay enabled).
> Without the patch the signature appears in the timer expiry path and in
> rt5663_jack_detect_work() (3/3 runs); with the patch the same sequence
> produces no KASAN report (2/2 runs).
> A reproducer is available privately on request.
> 
>  [    8.808311] BUG: KASAN: slab-use-after-free in rt5663_jack_detect_work+0x77/0x1330 [snd_soc_rt5663]
>  [    8.808319] Read of size 8 at addr ffff88800c0ff038 by task kworker/u8:3/50
>  [    8.808332] Workqueue: events_unbound rt5663_jack_detect_work [snd_soc_rt5663]
>  [    8.808339] Call Trace:
>  [    8.808369]  kasan_report+0xca/0x100
>  [    8.808385]  rt5663_jack_detect_work+0x77/0x1330 [snd_soc_rt5663]
>  [    8.808417]  process_one_work+0x5a2/0xcf0
>  [    8.808480] Allocated by task 78:
>  [    8.808495]  devm_kmalloc+0x57/0x140
>  [    8.808498]  rt5663_i2c_probe+0x9f/0x14e0 [snd_soc_rt5663]
>  [    8.808567] Freed by task 32:
>  [    8.808581]  kfree+0x31f/0x500
>  [    8.808588]  devres_release_group+0x144/0x1d0
>  [    8.808592]  i2c_device_remove+0x67/0xd0
> 
>  sound/soc/codecs/rt5663.c | 1 +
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




