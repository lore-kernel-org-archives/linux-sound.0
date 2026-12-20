Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728184;
	b=a8ou0uZ76rJMj+wDM4GDiiBb7bGJfAQNYoAUP4tqrPhprqYRu6eP/iZhpQ5vJ0v7Eq6n
	 evCNhpIm7a/FkdPWgtmr/t47lEMO0+rpW3Rm2nUSE7yxxn8MyLHVwTjHiTQydDUM6t8P+
	 sQ4v4T/LDJ1NWXsP9/2TmD0NAVFMh29fs2IajkhnBhtRZ+gHhRrm4aJdHudU1vpFSjaqj
	 +KDPUFWQ+g19h6zV/9hlAuZkwruXZr5x0GgzGJiqMZ3XlKEXfewGymfSnlgfy3OJqoyuy
	 uoVablePVR1dWIdQm3BCwYRq2BNsda/RoVBcyUfzbCoNhJNbmlTFuNm96Vtg/ryieUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NV5OshG/C0I4aWs/WcPXS1DhHACoccxE+XfArNZe/7E=;
	b=PnUi/5ZBI3RO9290DixkLVHjcLTFhuWaF9ab3DDvLDjec3otfj+RB4cjxncZGNd+Qp7C
	 cOcNqx5dtUiVLBVP1EW3QeECJ1BICMVndTqRtVvoay2LsrQDxFFaO82AGfGU4pkeJLwD2
	 hslFrcdqTQIxETu1fI1CoM7p8ZONayd1yA/BdsokULQtChuqQmzof0uS2rI9lz4ivNif7
	 FdadB98DmXkfpeYStOoQaVC98yYxm0pHOt1clu9cawwxQgYvULArA8EPGhbchbV0JKePk
	 oVywvWTnoMkEs4lbFS5SVNl/9cUGG5/gyFylgjKEFU/jPxyda3BZCUsftITrpVU6oTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkbHIGJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D931D60A2603
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 00:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkbHIGJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601BD1F000DA;
	Sun, 20 Dec 2026 00:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728184;
	bh=NV5OshG/C0I4aWs/WcPXS1DhHACoccxE+XfArNZe/7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dkbHIGJdVuTgCOxmYpKL5/YqIucuxSNhrOjm6HTLV8OK16heWBNOfaqxvDMVxTABC
	 h/Vzq9dw9Z9Cxeu8pV/hox18T8EwpmS51ubeE5sbY7VPy7zwLHgVuetmMvFIL5wE5k
	 Zt7YdgCfaxHrDh17kZjkYQurCCZH9ABeT9ucD1t8egsYUN1Ms3roXUrAPRb39isiaJ
	 DC47i72b5/lMX5RXA+0kQm9JF6n+A+o+jJ1MVvEYlipr1WTVXuwqqu5LBoWPh5a43I
	 g2kqpXheVEFaf0ARIJ/OHEw0dn4Ts4HwKks9TMkUSFMlRO0fBp6Pkg6fTAFyawRE9Q
	 8wD9pb5qxIeqg==
Message-ID: <sashiko-outbox-279970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: pcm: Check buffer_accessing for pause and drain
 init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luis Di Vittorio" <divittorioluis@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261220004446.47725-1-divittorioluis@gmail.com>
References: <20261220004446.47725-1-divittorioluis@gmail.com>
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
Date: Sun, 20 Dec 2026 00:56:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] ALSA: pcm: snd_pcm_pre_pause() guard skips STOP in
  drop/prepare, causing UAF
- [Medium] ALSA: pcm: snd_pcm_pre_pause() guard makes snd_pcm_drain()
  skip paused streams
--

commit 308e86d3efb1fb19067b1a8b17ff0d502392104b
Author: Luis Di Vittorio <divittorioluis@gmail.com>

ALSA: pcm: Check buffer_accessing for pause and drain init

