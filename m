Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501130;
	b=pal4dKaAqARdA7xCNs0I2nrbDCQWWTIUNGUAkcg0jjTnKK2F3X4b+dRsng5sAqh+kbkc
	 NTx5Rtr4c6bdXgr6/JVGHCxnvtW7fyigN9JR4FX1fQwVTL7lHYe0cC0e3SpNYVVVoRLAS
	 lSsZniWuX/NVNv7P8AHz4wwPxwO7VZ/eNYjX/v/k8Un4CDjQTUspWyYLsxjSFQNr3/cJm
	 nYkIDj4hBTKCg9qlNBXw/tc+6CYXOAnibLxHDJQO2/wnXo431PpRMymvq6RQ2HzsvfaNd
	 1as0XHQfRJDUP86HExqcB48Wf2iJINtKB9JuBqef0SqPojw3mpYWe9rVjJdtF2Qa/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x6E+yKs222Vl3+Oaye4aOz2IN+LEkKQwOhhv3/al048=;
	b=EisIylzdtogJoYzhaEQYh7pBQsWmke4rqwVfaE7ulkEcwzC+JHU9O2auo8gNas/Nir+R
	 9lDvxKNWIlx7Urow5bDboyHSp12xYXgPM28jfES85iWy6JX1mbTRX/XBUjtDWQHIi7YkS
	 7IX9bhMr/OQDdmZcELWPc51cFQlhGvZ/Nzcb/G9f1gPSdinlqrkADOZrdxl9O3tiE+R6v
	 MP7aclWn/M1/Jgy9KDssHWM/qWo0bh8RHFMgiuJ+chkphtc/bzkqZtiCoyq1jjkunFhV4
	 Nv25YtehsBJNiV06/ZD0yYV2LUbEv2MSJcDwfJzPzzBuYRl4wOPZaAcWmxGGx+/q9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGiuO2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C869E606A681
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGGiuO2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB441F01568;
	Thu, 17 Dec 2026 09:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501130;
	bh=x6E+yKs222Vl3+Oaye4aOz2IN+LEkKQwOhhv3/al048=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aGGiuO2ABtBUhFA3zm5sGCLJLEjGipOQIfOaQshVOCEUNfEQxKEohWLt1MxIvko6d
	 BdvcZDRrY/VyMNVOMJw8y5yyBmN99OQlx4NF83d0MZm+g7k5vBkqXgG17jzVpNt3Y1
	 1s/4ceLZyCrAeAziNihBc1KOKWk1kuPYvw1t5LbQBvm4rqa2eDPI4vVF7l4WsFIJcB
	 3FFuM+V5/GZlv1suNjr7w6MdU2FLaVGEy6D8a9C4XYEedvvvKvL9ku9Zf8onQqEsta
	 OrTAWg74H6bejkmeinGenUn6vlk3wzFQzIHxSfcTHxefDdUzg5Cgdx86A5EpcjBvBc
	 Zxl6YodyHEgoQ==
Message-ID: <sashiko-outbox-274932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: Wait for DMA to stop
Reply-To: sashiko-reviews@lists.linux.dev
To: Sheetal <sheetal@nvidia.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217093246.3984200-1-sheetal@nvidia.com>
References: <20261217093246.3984200-1-sheetal@nvidia.com>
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
Date: Thu, 17 Dec 2026 09:52:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ALSA: hda: 10 ms atomic poll in snd_hdac_stream_clear() under
  reg_lock
- [Medium] ALSA: hda: snd_hdac_stream_clear() re-asserts DMA_START on
  poll timeout
- [Medium] ALSA: hda: snd_hdac_stream_clear() polls 10 ms on all-ones
  MMIO readback
--

commit c00124b2b516a4c2637c43b3c24e8b96499fc7b3
Author: Sheetal <sheetal@nvidia.com>

ALSA: hda: Wait for DMA to stop

This commit polls SD_CTL_DMA_START for up to 10 ms in snd_hdac_stream_clear=
()
before updating SD_STS and SD_CTL_3B, in both the dword and byte access
branches.

