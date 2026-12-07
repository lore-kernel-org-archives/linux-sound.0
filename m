Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675783;
	b=cXf49V+vLkUnpjCmJA2do3R6tevJtvPu8gQCZxdi0KZTcOF0pZO3K7mwWPv2HLRZltTH
	 HFa+fXsse2fS/O1AP0I1mRtlqMTaRAQhjrrbSFh2W/51uKWk1FMTvuvhfgwUZ0s2vsIrR
	 JK9cDdoX1m6yUQ5tnLhAY7TZwFARVLeYL8aqqV3W2ZTps3k+OteEck6G6mg2kQNjGuEvP
	 q3Fw5rDwLYuhdJ1+vQ+8FGOznHRbotgaHcsCIGmz2b4YCHceqFcbC7YaZAZRRzPegjxCK
	 +0rf5GlLYPL1ntYoDis3Jc3noPiyCZYkAvyxU0la3jiVPnnBqx4KJumCahKylLnrUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aMMY0hpl4wETM4ne5z07vTOtP2PFKb/dPpcmogVlTnY=;
	b=B8PuPcaMjRP0dRYnM+gXJu2m9TM9NWnkk7aRYo+567Zj/oxOsbeTu9SpMcI+lVUd906c
	 lQN5djz9dP5d60IznMBsd2yM52d11zjUVDYBsiURvXwm/NLAb2zpxXj8ovIcNN/zAwJWl
	 SZciN9FZCNpd/VEgvK5CtiWLVPhs5Ekuy2Ilszc2xjRXrvk3eSwxs5UXSwjz1L11kuVvP
	 MHshF1VUf7dVpSh/+iKfrX7HdSnfkjJarJw9QnLgBpYm900J33lRfxXUr5zOMl5bkEKo3
	 h2H5znzb6PCEJ/7gVvd8U6G0Bn3ZqOB/A3uXAq3lquDjp6gBjTDvt4t3DTWrl3bLgkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGpDiZu4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB53C606A31C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 20:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGpDiZu4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5DBE1F00936;
	Mon,  7 Dec 2026 20:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675783;
	bh=aMMY0hpl4wETM4ne5z07vTOtP2PFKb/dPpcmogVlTnY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kGpDiZu44r2WNOqL41rx/r+UNS3Ue0VGeEKtM3Cyun27KD9Va8gt/CfveCxHNf5Gq
	 G4psk8hrRC9zkl0IbKSgtNw1fJmskpabG5SbSDPedAKD+yWgSqXZzsGP68T/7nRjKj
	 pqKzbpOY8u+47mLjv7//q7m8pF3B3dcoszRHKLmjcroy0cM3bvK+xzmMHPTdyaAJPF
	 DKV6LJEMQWUHLgu0+GTTLUrEhgIHe9hhuZctlEOOEPZXKsbcUvpwni8eaWhFGwYEfK
	 IHcHuZTeCtvjHm1gFvMsuuRy7T/lAdQetEYMmeIf+w8yPvjLwxLi5dsZGiY+j+kzfp
	 3zH94dblgh2jg==
Message-ID: <sashiko-outbox-255039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/12] ALSA: pcm: oss: Fix locking in
 snd_pcm_oss_sync() around writing out
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-13-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-13-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:36:23 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() breaks XRUN/suspend recovery
  with -EBUSY
- [High] ALSA: pcm: oss: snd_pcm_oss_sync() skips drain for mmapped
  playback streams
--

commit d0059ac06f6363c00eb73933092b8358f9c14cef
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out

This commit protects playback buffer access with
snd_pcm_buffer_access_get() during snd_pcm_oss_sync() and unlocks
runtime->oss.params_lock before calling snd_pcm_lib_write() and
snd_pcm_lib_writev().

Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 44aab7387c7e7..a22a7eb58dbdc 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1711,10 +1711,13 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  		atomic_inc(&runtime->oss.rw_ref);
>  		mutex_lock(&runtime->oss.params_lock);
>  		if (atomic_read(&substream->mmap_count))
> -			goto unlock;
> +			goto unlock_params;
>  		err =3D snd_pcm_oss_make_ready_locked(substream);
>  		if (err < 0)
> -			goto unlock;
> +			goto unlock_params;
> +		err =3D snd_pcm_buffer_access_get(runtime);
> +		if (err < 0)
> +			goto unlock_params;

[Severity: High]
Does holding runtime->buffer_accessing across snd_pcm_oss_sync1() break
XRUN and suspend recovery?

When the playback stream hits SNDRV_PCM_STATE_XRUN with pending data in
runtime->oss.buffer_used, snd_pcm_oss_sync1() -> snd_pcm_oss_write2() ->
snd_pcm_oss_write3() calls snd_pcm_oss_prepare() -> snd_pcm_prepare() ->
snd_pcm_action_nonatomic() -> __snd_pcm_buffer_access_lock().

Because snd_pcm_oss_sync() already holds runtime->buffer_accessing > 0,
__snd_pcm_buffer_access_lock() returns -EBUSY, so SNDCTL_DSP_SYNC and
close() fail instead of recovering and draining the stream.

Since snd_pcm_oss_write3() and snd_pcm_oss_writev3() already acquire
buffer_accessing around their own transfers, moving
snd_pcm_buffer_access_get() after snd_pcm_oss_sync1() would avoid this.

[ ... ]

> @@ -1763,12 +1766,15 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)
>  		substream->f_flags &=3D ~O_NONBLOCK;
>  		err =3D snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
>  		substream->f_flags =3D saved_f_flags;
> -		if (err < 0)
> -			goto error;
>  		mutex_lock(&runtime->oss.params_lock);
> +		if (err < 0)
> +			goto unlock;
>  		runtime->oss.prepare =3D 1;
> +
> +unlock:
> +		snd_pcm_buffer_access_put(runtime);
> +unlock_params:
>  		mutex_unlock(&runtime->oss.params_lock);

[Severity: High]
Will moving the unlock_params label here skip draining for mmapped
playback streams?

When substream->mmap_count is non-zero, the earlier goto unlock_params
now jumps past SNDRV_PCM_IOCTL_DRAIN and runtime->oss.prepare =3D 1.
SNDCTL_DSP_SYNC and close() on mmapped playback streams will return 0
immediately without draining queued audio or resetting prepare state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D12