This commit adds a runtime->buffer_accessing < 0 check to snd_pcm_pre_pause=
()
and snd_pcm_pre_drain_init() to reject pause and drain-init transitions whi=
le
a non-atomic PCM operation holds the buffer-access lock.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index eea710ae59fa5..71d17b48f091c 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -1729,6 +1729,8 @@ static int snd_pcm_pre_pause(struct snd_pcm_substre=
am *substream,
>  			return -EBADFD;
>  	} else if (runtime->state !=3D SNDRV_PCM_STATE_PAUSED)
>  		return -EBADFD;
> +	if (atomic_read(&runtime->buffer_accessing) < 0)
> +		return -EBADFD; /* during hw_params, hw_free or prepare */
>  	runtime->trigger_master =3D substream;
>  	return 0;
>  }

[Severity: Critical]
Can this check cause snd_pcm_drop() and snd_pcm_prepare() to skip
SNDRV_PCM_TRIGGER_STOP on a paused stream and trigger a use-after-free?

Both snd_pcm_drop() and snd_pcm_prepare() call snd_pcm_pause(substream, fal=
se)
on a paused stream, ignore its return value, and then call
snd_pcm_stop(substream, SNDRV_PCM_STATE_SETUP).  Meanwhile, snd_pcm_hw_free=
()
takes snd_pcm_buffer_access_lock() before checking runtime->state:

CPU0                                    CPU1
snd_pcm_hw_free()
  snd_pcm_buffer_access_lock()
    buffer_accessing =3D -1
                                        snd_pcm_drop()
                                          pcm_stream_lock_irq
                                          snd_pcm_pause(substream, false)
                                            snd_pcm_pre_pause() -> -EBADFD
                                          snd_pcm_stop(..., SETUP)
                                            snd_pcm_do_stop()
                                              /* PAUSED: skips STOP */
                                            snd_pcm_post_stop()
                                              state =3D SETUP
                                          pcm_stream_unlock_irq
  pcm_stream_lock_irq
  state =3D=3D SETUP -> do_hw_free()  <-- frees buffers/URBs while active

Because snd_pcm_running() is false in SNDRV_PCM_STATE_PAUSED,
snd_pcm_do_stop() skips ops->trigger(SNDRV_PCM_TRIGGER_STOP) and leaves
runtime->stop_operating false, so snd_pcm_sync_stop() becomes a no-op while
snd_pcm_post_stop() still moves the stream to SNDRV_PCM_STATE_SETUP.

Drivers such as sound/usb/pcm.c and sound/core/pcm_dmaengine.c rely on
SNDRV_PCM_TRIGGER_STOP to stop USB endpoints or terminate cyclic DMA after a
pause, so the racing do_hw_free() frees URBs or DMA buffers while they are
still active.

Separately, is the commit message accurate that concurrent hw_params or
hw_free can race with pause-release?  Both hw_params_state_check() and
snd_pcm_hw_free() reject SNDRV_PCM_STATE_PAUSED, so their driver callbacks
cannot run while the stream is paused.

[Severity: Medium]
Will this guard also make snd_pcm_drain() silently skip draining a paused
stream?

snd_pcm_drain() calls snd_pcm_pause(substream, false) under
pcm_stream_lock_irq, ignores the -EBADFD return, and drops the lock.  If a
concurrent snd_pcm_reset() (which permits SNDRV_PCM_STATE_PAUSED) holds
buffer_accessing < 0 during that call, the stream stays paused:

CPU0                                    CPU1
snd_pcm_reset()
  snd_pcm_buffer_access_lock()
                                        snd_pcm_drain()
                                          pcm_stream_lock_irq
                                          snd_pcm_pause(substream, false)
                                            snd_pcm_pre_pause() -> -EBADFD
                                          pcm_stream_unlock_irq
  snd_pcm_buffer_access_unlock()
                                        snd_pcm_action_drain_init()
                                          /* PAUSED: no-op, returns 0 */

Once snd_pcm_reset() releases the lock, snd_pcm_pre_drain_init() accepts
SNDRV_PCM_STATE_PAUSED and snd_pcm_do_drain_init() does nothing and returns=
 0.

As a result, a blocking snd_pcm_drain() returns 0 while leaving the stream
stuck in SNDRV_PCM_STATE_PAUSED with undrained data, and an O_NONBLOCK drain
returns -EAGAIN even though draining never started and poll() will never wa=
ke
up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220004446.4772=
5-1-divittorioluis@gmail.com?part=3D1
