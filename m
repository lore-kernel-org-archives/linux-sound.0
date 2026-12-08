Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740747;
	b=MTmmD8WcKVNoaqhlLoZV2cCF3Poq6yrJ9jeV21qRX88h16eYOdsoIGTR5UiTOvOiRezm
	 1mMO8gR5j59saG9dpA+NqkjJ4qHviU5o8Yij1RYL1x2Dn09rYMNVSliLTtFaKVSeNg/dJ
	 3sWNiXYe2IfKT8mr/rAZKyJRdbXvJnvwxVBokr+zf/lTNGHSmcP13YEqBKRMvwbfqJ529
	 x1+SSPOGt7wsV2VuY+VxFwDfnhTCd9ecSGzD4G9tnE8TVSzE3+qlR1dSaZeqIncNbeUGp
	 eGEe6vT/jYUzWUvhyXrIsa2JDkHF8ihyA+auIE7WH2gtlq9wAZIfETCPV+1LN3+qMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=++gBQP5BXuOSF5M0AR5WNedyP6ZzeyGJhUFxtGprfqs=;
	b=PB/gLS5P4bsW0hz9x7YHuVLUKVPI5IRTmZsKJ2q7fWNsXCXEWOHbCKJyYrvLufmFUWYM
	 DmS17rsLVcdBSuax1Vsrl9/Iu5htTD+FkjyRF2RI6LPrhFm/GyNq+fz9kb4MQf3qq3Bjo
	 rvNUWbhfrqCWORSXfmbQhnA+2bO0p2sa8z8tZdT8n9jxH/mZiV8gylareqCmwoLir6lr2
	 vmqTCnnB3jgwjBpFKRb+ikKZ8Qmi3Pl4Nv8cKPffRQy15iyv1gtAIdG5j/QABpNGhx8by
	 bDYvDYoMwmR98ykOPBwLJWmgkt3+MzaxctJOW93b38oOPTrzvWThFSeDTY4E2Fjn7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMjP8fgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95B7606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMjP8fgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628011F00A04;
	Tue,  8 Dec 2026 14:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740747;
	bh=++gBQP5BXuOSF5M0AR5WNedyP6ZzeyGJhUFxtGprfqs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dMjP8fgz+a3rDbb9rQeKxlkbAHab18ASnqZHf63Sjemd0u9mLKlx0ppwGx65DXmsW
	 csGmADYLHDGY3yWfz1QYKQhiDKTfte8dcO8m94198gnjdYHV/Oc5QO2E0yM63XFfs+
	 vN6xH55mkzgJ0lJdn8Oeq75yMsOn+KiuRQqToWvCGJILQdJhGBZwF5Zu25Jq6gFTpq
	 teDPqixrROBhVIMWLyj3Hr/t5ewdpAgrQljvpb1kY9W0WSU1Y7v/TVvtojPx6Zimb0
	 tzzJP796RFh/mT0VdCfkp38rWn4vGu9LpT3vwPhWZjLvGbW9AVDZuhY2vISK/k41KD
	 ya0hy45hFfPrQ==
Message-ID: <sashiko-outbox-256767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/11] ALSA: pcm: oss: Set DSP_CAP_MMAP only when
 mmap-capable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-7-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-7-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:39:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: oss: incomplete mmap capability check in
  snd_pcm_oss_get_caps1()
- [Low] ALSA: pcm: oss: commit message cites runtime->info instead of
  runtime->hw.info
--

commit 1a62278436989c6e5495d4304b9fc422f1cc8f59
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable

This commit clears DSP_CAP_MMAP in snd_pcm_oss_get_caps1() when the
hardware does not advertise mmap and interleaved support, and adds a
SNDRV_PCM_INFO_MMAP check in snd_pcm_oss_mmap().

> hardware driver.  Clear the flag if runtime->info doesn't tell the
> capabilities.

[Severity: Low]
Should this say runtime->hw.info instead of runtime->info?

snd_pcm_oss_get_caps1() checks substream->runtime->hw.info, not
runtime->info.  runtime->info is populated in snd_pcm_hw_params() with
mmap bits cleared when hw_support_mmap() is false, whereas
runtime->hw.info is the unfiltered open-time mask.

[ ... ]

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 5f6c7731c888f..5568767c4f281 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2044,6 +2044,12 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_su=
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

[Severity: Medium]
Can this still advertise DSP_CAP_MMAP when mmap is unavailable?

When dma_can_mmap() is false (e.g. non-coherent DMA without
CONFIG_DMA_NONCOHERENT_MMAP), hw_support_mmap() returns false and
fixup_unreferenced_params() clears the mmap flags from params->info while
leaving runtime->hw.info unchanged.

Drivers can also set SNDRV_PCM_INFO_INTERLEAVED in hw.info while limiting
SNDRV_PCM_HW_PARAM_ACCESS to non-interleaved modes on open, as
qmc_dai_constraints_noninterleaved() does.

In either case, SNDCTL_DSP_GETCAPS still reports DSP_CAP_MMAP, so OSS
applications attempt mmap() and fail instead of falling back to
read()/write().

Since snd_pcm_hw_constraints_complete() runs on open, checking
SNDRV_PCM_ACCESS_MMAP_INTERLEAVED in hw_constraints's
SNDRV_PCM_HW_PARAM_ACCESS mask alongside SNDRV_PCM_INFO_MMAP_VALID would
cover hw_support_mmap() and open-time access constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D6
