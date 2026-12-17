Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520656;
	b=sTFlHcUngO/7jR0+bWEi7GIY8L0FW8yHrgpCZdCOJKa/s6XUPfqYEsNfOqLVu74kPmg2
	 1cm0+87DEDzuqQr8mjb2UsRLD+q6plzsY8D+1a+6ZSXKb1SgFPsR0WD/MehLloBv20uXt
	 LcuwqRC/cpqYi9Jhil8t4rfCdEMFyoqLEbaCmt8GCdSlQJ5fBchCZoE+m4KILXqwxYVky
	 oFXjwSL6Pxka7dzJHLGM6p6fqgMJPOlgF2HtGG4TE5J5P5Ys3nSHUc4a7BeV8RwNF2yVM
	 QF0IncfgMXqSCy/UxBh48OzAzOiMv3PqmoLZE7JIZ+hGu9uNdzC7DPuOl+XIr+u2e6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EP+ox8j/HYXdwdZLy8i8V35gt98mMA2h5RbU5HX8M6M=;
	b=CeOYx8mKFkYDKMAEdUte1yLn7iONihG8k29EvrirWJzA6k4YdaJwSFMn2fsHE9iWOzyd
	 RYLGDHbv9oQiUCiotY7ktjmJcxEakb9Ly1vD5gWJ+68SZOOHH5cccL4mFx/M04EPVT6tR
	 Sr8kkR4CjIaxX5FuL4zEnL+p++04TQ/PTSvAO+O7dtw84sxSvkhzL/5l23KI/QMZEkRyD
	 1FNK0jS4k/hLK+EbYe1cfr7HZoaqiN9xzBQXSB5N14OJRQZVDVGzIiNeH21inoCPQI3r6
	 xUv20t0+UCeM6aHPZ4//IwxXvoWv8iQHVOPbRDtRD0WZiGiSxbIdUpVxQNzVzZ9xs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyOyHCsT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EAA606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyOyHCsT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321D21F000DA;
	Thu, 17 Dec 2026 15:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520656;
	bh=EP+ox8j/HYXdwdZLy8i8V35gt98mMA2h5RbU5HX8M6M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hyOyHCsTWhahAqC/aY1OcPvKzVx3nkowRBXLA4DS3nVld40gItib8nmIgFhRLUqJF
	 KJMXPcCHR07Zdy+W7ZxLRs5GezHtSqEjb4yY3KQyUc1sbM3x9yykwnnq02g+rUFxTs
	 RbzZ19QmWwZtiKZ8mDDCmGRxv4d9ZlUOJAJeG7XwZKfcDaXKxJOUSXdeNMuFqMxU9C
	 6Y9qbeGJJIQ5iZfcafrvOH5/fN8LsADfnfJsf0azPVUmQI3L9L3wHXY1Mz67MPdbYt
	 O2tpfTs5gZNAJOp50H2/TfVB5iXkxwiGqhUAJAXUlH0ME04zCL6vw9HWZoPaRCK5fq
	 83MrP2CIO4ROw==
Message-ID: <sashiko-outbox-275541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ALSA: pcm: Protect sync_ptr ioctls with buffer
 access gate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-sound@vger.kernel.org
In-Reply-To: <20261217145221.2956327-3-lee@kernel.org>
References: <20261217145221.2956327-1-lee@kernel.org>
 <20261217145221.2956327-3-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 15:17:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: pcm: TOCTOU window between snd_pcm_hwsync() and buffer
  gate
- [Low] ALSA: pcm: Fixes trailer cites fe27fb7f1204 instead of
  introducing commit
--

commit 571487cd451969f96320a559aaa8dd98bc95cac5
Author: Lee Jones <lee@kernel.org>

