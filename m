Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661406;
	b=gLLEY3WBKMquCLyQGDg2JmDULCmVwA5ICi1DLT0aNmwjqxMjvyS0hDlYUfSYvz700EA9
	 T6DnxPG2LW9Orrfa7mCUQp8B7VmWt5doQINRRGzaQkql8DDls58EOTw7cUjLgRojgemnD
	 2eOxfvN/RHQ4woTFsN6t8lHYHmG1aAX0vLWUA51w2Tmfu9Rx0W+1RN+1DRj6Nsn7kk5x1
	 esnElgjJk4NcFJ7FSwgbggewkHgJHdcbvIHbX4454FAWJKZqHMKgb/FobQV5QHsMw6BEl
	 2X0F/75AgwbKtcvVSFa9hDo0/bVRRby0Qh63KAfPJHlN3CG6m7B0EOly6MhzOPUxrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IHIi02j7CpG10vEA/9junAmhEP4PLUe42QEpEpMSABg=;
	b=k0W0FK/VW4NKcT27TYPcBYCPJMhIgyi3XUDQ23OgR5FFtc9S/XO4eoDyfSmlqxPECU1a
	 PI9WjwFm02pK37Ngc6/LzoU4Wbam46yh9LlIS+s93SKpEwflfFXEddlc4WiKQ/LGrfOnS
	 OAAnViyD5QkVN3ASOjh0Aob19uC6GfHS1wGw3Mg5YyadKoFpW9yMuuggsYDNGTg2u3HLP
	 Nmqnx8QhUoFtZWBV2POYpWEnNDVxw/eTw9O+FFJq/8T3UbarqbfEscU0Xjbo16J+iadOd
	 aGW0lfTArtEZ9h0msKwmhL73mD1H6gnFa/vo0I9KDvhAWbJOYNJcP/q1KWYMEiFtmiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M1/Dpl09";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42A7606A68E
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1/Dpl09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BB61F00A15;
	Mon,  7 Dec 2026 16:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661405;
	bh=IHIi02j7CpG10vEA/9junAmhEP4PLUe42QEpEpMSABg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M1/Dpl09PcXYOchkXphMg7tot3IBfq9LDELQButbVSYCCQZUoqZD9pi1K0SL1Vj/J
	 ek5EMQSzF0rvrDTvpY6wHhNaPVEpJcXQHRQ/RTUCOiL/G93m2SZRMR8R8PHcnWaw6D
	 exj495MX06xphF/bsuQQABjWT5jhDUV2k30NlfsA1jl20MeOoaFAHw0VVhaub1RuCG
	 do5Dr+sTc7WwCTQIVpYt8fsNhDcqOSdm5s+oDJdLBDR6TCmGCfLZrtPbcTL31Cp98l
	 33Mx0ORvHPXEIEP6AnaQ6u2K2yq86AUW1tbVyFW2K2otIT70Y7GW5FvsKZZrg5L+bm
	 yWOAqkw4sUcbQ==
Message-ID: <sashiko-outbox-254488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/12] ALSA: pcm: oss: Fix potential race between
 mmap and read/write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-2-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-2-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:36:45 +0000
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
- [Medium] ALSA: pcm: oss: mmap_count checked outside params_lock in
  read1()/write1()
- [Medium] ALSA: pcm: oss: lockless mmap_count check in read1/write1
  races with mmap
--

commit 6f15b434803aa97ac271c54e7dda58319f69e864
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix potential race between mmap and read/write

