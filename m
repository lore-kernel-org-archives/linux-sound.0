Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765129;
	b=YMDHrsyOT3IZmfkinn+/AJL5t4l1GEg15dUp6uJpaMRC1rBN9VpIBUVvZvZVL4yFfyoU
	 h17bLsng7ibmWqcV86XiAWez3Jx/N/78fdNFC5hvFM+aaFC0dFMgkjGKJP/hmOBPb8/tk
	 JuhRnwWbm4UxT9FJ0wkuAD9nT3sZG9hDJVWOmsfUmkAAWzuX/AwiZiCz4zekJxzCPq9Z2
	 /2r2zJ753O7HFpD07N5mkCBwV9cDb5BCyVGZZe1GowXr0LkO3JMUwRm1s53ct3BnRtkll
	 7twHHUYpheEvTpYeqD6lhlevVSbcViHhkfFmVO5tubIA/nTmO1T/Rfq+28NjapSUbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+sC0+DxTzJEqmFhWad8eOfRpFZHU8op7bzgDbf+1OVM=;
	b=AlYRAPdAfQX/8/taJGkxAXwcohNckgjlKB8R0ixuMiVp+2s38ML1nNBF9M+GdhuZRyAW
	 oX2Gu4sWyvoi7Q+XZP/qQbFxjxLHvEtdFn9CKxhpwRfJLO6c6OVG6KvHxp31WV1SpdTp+
	 Ud7dNM6Z/4kk2CShAKCMkI5UOcchvH+Ox5h7D+wg+jgKKfiWmipb70rakZ8tOFZSBzUGA
	 vs8Xiqrz09frzrwaasfaoUfujHvGg/2/ulGcLZz3OEU3A1txOGy6qdHh0ZlNDkWx76Ub4
	 bLM1a0KQn2EPn8y0tl7wDkxPd62pd/JS9KMx70br9T9G3Zus/JAqhTh/02sBoJPmN/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WchVof1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53287606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 21:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WchVof1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D841F0092B;
	Tue,  8 Dec 2026 21:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765128;
	bh=+sC0+DxTzJEqmFhWad8eOfRpFZHU8op7bzgDbf+1OVM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WchVof1Ooquw5Mh48DU4LnEqENl2tzBw+tPcTXN8HDf9E7ISg3eR+YW5Q2TuW92c5
	 5JoeVkhRnafs3sNUTaxLZx9IOXWFTdZZ+mlWe0XbiCsmZdy4JCuEE4rrdeuSm1QVsG
	 6csTuItWKZ4ETSncpvceTo4q1fAfIuFQ72WV0fukYeKHaVGF/1c+oLw8GODmUCsPKD
	 A2JYd+mtHJUFDxkiMkamUdcy/qU8p2dJm78OBKQVm2rcZbXEkHCQdirKKXJgEJmsD1
	 nR+PqquYgRhTVppauJIeVa/HiBXdcQ84UcqeNGIyryVOBe5DItDlleC9m/aIaO9I/P
	 iV7idyf5U3lEw==
Message-ID: <sashiko-outbox-257506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/12] ALSA: pcm: oss: Set DSP_CAP_MMAP only when
 mmap-capable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-7-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-7-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 21:25:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: pcm: oss: commit log cites runtime->info instead of
  runtime->hw.info
- [Low] ALSA: pcm: oss: snd_pcm_oss_get_caps1() ignores open-time mmap
  constraints
--

commit b43138f98730d7d88b9b822a5eccbfbed4b65edd
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable

This commit clears DSP_CAP_MMAP in snd_pcm_oss_get_caps1() when the hardware
does not advertise mmap and interleaved capabilities, and adds a
SNDRV_PCM_INFO_MMAP check to snd_pcm_oss_mmap().

> PCM OSS layer sets DSP_CAP_MMAP bit unconditionally for now, but this
> should have been advertised only when the mmap is supported by the
> hardware driver.  Clear the flag if runtime->info doesn't tell the
> capabilities.

[Severity: Low]
Should this say runtime->hw.info instead of runtime->info?

snd_pcm_oss_get_caps1() checks substream->runtime->hw.info, which holds
the unfiltered hardware capabilities set at open time.  runtime->info is
zero until snd_pcm_hw_params() runs and is also read by snd_pcm_oss_mmap()
later in this patch, so citing runtime->info here contradicts the diff.

[ ... ]

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 15abbe4caa0f2..a04425f0e0d92 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2046,6 +2046,12 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_su=
bstream *substream, int res)
>  			res &=3D ~DSP_CAP_REALTIME;
>  	}
>  #endif
> +
> +	if (!(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP) ||
> +	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP_VALID) ||
> +	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_INTERLEAVED))
> +		res &=3D ~DSP_CAP_MMAP;
> +
>  	return res;
>  }

[Severity: Low]
Can this check SNDRV_PCM_ACCESS_MMAP_INTERLEAVED in runtime->hw_constraints
instead of raw runtime->hw.info?

snd_pcm_hw_constraints_complete() already computes
SNDRV_PCM_ACCESS_MMAP_INTERLEAVED during snd_pcm_open_substream(), taking
hw_support_mmap() (including dma_can_mmap() on preallocated DMA buffers)
and open-time SNDRV_PCM_HW_PARAM_ACCESS constraints into account.

Because runtime->hw.info is never filtered by those checks, preallocated
DMA devices where dma_can_mmap() returns false still advertise
DSP_CAP_MMAP, causing OSS applications to try mmap() and fail instead of
falling back to read()/write().

Testing snd_mask_test(constrs_mask(&substream->runtime->hw_constraints,
SNDRV_PCM_HW_PARAM_ACCESS), SNDRV_PCM_ACCESS_MMAP_INTERLEAVED) alongside
SNDRV_PCM_INFO_MMAP_VALID would cover both hw_support_mmap() and driver
open-time access constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D6
