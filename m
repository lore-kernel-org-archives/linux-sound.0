Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=MvFa8GG3nnyaSxiTnxrLv7zPJswAW44R7gJOignK8ia9XqUPvH+ljxyUUrf+i9BDmwXB
	 WRqwsT1voC8gb1+RpMxELQnguji/iL3YSIYIonNhnkIuCw46BfnV9Bh8OvdTOshFy+k0T
	 GXz04tvdrP0IXDMhfdFilu2ycf4vOZNPAGoBEXt7KtzPMshCuW+3bGU455OeuV4csgCBJ
	 2JaxfaaNk0JwoYZbAEpgXP/6L5HoSM9riCI+VTjwCRQpU2/Q8OC17iVM/89LJpCoT2N3f
	 cIa0wepkly8rOtsw2nNusYCtDd0EuG4KfOxGhvGGic2cE6Q80be4fgV8Adki2D+Oj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VMbOh73jXReYhoGTeLK9oJnjzAtCx6LNJ57lAJRkwHM=;
	b=tR8f3EgFeg3ADW3kfC6axCKvLd/Uc5on0SmRubhFef3376FaehiAfb4yogCkVFrCyJzN
	 2SMJmaOxlZ7f73zl+ZTXC1d8x8Ls3wsrbMDMw+HrB4t1JOIjFgfvHGoYO6F02XR/72JIR
	 SWUxdh9x1cr/rUILpswCNGBq8XgNY5JMk71mtVtwbaJZmc8gw2UDtE/hxZtbdOMjokg3o
	 OCgk9JCgvo59e8WtJg+1VuPr6ttySMaJnL7bLS39FvSHhVqB4x9jKCJIiXmzrcDA/URP0
	 qduETUgLxEJ7TGHy35Olw+/0ZRevlE2Isr/FO7KZPvUDA4x+k28ROyvcMsJCPZKPORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+t12le2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB8B60A6F59;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+t12le2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807191F0157E;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=VMbOh73jXReYhoGTeLK9oJnjzAtCx6LNJ57lAJRkwHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+t12le2Gv4d0+ZPmBuKdPIrojr70Y5XkicFhu5OiCmtjq2A9yID/hIbO4DTkSHp1
	 MvLBZ9VkFXdyjABcsxq2DdBmuTOT1VR/CcIvdvJmgDR1jnb/d4Du7v1IQGhYVvB2pi
	 6HlRQoDcCGNhxkxK8hSPov0O23wJEhMXFt+rCZPRWCELpR2Cz+A92mTqUAzk5QRHkg
	 vxaOfiZ7JrE8nEekzu2k/4mnZT2HYWZRi0eveluM7HUJSLzFysCE9SCTqM1S5NYsVl
	 1DloxIF+FfZJn0OyNHeszKpfp8C29AhIGuJt64azQxjRuGGqfnpsw7hddLsU35VQ0h
	 O/ueHR77t9wKg==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-kernel@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	Kiseok Jo <kiseok.jo@irondevice.com>, Takashi Iwai <tiwai@suse.com>
Subject: Re: [PATCH v2] ASoC: sma1307: unregister component in i2c remove
Message-ID: <20261214-loose-celadon-yak-fccc55@quoll>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
 <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261213141618.3543611-1-haojiang@stu.pku.edu.cn>


