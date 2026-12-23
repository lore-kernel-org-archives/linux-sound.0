Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006914;
	b=j6/aiCI4B28GuYaJpE9wqtV4XlqkMFaY7wxnI7ViGsMbmX+AU0PAEPsY9iJeR5AcSfdk
	 rhFh7yrkjkD25+bf1Qwvqt1Pcn4wZ67yV4C4VlQHYMzb0z1x8NVJTyRoQCmjjcxJh03RF
	 /GXhxsx7So98rjp9J0NXLw8yHsw1L1acDoZKHQ9g+OqBtNzn84QXYd2yI1zuri0a9mKvP
	 mIjazOarqhu4ZG9qkuAUTobZdEooBYVukRg2Grbf7rlPBhvCUgi/a4rQtF6/5ZA6yEDbg
	 QZNurJfTWkP2UgWKRF1ecd7tUICRREnWZ9uToFWQWpQmF0BoVOzuDOYU+ou/vrSbYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gGyJlaoUISNmdgr/pYdgZvnvPvf9J75UHFCMbyAhO6w=;
	b=iTXdODDMfePjP3tyqueKOebxzaAOpLtipSBd44bW00eTNQOPgjArO1bwahbGSHfNzWdm
	 n7eO0xoH82gKQdJ7VmFz6E/oEi2WFQs5kM4Rl98fKZwUg7oDjiq5YiXfAYXxU0PHM32nb
	 1QASijv9YtNrD/zaJk3ZyUXJfBTGV6MQ74cTx2sEX7PuFniKCq8YE7eddLOGJhcabCBlQ
	 CoqETjmVEc76VLYnLtEhFoA0/IX4X9uUJSchNjgrDzBfMxnbEFvmXsDqo1XA+bobcBqCZ
	 euAKvLF8PCwFKsJhegiup3bn0sHT9sylYSiisqtmkWg0rjtUmLWFnrJ7LKVdMAvaOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHyWJpzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D2B606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHyWJpzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6C71F000D9;
	Wed, 23 Dec 2026 06:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006914;
	bh=gGyJlaoUISNmdgr/pYdgZvnvPvf9J75UHFCMbyAhO6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHyWJpzwteiXA4HSy5+BOvCzdHXH47prUNpKro1SL5l87ElxJZpvMGlg/iBlssozE
	 9yG2puUPSVuYVpKgCMn2jwpkvl37TiYYcTV++3k3M3owAxRkIFzO3nb+5Zk5pZYy2b
	 JErH/cr6EG0+LiWOSH3QkPeZVpyXiEuqi5bgrfyPnRJzhtzv8uxeNBfBegbc3On/Po
	 5vpwuGhwAytF2cLfTmOzMcsCLVHf09gxzsd5hTJzA0H3fZkItbqnSDZozObfGL8K9u
	 I/lzfUMHSUw8hrj0v/DjYN/3ntMAJ/KXyKmjap4rlDarn/ZcDFQEkpeDcCimdz3yJf
	 c1+NCe7ky8eig==
Message-ID: <sashiko-outbox-285642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ALSA: hda: cix-ipbloq: Balance runtime PM on
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261223060443.2802765-8-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
 <20261223060443.2802765-8-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:21:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda: unclocked MMIO accesses remain on failed resume in
  remove
--

commit 4b2ddf1680884f44e6dbd0ae69655ff8175930b8
Author: Yuho Choi <oss.patchbox@gmail.com>

ALSA: hda: cix-ipbloq: Balance runtime PM on teardown

This commit reworks runtime PM and teardown ordering in the CIX IPBLOQ HDA
controller driver so that a runtime PM reference is held while disabling
callbacks, freeing the card, and releasing the IRQ before tearing down
controller buffers and clocks.

> diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/c=
ix-ipbloq.c
> index a57d80e03b5c4..f9eeb0fa14160 100644
> --- a/sound/hda/controllers/cix-ipbloq.c
> +++ b/sound/hda/controllers/cix-ipbloq.c

[ ... ]

> @@ -308,10 +332,20 @@ static int cix_ipbloq_hda_probe(struct platform_dev=
ice *pdev)
>  static void cix_ipbloq_hda_remove(struct platform_device *pdev)
>  {
>  	struct snd_card *card =3D dev_get_drvdata(&pdev->dev);
> +	struct azx *chip =3D card->private_data;
> +	struct cix_ipbloq_hda *hda;
> =20
> -	snd_card_free(card);
> +	hda =3D container_of(chip, struct cix_ipbloq_hda, chip);
> +	if (pm_runtime_get_sync(hda->dev) < 0) {
> +		struct hdac_bus *bus =3D azx_bus(chip);
> +
> +		/* Leave the registers alone if the controller could not resume. */
> +		guard(mutex)(&bus->cmd_mutex);
> +		guard(spinlock_irq)(&bus->reg_lock);
> +		chip->disabled =3D 1;
> +	}
> =20
> -	pm_runtime_disable(&pdev->dev);
> +	cix_ipbloq_hda_free_card(hda);
>  }

[Severity: Medium]
Does setting chip->disabled actually prevent unclocked MMIO accesses when
pm_runtime_get_sync() fails?

In sound/hda/common/controller.c, chip->disabled only gates azx_send_cmd(),
azx_get_response(), and azx_interrupt(), not the PCM stream callbacks.

If a PCM substream is open and prepared when resume fails, snd_card_free()
disconnects the card and waits for userspace to close it, which runs
snd_pcm_release_substream() -> azx_pcm_hw_free() -> snd_hdac_stream_cleanup=
()
and writes SD_BDLPL, SD_BDLPU, and SD_CTL while the clocks are gated.

Accessing the register block with the ipg and per clocks off can trigger a
synchronous external abort or hang the bus.

Two other paths have the same issue.  Calling pm_runtime_disable() before
snd_card_free() in cix_ipbloq_hda_free_card() lets child codec rpm_resume()
skip the parent RPM_ACTIVE check on the suspended controller, allowing
concurrent PCM opens to reach stream MMIO before disconnect completes.

Also, cix_ipbloq_hda_dev_free() checks bus->chip_init without checking
chip->disabled before calling azx_stop_all_streams() and azx_stop_chip().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223060443.2802=
765-5-oss.patchbox@gmail.com?part=3D3