This commit moves the atomic_inc() of runtime->oss.rw_ref before the
substream->mmap_count check in snd_pcm_oss_write1() and
snd_pcm_oss_read1(), decrementing rw_ref again if mmap_count is non-zero.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 35a5fa67d6f9b..21c6a7dbccc6e 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1409,10 +1409,12 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_=
substream *substream, const cha
>  	ssize_t tmp =3D 0;
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> =20
> -	if (atomic_read(&substream->mmap_count))
> +	atomic_inc(&runtime->oss.rw_ref);
> +	if (atomic_read(&substream->mmap_count)) {
> +		atomic_dec(&runtime->oss.rw_ref);
>  		return -ENXIO;
> +	}
> =20
> -	atomic_inc(&runtime->oss.rw_ref);
>  	while (bytes > 0) {
>  		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
>  			tmp =3D -ERESTARTSYS;

[Severity: Medium]
Can snd_pcm_oss_write1() still race with snd_pcm_oss_mmap() because
substream->mmap_count is checked outside runtime->oss.params_lock and
never re-checked after acquiring it?  The same applies to
snd_pcm_oss_read1().

In this patch snd_pcm_oss_mmap() does not inspect runtime->oss.rw_ref at
all.  Even after commit "ALSA: pcm: oss: Disallow multiple mmaps" and
commit "ALSA: pcm: oss: Prevent mmap while reading/writing" add
params_lock and an rw_ref check to snd_pcm_oss_mmap(),
substream->mmap_count is not incremented until the end of
snd_pcm_mmap_data(), after snd_pcm_oss_change_params_locked():

CPU0 (mmap)                       CPU1 (write)
snd_pcm_oss_mmap()
  mutex_trylock(&params_lock)
  atomic_read(&rw_ref) =3D=3D 0
  snd_pcm_oss_change_params_locked()
                                  snd_pcm_oss_write1()
                                    atomic_inc(&rw_ref)
                                    atomic_read(&mmap_count) =3D=3D 0
                                    mutex_lock_interruptible(&params_lock)
  snd_pcm_mmap_data()
    atomic_inc(&mmap_count)
  mutex_unlock(&params_lock)
                                    snd_pcm_oss_make_ready_locked()
                                    __snd_pcm_lib_xfer()  <-- active mmap

Once CPU1 acquires runtime->oss.params_lock, it prepares the actively
mmapped stream and can accept partial writes into runtime->oss.buffer
instead of returning -ENXIO.  For mono streams (the OSS default,
runtime->channels =3D=3D 1), __snd_pcm_lib_xfer() does not reject
SNDRV_PCM_ACCESS_MMAP_INTERLEAVED, so it transfers directly against the
mmapped DMA buffer and advances appl_ptr concurrently with userspace mmap
access.

Incrementing runtime->oss.rw_ref before checking substream->mmap_count on
an already-mmapped stream can also transiently cause a concurrent
parameter ioctl in lock_params() to observe rw_ref !=3D 0 and fail with
-EBUSY.

Re-checking substream->mmap_count after acquiring runtime->oss.params_lock
in snd_pcm_oss_write1() and snd_pcm_oss_read1() (as snd_pcm_oss_sync()
does later in the series) would close this window.

> @@ -1519,10 +1521,12 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_s=
ubstream *substream, char __use
>  	ssize_t tmp =3D 0;
>  	struct snd_pcm_runtime *runtime =3D substream->runtime;
> =20
> -	if (atomic_read(&substream->mmap_count))
> +	atomic_inc(&runtime->oss.rw_ref);
> +	if (atomic_read(&substream->mmap_count)) {
> +		atomic_dec(&runtime->oss.rw_ref);
>  		return -ENXIO;
> +	}
> =20
> -	atomic_inc(&runtime->oss.rw_ref);
>  	while (bytes > 0) {
>  		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
>  			tmp =3D -ERESTARTSYS;

[Severity: Medium]
Without a memory barrier between atomic_inc(&runtime->oss.rw_ref) and
atomic_read(&substream->mmap_count), can weakly ordered architectures
reorder the load of substream->mmap_count before the rw_ref increment?

Both snd_pcm_oss_read1() and snd_pcm_oss_write1() use void-returning
atomic_inc() followed directly by atomic_read(), which are unordered under
the Linux kernel memory model.  On architectures such as arm64, powerpc,
and riscv, the load of substream->mmap_count can occur before the store to
runtime->oss.rw_ref, allowing concurrent mmap() and read()/write() to both
succeed instead of returning -ENXIO or -EBUSY, and letting
__snd_pcm_lib_xfer() access the mmapped DMA buffer on mono OSS streams.

Checking substream->mmap_count under runtime->oss.params_lock (or adding
smp_mb__after_atomic() paired with ordering on the mmap side) would
prevent this reordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D1