> diff --git a/sound/hda/core/stream.c b/sound/hda/core/stream.c
> index 0091c4ef64868..10f4ef0c0a0a9 100644
> --- a/sound/hda/core/stream.c
> +++ b/sound/hda/core/stream.c
> @@ -171,16 +171,29 @@ EXPORT_SYMBOL_GPL(snd_hdac_stream_start);
>  static void snd_hdac_stream_clear(struct hdac_stream *azx_dev)
>  {
>  	struct hdac_bus *bus =3D azx_dev->bus;
> +	unsigned int val;
> =20
>  	if (bus->access_sdnctl_in_dword) {
>  		snd_hdac_stream_updatel(azx_dev, SD_CTL,
>  					SD_CTL_DMA_START | SD_INT_MASK, 0);
> +		/* Wait for DMA_START to clear before updating status/stripe. */
> +		if (snd_hdac_stream_readl_poll(azx_dev, SD_CTL, val,
> +					       !(val & SD_CTL_DMA_START), 10, 10000))
> +			dev_warn_ratelimited(bus->dev,
> +					     "stream %d: DMA_START did not clear within 10 ms\n",
> +					     azx_dev->index);

[Severity: High]
Can this unconditional up-to-10 ms atomic poll in snd_hdac_stream_clear()
stall interrupts and serialize linked stream stops under bus->reg_lock?

Both snd_hdac_stream_readl_poll() and snd_hdac_stream_readb_poll() busy-wait
with udelay(10) via read_poll_timeout_atomic().  azx_pcm_trigger() calls
snd_hdac_stream_clear() for each linked substream under bus->reg_lock with
IRQs disabled, before dropping the lock for snd_hdac_stream_sync().

Because azx_interrupt() takes bus->reg_lock in hardirq context, polling here
stalls HDA interrupts on other CPUs and serializes linked stops across all
HDA and Intel AVS controllers.  On timeout, snd_hdac_stream_sync() calls
snd_hdac_stream_reset(), doubling the IRQ-disabled wait to 20 ms per stream.

Since the 32-bit read-modify-write hazard only applies when bus->aligned_mm=
io
is set, could this be restricted to aligned_mmio or deferred until after
snd_hdac_stream_sync() outside bus->reg_lock?

>  		snd_hdac_stream_writeb(azx_dev, SD_STS, SD_INT_MASK); /* to be sure */
>  		if (azx_dev->stripe)
>  			snd_hdac_stream_updatel(azx_dev, SD_CTL_3B, SD_CTL_STRIPE_MASK, 0);
>  	} else {
>  		snd_hdac_stream_updateb(azx_dev, SD_CTL,
>  					SD_CTL_DMA_START | SD_INT_MASK, 0);
> +		/* Wait for DMA_START to clear before updating status/stripe. */
> +		if (snd_hdac_stream_readb_poll(azx_dev, SD_CTL, val,
> +					       !(val & SD_CTL_DMA_START), 10, 10000))
> +			dev_warn_ratelimited(bus->dev,
> +					     "stream %d: DMA_START did not clear within 10 ms\n",
> +					     azx_dev->index);

[Severity: Medium]
Will both poll loops spin for the full 10 ms when a disconnected controller
returns all-ones (0xff or 0xffffffff)?

On PCIe surprise removal or a device stuck in D3cold, MMIO reads return
all-ones, keeping (val & SD_CTL_DMA_START) non-zero until timeout.  During
azx_remove() -> azx_free(), snd_hdac_stop_streams() loops over every stream
in bus->stream_list, multiplying the 10 ms atomic delay across idle streams.

Other HDA paths such as azx_interrupt() and snd_hdac_bus_send_cmd_corb()
bail out on all-ones readback.  Checking for val =3D=3D 0xffffffff in the d=
word
poll and val =3D=3D 0xff in the byte poll would exit immediately on dead MM=
IO.

>  		snd_hdac_stream_writeb(azx_dev, SD_STS, SD_INT_MASK); /* to be sure */
>  		if (azx_dev->stripe)
>  			snd_hdac_stream_updateb(azx_dev, SD_CTL_3B, SD_CTL_STRIPE_MASK, 0);

[Severity: Medium]
On poll timeout, do these SD_STS and SD_CTL_3B writes re-assert
SD_CTL_DMA_START on aligned_mmio controllers?

When the poll times out, SD_CTL_DMA_START is still 1 in hardware.  Falling
through to snd_hdac_stream_writeb() and snd_hdac_stream_updateb() invokes
snd_hdac_aligned_write(), which does a 32-bit read-modify-write on sd_addr
that writes SD_CTL_DMA_START back as 1 and modifies STRIPE while RUN is set.

The dword branch falls through the same way, and snd_hdac_stream_setup() has
no subsequent snd_hdac_stream_sync(), leaving DMA active while stream
registers are reprogrammed.  Skipping SD_STS and SD_CTL_3B on timeout while
still clearing azx_dev->running avoids this without breaking sync recovery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217093246.3984=
200-1-sheetal@nvidia.com?part=3D1
