Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227479;
	b=18VLFjJgEGNhaknRL2bQ2kjNZ7pGeDZeiqvTeTLYIXrE982DLCLp6OBWI2yON2Y3tDmy
	 lEb/k9DNwmY9vJgZWzD2VqKFhKoqMM6rybpdoVqx7TgIqwDY8a3DoIiXbwZwkFp9s8+8i
	 FVWFzmhdidjTmLCYuSQUzIw+jfAolEkc86xdBgNqe29HuwzDSscRzOVGgqvPMoBbop7zw
	 itpiPjmC6fyjCZ80ZZ9JLnIjy4jV0d3Qb1DdafEtNHW5XIn8yGMkibnfWS/PTsyPjR5w5
	 YNLRG4feQ5n9Oe0iheumfWvWiJ1RZvP0M61UJnzd2kftnoXbfKAggBSVUm/4uyTReyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GD3vRH+OtT3FY3xuTjdPPXENVIMs+mGbLHB+mQYnomQ=;
	b=vvz9SwxP0QvXLKPAnL6os681T3P1JRazjefviHl4qGcZaIo6KbG69xpd103ymLNqPVck
	 j4JlvsoHrQSZ1eMfUTRK6HjP8hJ4MMyoTWRIh+DTMo7dJYO5/4wUoIWK/kxISSqYgN7vy
	 4Q2nw1So0QOHbrWcXNGmwZlnwDiufOL6WJ2+bqA59XUgeVsq6dZqI0ID/OuJMJFDoMVOs
	 6adndwbswEWNXAkecnZQaZmyy1Wq16DEGhAbg7iPsZGNjZm0nmGW/SWTqZLVm/ZCVVTL3
	 REMsMynec1HZRcWpcbZ8Wg+0bBxYzYxxEAxa69dwPB4Aj0u09RP/MvQhF3jgaILbIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwU+iFni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A50606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwU+iFni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEDD1F000C1;
	Wed,  2 Dec 2026 16:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227478;
	bh=GD3vRH+OtT3FY3xuTjdPPXENVIMs+mGbLHB+mQYnomQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LwU+iFnixQWfolrAG4pDEvSCumg2oRCnWVPk6KknXASipYmZTXl9UFjwNhF6mAS5Q
	 0c1BWUmLWnrRhyNwZNLnSJEOAjxnWGrNjCszIqzCSBy/iM30g166+lfMRsGAWt0yHL
	 6QqXJVXDOIIqQll5s4P73fGPwAA+m4IhyHMTIZWQtXxxO4qNpa64z9GdIwqzZZ7ePc
	 pCUYG7f+6bd0ixAy6ZqFLuGWI6MImOMvByyUbC3ZTv3JdJbmEkj+kPHhqJ1+3i3KRd
	 PGKRqWWng7PnBeIrGpZKRypE1R+X9GakI/8bUjQjjaLPrXq7ofSuEM0VTZWilds8RY
	 xL5GNwn6fUgXQ==
Message-ID: <sashiko-outbox-246189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ALSA: pcm: Don't reallocate for the same sized
 buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261202155431.720872-5-tiwai@suse.de>
References: <20261202155431.720872-1-tiwai@suse.de>
 <20261202155431.720872-5-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:04:38 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: skipped buffer setup in snd_pcm_lib_malloc_pages()
--

commit 5e5fb9073b231ba56d65e8237f08c42e058554e1
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: Don't reallocate for the same sized buffers

This commit skips buffer reallocation in snd_pcm_lib_malloc_pages() when
the requested buffer size matches runtime->dma_bytes.

> diff --git a/sound/core/pcm_memory.c b/sound/core/pcm_memory.c
> index 7aaa45f3bac14..7418da6694094 100644
> --- a/sound/core/pcm_memory.c
> +++ b/sound/core/pcm_memory.c
> @@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_pcm_substream=
 *substream, size_t size)
>  	runtime =3D substream->runtime;
>  	card =3D substream->pcm->card;
> =20
> +	if (runtime->dma_bytes =3D=3D size)
> +		return 0; /* no need to change */
> +
>  	if (atomic_read(&substream->mmap_count))
>  		return -EBADFD;
> =20

[Severity: High]
Can this skip snd_pcm_set_runtime_buffer() on the initial hw_params call
when a driver presets runtime->dma_bytes during open()?

Some drivers using managed buffers via snd_pcm_set_fixed_buffer_all()
initialize runtime->dma_bytes in their open callback while
runtime->dma_buffer_p and runtime->dma_area are still NULL:

sound/soc/qcom/lpass-platform.c:lpass_platform_pcmops_open() {
	...
		snd_soc_set_runtime_hwparams(substream, &lpass_platform_pcm_hardware);
		runtime->dma_bytes =3D lpass_platform_pcm_hardware.buffer_bytes_max;
		break;
	...
}

When userspace requests a buffer of that size in snd_pcm_hw_params(),
snd_pcm_lib_malloc_pages() now returns 0 before attaching
substream->dma_buffer to runtime.  That leaves runtime->dma_area NULL and
causes a NULL pointer dereference in lpass_platform_copy() during PCM data
transfers.

Should this check also require runtime->dma_buffer_p to be non-NULL?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202155431.7208=
72-1-tiwai@suse.de?part=3D4