On Sun, 13 Dec 2026 22:16:18 +0800, Hao Jiang wrote:
> sma1307_i2c_remove() only cancels the fault work and never unregisters the
> ASoC component.  The i2c core releases every devres entry attached to the
> client device right after ->remove() returns (devres_release_group() in
> i2c_device_remove()), before the component devres action runs.
> sma1307_setting_loaded() allocates sma1307->set.header and sma1307->set.def
> with devm_kzalloc() on that same device whenever sma1307_reset() reloads the
> firmware setting, so a userspace write to the "Reset Switch" ALSA control
> that is still in sma1307_set_binary() keeps reading sma1307->set.def after
> the devres group has freed it.
> 
> The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) and on
> current mainline (07aa4b02beee) with the unmodified sma1307 module.  The
> freed object is the devm_kzalloc'ed sma1307->set.def and the freeing task is
> the sysfs unbind, while the read is in the ioctl task.
> 
> Unregister the component from sma1307_i2c_remove() before
> devres_release_group() runs.  snd_soc_unregister_component() drives card
> teardown synchronously, including snd_card_disconnect_sync() which waits for
> open control files, so an in-flight control callback finishes before the
> devres group releases sma1307->set.  Register the component with
> snd_soc_register_component() rather than with the devm helper so that
> ->remove() is the only owner of the unregistration: once ->remove() has
> taken the component off the ASoC lists, the helper's devres action must not
> unregister it again when the device's devres group is released.  The
> delayed fault work is cancelled first, as tas5805m does.
> 
> Fixes: 576c57e6b4c1 ("ASoC: sma1307: Add driver for Iron Device SMA1307")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the component with snd_soc_register_component() instead of
>   devm_snd_soc_register_component(), so that ->remove() is the only owner
>   of the unregistration.  The devm helper stores the component and adds a
>   devres action that calls snd_soc_component_unregister() when the device's
>   devres group is released, i.e. after sma1307_i2c_remove() has already
>   taken the component off the ASoC lists.  Reproduced with CONFIG_DEBUG_LIST
>   on linux-next 20261211 (b9e6e5246): unbinding the i2c device aborts in
>   devm_component_release(), see the trace in the test section.
> - Correct the v1 description of that devres action: it is not a no-op.
>   That only holds for the lookup-based unregister helper in mainline
>   7.4-rc6, not for the component lifetime code this patch is applied on.
> 
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa; CONFIG_KASAN=y,
> CONFIG_DEBUG_LIST=y, CONFIG_BUG_ON_DATA_CORRUPTION=y) and on linux-next
> 20261211 (b9e6e5246, same debug options) with a fake i2c adapter and the
> unmodified sma1307 driver:
> 
> - v1 (only the snd_soc_unregister_component() call in ->remove()) on
>   linux-next: unbinding the i2c client hits the double unregistration and
>   aborts.  On 7.4-rc6 the same test is clean because
>   snd_soc_unregister_component_by_driver() looks the component up again and
>   the missing entry ends the loop, so the second unregistration is a no-op
>   there.
> - v2 on linux-next and on 7.4-rc6: the same bind/unbind sequence is clean,
>   no list corruption and no KASAN report.
> - The "Reset Switch" use-after-free below reproduces with the unmodified
>   module on 7.4-rc6 (1/1) and does not reproduce with v2 on the same kernel
>   (1/1).
> 
> A reproducer is available privately on request.
> 
> The helper module that models the fake i2c device and triggers the unbind
> adds the kbv_nocard_init frame marked [test_env]; it is not part of the
> driver under test.
> 
> [    8.618059] list_del corruption, ffff88800c44bc60->next is LIST_POISON1 (dead000000000100)
> [    8.618456] kernel BUG at lib/list_debug.c:56!
> [    8.618668] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> [    8.637764] RIP: 0010:__list_del_entry_valid_or_report+0xc3/0x140
> [    8.650642] Call Trace:
> [    8.651293]  snd_soc_component_unregister_unlocked+0x42/0xb0
> [    8.652065]  devm_component_release+0x2a/0x40
> [    8.652467]  release_nodes+0x55/0x90
> [    8.652809]  devres_release_group+0x144/0x1d0
> [    8.654056]  i2c_device_remove+0x67/0xd0
> [    8.654422]  device_release_driver_internal+0x21b/0x2e0
> [    8.654899]  kbv_nocard_init+0x25e/0xff0 [kbv_nocard_stub]   [test_env]
> 
> [    8.809808] BUG: KASAN: slab-use-after-free in sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
> [    8.809844] Read of size 4 at addr ffff88800c70b0d8 by task l353_ctlwrite/94
> [    8.810102]  sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
> [    8.810133]  sma1307_reset+0x3ae/0x860 [snd_soc_sma1307]
> [    8.810230]  sma1307_reset_put+0x70/0xb0 [snd_soc_sma1307]
> [    8.810258]  snd_ctl_elem_write+0x16c/0x200
> [    8.810519] Allocated by task 94:
> [    8.810576]  devm_kmalloc+0x57/0x140
> [    8.810590]  sma1307_reset+0x5c7/0x860 [snd_soc_sma1307]
> [    8.810703] Freed by task 73:
> [    8.810745]  __kasan_slab_free+0x57/0x80
> [    8.810756]  kfree+0x31f/0x500
> [    8.810768]  release_nodes+0x6d/0x90
> [    8.810780]  devres_release_group+0x144/0x1d0
> [    8.810794]  i2c_device_remove+0x67/0xd0
> [    8.810823]  unbind_store+0xac/0xb0
> 
>  sound/soc/codecs/sma1307.c |    7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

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




