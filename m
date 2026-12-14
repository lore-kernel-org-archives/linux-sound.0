Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=p+BYSFoTzNubrtLRDhMfNIMFi2g/vt803rn3DtFK5gGbMfBiJUAgV9nA+78HlGkcVO7F
	 hXoqunE9hQzfY00eJ4Vm4UF98RPg/PGEuHExyeJLySizezPZcvAPj6J4/Cd+SkxPkg9oA
	 Ac4PTD1l4nzjwxGEsyplk+P4aqM+AO7Mg5wSg7lc9TIIjkd6ahFS+czlvfUWvmDg9nHxU
	 1t90upNuC0Ii0dHG/5BLvbfwsZeb3onvZsou9I2izgKquGgAPvBkO+drD+CwhKwam6aJm
	 bMi0koO1NaI2WnY4vWANsY1DX0irqe4OsXQp000eEfkum6iE/GTiEsJEtWMlkTZ3Azw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VlO4VG+9WtSi9eDubrPWkogvEeK/kMQ7Eni2CM4a1Lk=;
	b=w8EelXvSeC940KlI0o3AJK0i2X1IH0y2PNFTvZqIanfHRto+1Hg5ZXx0UWz7faJdboIV
	 moDRz6ydae0O/VIKcgl5+XkQOnHIrL43RJEc3j4p2nqfn07Y7x9/huQgb2L3hJogImJjz
	 4pnLAToieNRGBC1hlmjqMVOCbfiUAa5XjUJ1LknWFFAvwTEzc1ubQ32NCJkawHfVWIKwO
	 jVjy0RBUzc7V8KHkWEBqi/65P5QPIag3Rp2JNga3+J9mjU1H8vNV5awNcZfjm1T6wcNBm
	 F310KXtXUHVvVc5IT1kMxfuisNsRQuOm5psAfXt7jWC36MBz8WqBc5hFl8RtwfwKIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPAfYovd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEB860A3835;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPAfYovd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B801F01823;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=VlO4VG+9WtSi9eDubrPWkogvEeK/kMQ7Eni2CM4a1Lk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZPAfYovdRogN0UFL5rv5tuRJaGd5rKnWD4YymqPHYHN31DltGYuWrpfvVwLvJDO4S
	 9bqjpFPouIi9lYWTzSDSFfp9pFiHppOLEKr00vcTkOchw7HHXf+5xUIS7SrKDbnvSo
	 5FJisqtCW81cIfTHBfMQn4n8ouykwX8vP9Qqkg7ga3NLdmqa5X0SewE0/YiZzsrcqW
	 +MjxfBqzW++SpvL+M8+CBzgQ0gONvvg5OMtehp4G98kCbfS/L8RFGBe+ZVGuA29IRu
	 kv35UTWLqHxyhteCdxVvliJWvc3mHMIzkHV1vlaEUBe+LGfsgl6BGNpFDBnFaAqqXx
	 prXCsXej8RaLw==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Jaroslav Kysela <perex@perex.cz>, linux-kernel@vger.kernel.org, Takashi Iwai <tiwai@suse.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Kiseok Jo <kiseok.jo@irondevice.com>
Subject: Re: [PATCH] ASoC: sma1307: unregister component in i2c remove
Message-ID: <20261214-aquamarine-junglefowl-of-kindness-b7d6a3@quoll>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:29:10 +0800, Hao Jiang wrote:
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
> devres group releases sma1307->set.  The devm_component_release() action that
> runs later finds no matching component and is a no-op.  The delayed fault
> work is cancelled first, as tas5805m does.
> 
> Fixes: 576c57e6b4c1 ("ASoC: sma1307: Add driver for Iron Device SMA1307")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee) with a fake i2c adapter, a dummy ASoC card and the unmodified
> sma1307 module, CONFIG_KASAN=y.  Without the patch the use-after-free
> reproduces in 3/3 runs on 7.4-rc6 and in 1/1 run on current mainline; with
> the patch applied it does not appear in 1/1 run using the same test loop.
> A reproducer is available privately on request.
> 
> BUG: KASAN: slab-use-after-free in sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
> Read of size 4 at addr ffff88800c71f8d8 by task reproducer/94
> Call Trace:
>  sma1307_set_binary.isra.0+0xbc/0x250 [snd_soc_sma1307]
>  sma1307_reset+0x3ae/0x860 [snd_soc_sma1307]
>  sma1307_reset_put+0x70/0xb0 [snd_soc_sma1307]
>  snd_ctl_elem_write+0x16c/0x200
>  snd_ctl_ioctl+0x1ca/0xa90
> Allocated by task 94:
>  devm_kmalloc+0x57/0x140
>  sma1307_reset+0x5c7/0x860 [snd_soc_sma1307]
> Freed by task 73:
>  devres_release_group+0x144/0x1d0
>  i2c_device_remove+0x67/0xd0
>  unbind_store+0xac/0xb0
> 
>  sound/soc/codecs/sma1307.c | 1 +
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




