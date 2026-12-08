Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763525;
	b=nSJKsb8mbfJZRVcSnpR1lQiP5LVsDNwrvXpQjDSUAJKhg1cRQAX+7Yk/PQeacpECtA8l
	 JflyIRC5zUkTvuUr/sqE9rcJCXouMf3GEIH2PN/WyrlxID3jSkc4e4YYMNn51rWidZK5T
	 2aaZNJUMR9GZk3ycA89Ixcb7b6pYA1gR6d2Wiabarc+z8V6s7mLzTVdKmwoUGcwu/h9S0
	 PNgEO/6XQNxfRLw05zL/1PrXYDoBMy+lTYXxh7n16zvn1ciI4cP7R9FKrGMXzd3AlR8Zx
	 +uakhTCM+rVgEbul1tBjaQVGlhqitqDIDxdNP3eQG4dPAgXqs+gQajhd09mdz14RLkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JLEoqQUVfmvYyNyL4JPBZ2WcYRnszTZLlFNYKq56BzE=;
	b=z2Aj7ZnLQAWROQhtfwyLaZe6BEAK0Z0uGHKKvKM7MCV9PPBUOOa3KmXXo/rEp/zu8jRx
	 YlJUUkyphOsGMkQLP//1Dyu9urOPNPEK53e1dtV+hkWNE2yuJRQpiGIK1MnqrGINgTy7W
	 NJ515/49vjmTkAoK/P6q53AfhnsY7j9M25AzJyVbknSiv784lhx2f4jtHgxHlYjREUxXX
	 H7T0HjJgZkMOhiStCEKt/z3SyUur5w+2pknxPrR4IJS19UeASFQtJvs7hxYT7TacrQfuQ
	 oJQvPBD6IMqpydDqV+Hgapbl59cqgRvnMgR1gmTVoS3bfxjVqVMfeXuKyLRPVr0bUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSjikxuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A56606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 20:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSjikxuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52CDC1F00A04;
	Tue,  8 Dec 2026 20:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763525;
	bh=JLEoqQUVfmvYyNyL4JPBZ2WcYRnszTZLlFNYKq56BzE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZSjikxuWtQwTtYWg2O7jfDhVR/RATbzq6Y3HrirTFX0PO50UHMRKevL3peZ29SXgC
	 +PT5EAbpHGUV6pTVCYSCMGfqNaf4DbQKhM1H82R9JsEY7SPWRoUKdGjJc6SPDz9ML9
	 7o5zPTgipYITxtsACJupB+/zQRQKGUiKLO20tQmWnXjgE75umNpNI+1GYCjsX0EAiJ
	 3cSEqLen6RE9Eup+zJse3MK3EUwr59xMH96lwZKyRiMz6V4kUfAKwPVKLGjCk6V1e+
	 4pzo4jx6GdyDwYG9Z9iuWcfEHgLbFnTZZfpX4qDQn3WkoYIthyZYom4MKDzr21jVPC
	 dLxnP121V9/BQ==
Message-ID: <sashiko-outbox-257460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/12] ALSA: pcm: oss: Don't process after reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-5-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-5-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 20:58:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: oss: missing reset_count update in
  snd_pcm_oss_set_trigger()
--

commit 17a6213d01dd618dbd6e2a81e38c340213c2223f
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Don't process after reset

This commit adds a reset_count counter to struct snd_pcm_oss_runtime,
incrementing it in snd_pcm_oss_reset() and snd_pcm_oss_sync(), and checks
it alongside the params and prepare flags in snd_pcm_oss_write2() and
snd_pcm_oss_read2() to return 0 when a reset happened during a transfer.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index bb31b0c41b644..96b01d15ab61d 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1367,6 +1367,7 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_su=
bstream *substream, const cha
>  {
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
>  	snd_pcm_sframes_t frames, frames1;
> +	int old_reset =3D runtime->oss.reset_count;
>  #ifdef CONFIG_SND_PCM_OSS_PLUGINS
>  	if (runtime->oss.plugin_first) {
>  		struct snd_pcm_plugin_channel *channels;
> @@ -1393,6 +1394,10 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_s=
ubstream *substream, const cha
>  			return frames1;
>  		bytes =3D frames_to_bytes(runtime, frames1);
>  	}
> +
> +	if (runtime->oss.params || runtime->oss.prepare ||
> +	    old_reset !=3D runtime->oss.reset_count)
> +		return 0; /* it's been reset */
>  	return bytes;
>  }

[Severity: Medium]
Can snd_pcm_oss_set_trigger() combined with a concurrent
snd_pcm_oss_prepare() slip past this guard and corrupt
runtime->oss.period_ptr?

snd_pcm_oss_set_trigger() does not hold runtime->oss.buffer_lock, and its
disable paths set runtime->oss.prepare =3D 1 and issue SNDRV_PCM_IOCTL_DROP
without incrementing reset_count.  A follow-up ioctl calling
snd_pcm_oss_prepare() then clears prepare, period_ptr, and buffer_used:

CPU0                                    CPU1
snd_pcm_oss_write1()
  snd_pcm_oss_write2()
    old_reset =3D reset_count
    snd_pcm_oss_write3()
      mutex_unlock(params_lock)
      __snd_pcm_lib_xfer()
        /* transfers partial k > 0,
           then sleeps */
                                        snd_pcm_oss_set_trigger(0)
                                          mutex_lock(params_lock)
                                          runtime->oss.prepare =3D 1
                                          mutex_unlock(params_lock)
                                          SNDRV_PCM_IOCTL_DROP
                                        SNDCTL_DSP_GETODELAY
                                          snd_pcm_oss_prepare()
                                            prepare =3D 0
                                            period_ptr =3D 0
                                            buffer_used =3D 0
      /* returns partial xfer =3D k */
      mutex_lock(params_lock)
    /* params, prepare, reset_count
       all unchanged */  <-- guard misses reset
  period_ptr +=3D tmp      <-- period_ptr > buffer_used (0)

Because __snd_pcm_lib_xfer() returns positive xfer after a partial transfer
is interrupted by SNDRV_PCM_IOCTL_DROP, snd_pcm_oss_write2() returns a
positive byte count and snd_pcm_oss_write1() advances period_ptr while
buffer_used remains 0.

With period_ptr > buffer_used, subsequent writes corrupt buffered audio,
and when partialfrag is enabled, buffer_used - period_ptr underflows
size_t and reads out of bounds past runtime->oss.buffer.  The same race
applies to snd_pcm_oss_read2() on capture when disabling input.

Incrementing runtime->oss.reset_count in snd_pcm_oss_set_trigger() on the
drop paths (or in snd_pcm_oss_prepare()) would catch this sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D4
