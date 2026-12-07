Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673518;
	b=sBcmH0y/OPUS81BorcThiI82rpvQ4m4BJTcTceMn8XwAMcNOuq2/2WDskY3FsIjXIc8o
	 jSJn6rmgcDQ5NoRI6U+UqkZ6zURnSGyQtwsXGUBr2VZF2EdeXntw3GVG4a0j13GnLFrtV
	 ckPIE2N+YSy0CdDP5vB0lkuxxlUtqiVMTyPbURVS833zmhvXZPLWJsT2ZLXh/Ir+aXHI+
	 ZtnpnfnitpjlzmZdSsjtlxlFOzudM9aRp4wJHdX75CuATwcd3vw8cpop8USUQdSQbAAa9
	 3ay1CyKhKaM+YgZWEpGGmkbDAHX7fD4PHf8uFUWOGw/wkxvBozM90CsvBZjbYan2f7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=R2pYxoN+zL9+bTuU3k+GUIh+MBOFDgMmbYML9Xqzl28=;
	b=vwcjhVjHWdZASrTdPa18lEDNIX+IwoUPp+R+oeqe25+q8R7/xsXkTpYv6mKWuLLS9caK
	 2tNkqYFKapkV6YLzeOGfa8r5VEA0SwA2OihZckP3549ta/daaoS+24piZCnjsJ2HTmyxQ
	 7RZMPTP+TusLz0PU4rRwkZ/QiAKsa7NYymCSAXRmlpm1TFjseVedZhlo0/JS5HJPUVNHv
	 VZY9RPDXPgil1XuPLN5s/RJMM8eCLN2+DEzlx6NJfdz2v7ZxeSrWn2mGQOucA5O5Gg9b1
	 D3lN61Q8FhVpyxCHOER8tx2Ng4M7N/SUv+U39yfLMx6qXN5nyKjyULtWO5wOgH8t6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLCg3xlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCD5606A31C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLCg3xlJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AC401F00936;
	Mon,  7 Dec 2026 19:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673518;
	bh=R2pYxoN+zL9+bTuU3k+GUIh+MBOFDgMmbYML9Xqzl28=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hLCg3xlJ1EKPWsb3QsPh4qcxgQ3UuIz+0qLkMPnAdeE+TPfdYkUN88PNIIrLHsh9l
	 vF9csnFUFscSHzSVUxYmeS0ZvvYQjPLwsukslAi/IIHPDk4KZ07fQy9LW9S4FLzjUo
	 Z2yeCFR1JvJFjl50NztqFFKaBgUaEup8XLRmZ7aQ+V3Zp4c4ANbTXIv3AgySjjWFW7
	 kO9hWTSbbDZqvfREKPd5Nat9mWb6nba6iBfxHTPIzQ6WJ+lS65j1LeGg3mLIci6lD2
	 mpDkQATW6Yr28l3ZVyjoVJ8ZBdC6gdlwwcyZfobsEO7byOmKKg8YKAv8KWmrUtdIvS
	 AmGMUYp7URGfw==
Message-ID: <sashiko-outbox-254956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/12] ALSA: pcm: oss: Temporarily unlock during
 readv/writev calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-11-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-11-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:58:37 +0000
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
- [High] ALSA: pcm: oss: period_ptr/buffer_used race across unlocked
  writev3()
- [High] ALSA: pcm: oss: snd_pcm_oss_writev3() unlock races with
  snd_pcm_oss_sync()
- [Medium] ALSA: pcm: oss: concurrent sync races on plugin buffers in
  writev3()
--

commit 484db71ac205acb3b10720ddca684cd343ffb0c7
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Temporarily unlock during readv/writev calls

This commit temporarily releases runtime->oss.params_lock around the
snd_pcm_kernel_writev() and snd_pcm_kernel_readv() calls in
snd_pcm_oss_writev3() and snd_pcm_oss_readv3().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 71f9473caea71..74babd3bb71e2 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1292,7 +1293,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pc=
m_substream *substream, void
>  			if (ret < 0)
>  				break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		ret =3D snd_pcm_kernel_writev(substream, bufs, frames);
> +		mutex_lock(&runtime->oss.params_lock);
>  		if (ret !=3D -EPIPE && ret !=3D -ESTRPIPE)
>  			break;

[Severity: Medium]
Can dropping runtime->oss.params_lock here let a concurrent
ioctl(SNDCTL_DSP_SYNC) overwrite the shared plugin buffers and
plugin->extra_data while snd_pcm_kernel_writev() reads them?