> ALSA: pcm: Protect sync_ptr ioctls with buffer access gate
>
> snd_pcm_sync_ptr() and the compat sync_ptr ioctl handlers
> (snd_pcm_ioctl_sync_ptr_compat(), snd_pcm_ioctl_sync_ptr_x32(), and
> snd_pcm_ioctl_sync_ptr_buggy()) invoke pcm_lib_apply_appl_ptr() (which
> calls the driver's ack callback) and snd_pcm_dma_buffer_sync() without
> acquiring the PCM buffer access gate via SND_PCM_BUFFER_ACQUIRE().
>
> For non-atomic PCM streams, a concurrent SNDRV_PCM_IOCTL_SYNC_PTR
> ioctl can therefore enter the driver's ack callback or sync DMA
> buffers while hw_params, hw_free, or prepare holds the exclusive
> buffer access lock and is freeing or reallocating buffer resources.
>
> Acquire the PCM buffer access gate with SND_PCM_BUFFER_ACQUIRE()
> across the stream lock and DMA sync sections of snd_pcm_sync_ptr() and
> all three compat sync_ptr ioctl handlers, returning -EBUSY if an
> exclusive buffer operation is in progress.
>
> Fixes: fe27fb7f1204 ("ALSA: pcm: Cover buffer access gate in all read/wri=
te ioctls")
> Closes: https://sashiko.dev/#/bug/linux-4d94b7ef-669d-4c8d-b8c0-6906a149d=
5a0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

[Severity: Low]
Is fe27fb7f1204 ("ALSA: pcm: Cover buffer access gate in all read/write
ioctls") the right Fixes: target?  That commit only touched read/write
ioctls, so citing it will omit older vulnerable stable trees.

Commit a25684a95646 ("ALSA: memalloc: Support for non-contiguous page
allocation") introduced the unprotected snd_pcm_dma_buffer_sync() calls
in the sync_ptr handlers, and 9027c4639ef1 ("ALSA: pcm: Call ack()
whenever appl_ptr is updated") introduced the ack() call in
snd_pcm_sync_ptr().

[ ... ]

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index 270088628a998..203b1fff2e1e6 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -3282,6 +3282,10 @@ static int snd_pcm_sync_ptr(struct snd_pcm_substre=
am *substream,
>  		if (err < 0)
>  			return err;
>  	}
> +	/* Keep the DMA buffer alive through ack and sync below. */
> +	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
> +	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
> +		return -EBUSY;
>  	scoped_guard(pcm_stream_lock_irq, substream) {
>  		if (!(sflags & SNDRV_PCM_SYNC_PTR_APPL)) {
>  			err =3D pcm_lib_apply_appl_ptr(substream, scontrol.appl_ptr);

[Severity: High]
Can a concurrent snd_pcm_hw_free() run in the gap between
snd_pcm_hwsync() and SND_PCM_BUFFER_ACQUIRE() when
SNDRV_PCM_SYNC_PTR_HWSYNC is set?

snd_pcm_hwsync() delegates to snd_pcm_delay(), which releases
runtime->buffer_accessing back to 0 on return:

CPU0                                  CPU1
snd_pcm_sync_ptr()
  snd_pcm_hwsync()
    snd_pcm_delay()
      SND_PCM_BUFFER_ACQUIRE()
      do_pcm_hwsync()  // state ok
      // drops buffer_accessing to 0
                                      snd_pcm_hw_free()
                                        snd_pcm_buffer_access_lock()
                                        // frees buffer, state =3D OPEN
                                        snd_pcm_buffer_access_unlock()
  SND_PCM_BUFFER_ACQUIRE()
  pcm_lib_apply_appl_ptr()
    substream->ops->ack()  <-- runs on freed/OPEN stream

Because pcm_lib_apply_appl_ptr() does not recheck the stream state,
substream->ops->ack() can then run on a freed or SNDRV_PCM_STATE_OPEN
stream, causing a NULL pointer dereference or out-of-bounds access in
drivers such as cs46xx or virtio-snd.

Since snd_pcm_buffer_access_get() uses atomic_inc_unless_negative()
and is reentrant for readers, moving SND_PCM_BUFFER_ACQUIRE() before
the SNDRV_PCM_SYNC_PTR_HWSYNC check closes this window.  The same gap
exists in snd_pcm_ioctl_sync_ptr_compat(),
snd_pcm_ioctl_sync_ptr_x32(), and snd_pcm_ioctl_sync_ptr_buggy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145221.2956=
327-1-lee@kernel.org?part=3D2
