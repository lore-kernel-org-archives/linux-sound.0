Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663065;
	b=lmPNkHEn8OYKRFMvvvkyAgdAJ4KNweayaIyTNRQ9T0GmjF11Lz+FDZCNHHf5LY4TPRGA
	 zHKYJ1rLRvzHdTr3R3+vvPxMj3+BlPpcHY9WxPgLwzvon7xKvE4yyGyHukO19glbBeFJq
	 ftd36lebH6jpbX/9FXJYxjSmjUQJXvg8lPLUX+XHhJ/VAPdOd0jG7BHTnORXHHsSaXXp3
	 msegrbQ5Rkxt2GpIzH6cOIHCly2/NEGaSFX5ibwiUlVcXMQ+jU62XRD8qyKp6m20QhE+A
	 N+0SOWktwM7a0dmdCkuM0nS53n0pkVUONqz0P4wXjiy9X4fT+2QUTQNaXsSSd7wZYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EcdoHgCkA0hEDDlOQk9eTbLkw5E4RGkGbM1ykPkYO+o=;
	b=tKXySGcGkBEjIrDtK5gVv9XSUFmBUn0+xSLg1QY8aGVn2N8Uaaz2xOZ4q6eeImMJJEPc
	 rGuKafJ1c109UV2YrSgySFUwrwy26fQo8JdBVFpZS4li3MZ/2pCPR3fAIG4rdEiSVhXo4
	 3yrdD7hyODuXa3EjBPtUoVQBAUqoioTpHc6/PU05zgrrh54OmH0OIMNSqffyESiYWFfDk
	 Ljg7c5zNwEbyh6hpRoNMMhaG1/olmX0VqnoyIXEKmVnFYO4U07NFC8dsOhLYgWdxe6VtW
	 o/dPEBq3x7OrFsMOXlkQozP3wHaow5GGGmGQG3oisI2SXS3zA7jHUhvIhsgbmW7qnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMt+Nn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32A7606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 17:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMt+Nn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CF11F00936;
	Mon,  7 Dec 2026 17:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663065;
	bh=EcdoHgCkA0hEDDlOQk9eTbLkw5E4RGkGbM1ykPkYO+o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fDMt+Nn9rKBUwRluQ6gKORhl3EvqCGY9iw6mZhM7GqpHsUdhqTLfO5HBogE8XshVC
	 CKuaD+M73zsmIY+7mZCtWTlBfMO/58u7yzHER/cBCcbm37JYo8fekh71KcDgUjohz2
	 evUcIJyLxn+eulbBRvhJb5uIi/biWYPTaKqgt7NsQSkf3KAQuVL6+5WjRO5K/T/ubj
	 7zSKN3TJgNLgDaHYppgbF21quzI/BhyAeQMhBgcZYcvBSW0UGPPn+IDsKmWOc1HCih
	 0BRoPvskc1HynSck58IzZ8RMNnaqpBk1+2Rw4yRBpQF8RBRKNmzYtXZbkkw7jr2KUn
	 DywS9Dya7OyCQ==
Message-ID: <sashiko-outbox-254538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/12] ALSA: pcm: oss: Serialize concurrent
 reads/writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-3-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-3-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:04:25 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: pcm: oss: non-exclusive waitqueue wakes all waiters
  with IRQs off
- [Low] ALSA: pcm: oss: open-coded spinlock/waitqueue lock instead of
  struct mutex
- [Low] ALSA: pcm: oss: missing Fixes trailer for plugin buffer
  concurrency fix
--

commit b2a9403a5b54d929077b13da4adb70b13a097278
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Serialize concurrent reads/writes
>
> Since PCM OSS layer handles the internal plugin buffers, hence
> basically the concurrent I/Os must be serialized.  Implement a simple
> queue for both read and write for serialization.
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This fixes the concurrent plugin buffer race introduced when
snd_pcm_oss_write3() and snd_pcm_oss_read3() began dropping params_lock
around __snd_pcm_lib_xfer().  Should this include:

  Fixes: 146f66975baf ("ALSA: pcm: oss: Unlock mutex temporarily for sleepi=
ng at read/write")

> diff --git a/include/sound/pcm_oss.h b/include/sound/pcm_oss.h
> index 43f7653000314..db5113a02002c 100644
> --- a/include/sound/pcm_oss.h
> +++ b/include/sound/pcm_oss.h
> @@ -43,6 +43,9 @@ struct snd_pcm_oss_runtime {
>  	size_t buffer_used;			/* used length from period buffer */
>  	struct mutex params_lock;
>  	atomic_t rw_ref;		/* concurrent read/write accesses */
> +	bool buffer_busy;
> +	wait_queue_head_t buffer_wait;
> +	spinlock_t buffer_lock;
>  #ifdef CONFIG_SND_PCM_OSS_PLUGINS
>  	struct snd_pcm_plugin *plugin_first;
>  	struct snd_pcm_plugin *plugin_last;

[Severity: Low]
Could this use a single struct mutex instead of open-coding mutual
exclusion with buffer_busy, buffer_wait, and buffer_lock?

Both snd_pcm_oss_write1() and snd_pcm_oss_read1() run in process context
and release ownership before returning.  Using mutex_trylock() for
O_NONBLOCK and mutex_lock_interruptible() otherwise would give the same
semantics with lockdep tracking and PREEMPT_RT priority inheritance.

The current helpers also disable local IRQs with guard(spinlock_irq) even
though this lock is never touched from interrupt context, and
release_exclusive_buffer_access() calls wake_up() unconditionally, which
takes the waitqueue spinlock with IRQs disabled on every uncontended I/O.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 21c6a7dbccc6e..26999140b1a5d 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1403,6 +1403,29 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_s=
ubstream *substream, const cha
>  	return bytes;
>  }
> =20
> +/* wait for and take the exclusive access for the read/write */
> +static int take_exclusive_buffer_access(struct snd_pcm_oss_runtime *rt,
> +					bool nonblock)
> +{
> +	guard(spinlock_irq)(&rt->buffer_lock);
> +	if (rt->buffer_busy && nonblock)
> +		return -EAGAIN;
> +	if (wait_event_interruptible_lock_irq(rt->buffer_wait,
> +					      !rt->buffer_busy,
> +					      rt->buffer_lock))
> +		return -ERESTARTSYS;
> +
> +	rt->buffer_busy =3D true;
> +	return 0;
> +}
> +
> +static void release_exclusive_buffer_access(struct snd_pcm_oss_runtime *=
rt)
> +{
> +	guard(spinlock_irq)(&rt->buffer_lock);
> +	rt->buffer_busy =3D false;
> +	wake_up(&rt->buffer_wait);
> +}

[Severity: Medium]
Can release_exclusive_buffer_access() wake every contending thread with
local IRQs disabled?

wait_event_interruptible_lock_irq() queues waiters without
WQ_FLAG_EXCLUSIVE, so __wake_up_common() does not stop after one waiter.
With N concurrent readers or writers on the same substream, each
completion wakes all N waiters with IRQs off and causes a thundering herd.

Replacing this waitqueue with a struct mutex avoids both the thundering
herd and the IRQ-disabled wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D2