CPU0                                CPU1
write() -> snd_pcm_oss_write1()
  take_exclusive_buffer_access()
  mutex_lock(&oss.params_lock)
  io_playback_transfer()
    fills plugin->extra_data (bufs)
    snd_pcm_oss_writev3()
      mutex_unlock(&oss.params_lock)
      snd_pcm_kernel_writev()
        noninterleaved_copy()       ioctl(SNDCTL_DSP_SYNC)
          reads *bufs                 snd_pcm_oss_sync()
                                        mutex_lock(&oss.params_lock)
                                        snd_pcm_oss_sync1()
                                          io_playback_transfer()
                                            overwrites bufs[] & plugin->buf
          transfers *bufs + off             <-- data race

snd_pcm_oss_sync() does not call take_exclusive_buffer_access(), so it can
re-enter snd_pcm_oss_write2() -> io_playback_transfer() as soon as
params_lock is released.  noninterleaved_copy() reads *bufs twice per
channel without READ_ONCE() and transfers from *bufs + off with both
params_lock and the stream lock unlocked, corrupting audio data and plugin
state.

Serializing snd_pcm_oss_sync() with take_exclusive_buffer_access() and
release_exclusive_buffer_access() would prevent this race.

[Severity: High]
Can unlocking runtime->oss.params_lock here desynchronize
runtime->oss.period_ptr and runtime->oss.buffer_used when
snd_pcm_oss_sync() runs during a partial write?

CPU0                                CPU1
snd_pcm_oss_write1()
  buffer_used =3D period_bytes
  snd_pcm_oss_write2()
    snd_pcm_oss_writev3()
      mutex_unlock(&oss.params_lock)
      snd_pcm_kernel_writev()
        partial xfer, sleeps        ioctl(SNDCTL_DSP_SYNC)
                                      snd_pcm_oss_sync()
                                        mutex_lock(&oss.params_lock)
                                        snd_pcm_oss_sync1()
                                          oss.buffer_used =3D 0
                                        mutex_unlock(&oss.params_lock)
                                        SNDRV_PCM_IOCTL_DRAIN
      returns partial tmp > 0
      mutex_lock(&oss.params_lock)
  oss.period_ptr +=3D tmp             <-- period_ptr > buffer_used

If SNDRV_PCM_IOCTL_DRAIN is still running or is interrupted by a signal,
runtime->oss.prepare stays 0 while period_ptr > buffer_used.  On the next
write, default mode silently skips the first period_ptr bytes of the
period.

When partial-frag is enabled via procfs and buffer_used < period_ptr,
runtime->oss.buffer_used - runtime->oss.period_ptr underflows size_t in
snd_pcm_oss_write1().  Neither snd_pcm_plug_client_channels_buf() nor
snd_pcm_plugin_client_channels() clamps the resulting frame count to
plugin->buf_frames, so copy_transfer() -> snd_pcm_area_copy() reads past
runtime->oss.buffer and writes out of bounds past plugin->buf.

[Severity: High]
Can concurrent ioctls also clear runtime->oss.buffer_used across this
unlock window via snd_pcm_oss_reset() or snd_pcm_oss_sync(), even with the
later buffer access locking patches in this series?

At this commit, a concurrent SNDCTL_DSP_RESET followed by an ioctl that
calls snd_pcm_oss_make_ready_locked() (such as SNDCTL_DSP_POST) can clear
runtime->oss.buffer_used and leave runtime->oss.prepare at 0 before
snd_pcm_oss_write1() updates runtime->oss.period_ptr.  Commit "ALSA: pcm:
oss: Take buffer access lock before temporary unlocks" closes that
reset/prepare path because SNDRV_PCM_IOCTL_PREPARE returns -EBUSY while
runtime->buffer_accessing is positive.

However, even after commit "ALSA: pcm: oss: Fix locking in
snd_pcm_oss_sync() around writing out", snd_pcm_oss_sync() only takes the
shared snd_pcm_buffer_access_get() counter rather than
take_exclusive_buffer_access().  It can therefore still zero
runtime->oss.buffer_used in snd_pcm_oss_sync1() while snd_pcm_oss_writev3()
is unlocked, leaving period_ptr > buffer_used and triggering the same
size_t underflow into snd_pcm_plug_write_transfer() -> copy_transfer() when
partialfrag is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D10
