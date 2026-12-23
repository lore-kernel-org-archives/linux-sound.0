Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034498;
	b=Z6Rfps76IavnxyjWauYqt+qCsBReyUUEcbQkWhW5mKIsOJtPwOw3YRb43AqR06GwiOJk
	 xuRmjxkk2W8KcZOoSxl5zkKehjo3pss5tNwsO4vl61HLbrf44iDNBsMhNPVFIlRTB22sv
	 cxrvk80uPzPR4D9KKrkyhF5zNd5LuCwZqIIRLX/NjUWFOL4cvf/n4W+zwgLkfgKkfrODg
	 chmhSG5RvcY9dnT6K4i7DGsaV0zAZNSfOEbwj031BO+atYIwP3c+I6MtwibhMECcvC99Z
	 aaQtZhrP2kVL595GsfGzxxL03bDe70KndYrHkjo26q849uRXn3NRe+RjVNc6BPmwGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qcjuipBZ4Bjrr7yFc69zLG3lq5gp+hscBrIzLiX42c0=;
	b=aXW6W0gwbaECw6iFIxD2VqaUzPt7oF+7tKlc76DK7PrJ0YjcMbzbwj3OTGFEpNTQoi/1
	 4siKUzf2Zly//fOcC/5NF/d+CXUMv71Z7Kjx2CWQNrCJYcJ1ULuBbfFeK56YUmJLV1DqY
	 oaAWxijKOgrRNE0eQ+CoG2q28mMy3WQdhqt+pl2jI0y4VUFORTMa7Nm9UQSdwu1Hi9Z3g
	 aO6CtSYbJP81HTtncdG6IYSTTEJJtMWQN0XGVqh6Q59ifXLSu7r44dVYEW1vItvYfDAAj
	 gUM6te3jsVdjmJKGwPDbO8dJKYWE2IvJjZdE9tuiqFWCXvXFsl9Xd27Z5bkleoV2y3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnnUJlOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9415C606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 14:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnnUJlOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E32D1F000D9;
	Wed, 23 Dec 2026 14:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034498;
	bh=qcjuipBZ4Bjrr7yFc69zLG3lq5gp+hscBrIzLiX42c0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TnnUJlOcRXwsLnzbI1b2N2UBHgyDpA9AdcT1zCwNQmZiv7P5OfXYuvu/x387JgcSl
	 w+34hKP/SfbAxF6acHKK76zYWngxFdD69DhVPm3at1fvQL/oN2oq+Qfkd7GMxahJNh
	 1I8+ZQSldhFiIotZ/ZR/PKLlwTzkpc/eY7zjeMBGlowuPRN1x5N8zY3DrhdcfhbBuX
	 JP571qjDPu5DVUL4jSFePILUt/zaLsWqZcLtDlI3S42mFXBdxLaqwH9thBGoHvCZOi
	 zCVzQz8tKXVdZUZSbYCA9K2FSWco3UgeFNcdkuFemVVg7HdI7jTaPe60XjWvT4h2Ep
	 c/uJkFGmg/LYA==
Message-ID: <sashiko-outbox-286268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] ALSA: pcm: Protect sync_ptr ioctls with buffer
 access gate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-sound@vger.kernel.org
In-Reply-To: <20261223134658.1910378-3-lee@kernel.org>
References: <20261223134658.1910378-1-lee@kernel.org>
 <20261223134658.1910378-3-lee@kernel.org>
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
Date: Wed, 23 Dec 2026 14:01:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: redundant nested SND_PCM_BUFFER_ACQUIRE() via
  snd_pcm_hwsync()
--

commit 556fed40c1648acedc5d3401cdc0867bb9ec26c1
Author: Lee Jones <lee@kernel.org>

ALSA: pcm: Protect sync_ptr ioctls with buffer access gate

This commit acquires the PCM buffer access gate via
SND_PCM_BUFFER_ACQUIRE() in snd_pcm_sync_ptr() and the three compat
sync_ptr ioctl handlers before the optional SNDRV_PCM_SYNC_PTR_HWSYNC
call, returning -EBUSY if an exclusive buffer operation is in progress.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index 270088628a998..55597ea3efc98 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -3277,6 +3277,10 @@ static int snd_pcm_sync_ptr(struct snd_pcm_substre=
am *substream,
>  		return -EFAULT;
>  	status =3D runtime->status;
>  	control =3D runtime->control;
> +	/* Keep the DMA buffer alive through hwsync, ack, and sync below. */
> +	SND_PCM_BUFFER_ACQUIRE(runtime, lock);
> +	if (SND_PCM_BUFFER_ACQUIRE_ERR(lock))
> +		return -EBUSY;
>  	if (sflags & SNDRV_PCM_SYNC_PTR_HWSYNC) {
>  		err =3D snd_pcm_hwsync(substream);
>  		if (err < 0)

[Severity: Low]
Does calling snd_pcm_hwsync() here redundantly acquire
runtime->buffer_accessing a second time?

snd_pcm_hwsync() calls snd_pcm_delay(), which runs
SND_PCM_BUFFER_ACQUIRE() again while the outer guard is already held.
Every SNDRV_PCM_IOCTL_SYNC_PTR call with SNDRV_PCM_SYNC_PTR_HWSYNC
therefore pays an extra pair of atomics on runtime->buffer_accessing.

The same applies to snd_pcm_ioctl_sync_ptr_compat(),
snd_pcm_ioctl_sync_ptr_x32(), and snd_pcm_ioctl_sync_ptr_buggy().

Splitting out an unlocked __snd_pcm_delay() / __snd_pcm_hwsync() helper
would avoid the duplicate atomics while keeping SNDRV_PCM_IOCTL_HWSYNC
and SNDRV_PCM_IOCTL_DELAY protected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223134658.1910=
378-1-lee@kernel.org?part=3D2
