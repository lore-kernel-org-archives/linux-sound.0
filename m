Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667407;
	b=BEEcTEIEXN1kKLv+HLYd7S2SZkxEuJjYyHTbJUSm7Tb3s0JMriIORiu08WyKY6I33o+Q
	 zum9Pt2JbT6BMg6vrVH4AgD4Q5BvL8XgvoRIi65HqdXf2RKrr6KAsK1lDHpxqTx62XVUC
	 KlBPz0UyyWNBwt8Z1llw5DcVRRB4LvC0v4gldt01yHeot8MQ8cWhi+wLvEq/YtyYsCw+V
	 bGmilo1+bcBj8RGEG8JF7HVYdoCU98c8lbdKkmql9Bj0ZboMKJN0GI1rMdMzzPcu69FT+
	 9awdXj4HbkuiHcEcDJ/OrEQfvdcSMwPylQR+2pv7gR+baTMZNcYv5VP7JgFYS13BROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hC8Exjab7eZtI+ijFqIU2MMdH54Ptw8EggzLyorswUM=;
	b=kxTCOdfd1YZxoZOT9DAZvZmeAEU4w6MT/vIMn1GYYWmqpSci7mhcpQV9DJ2zEdecJLBr
	 5dj2NCsqpDyR/tnE5VjwW+yhbdZCOBAHRAx6HECortXMuX0B4vmDd11DWFizmJUMnUXfZ
	 BHXE8XABcU7wiIQDxpEw5Bq5IPIt6jG1Hx/Kb4a/XbIzrc2j+kF/7QM9O8c19BEwPgVv8
	 LE4rjaE1u+6CWrznQ5Tl0aXuo7bfOiHCvHm9HWpcVSmCMu5N9Q7nz3UyqeChJc0S9ftdL
	 4NCBZP37EolHiN/6MPxYTjfM8q076i+ANn5kMHkQ0Pdr/WqtAlmsNW5k8C/qGeOwC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JBcvl/l7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6637F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBcvl/l7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303BE1F00936;
	Mon,  7 Dec 2026 18:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667407;
	bh=hC8Exjab7eZtI+ijFqIU2MMdH54Ptw8EggzLyorswUM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JBcvl/l71NGMXMroK4hJglha0a6zC+11NN9OqINi7UKsRmnNz5Qr44enBZsUtKJDr
	 UoVvtiIZxgX3nH46Me+FTcVnz2ENRpBH1rgs1px6abdRjm2epTbp/lM15tHaY2xtsL
	 Q9ncdspumk8y4VNYr1f3Hl/kSVbSbW50jghcSDP6Mcm+SJaVdkNCsz1keo3a7OKu0s
	 E3dInOD6pEf5o9OeUwXwTI2hPrIm4FT+v+HKUZGs7qNT4IQ7XraCNN581fuEgYKu2t
	 nujQN23hHOrJiEaOPj5PhCkgJy8QJQBSF7XL94+4+i6xHDyQfod5ZgcRzD4qXCMAyn
	 RkTvlJOdpPoyw==
Message-ID: <sashiko-outbox-254707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/12] ALSA: pcm: oss: Set DSP_CAP_MMAP only when
 mmap-capable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-7-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-7-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:16:46 +0000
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
- [High] ALSA: pcm: oss: snd_pcm_oss_get_caps1() reads uninitialized
  runtime->info
- [Low] ALSA: pcm: oss: unlocked read of runtime->info in
  snd_pcm_oss_get_caps1()
--

commit 9278e0c9ccf479c5db716da869f0ebfd0a674857
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable

This commit updates snd_pcm_oss_get_caps1() to clear DSP_CAP_MMAP unless
substream->runtime->info advertises both SNDRV_PCM_INFO_MMAP_VALID and
SNDRV_PCM_INFO_INTERLEAVED.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 1fd966d57e382..df33aa23bfa02 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2087,6 +2087,11 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_su=
bstream *substream, int res)
>  			res &=3D ~DSP_CAP_REALTIME;
>  	}
>  #endif
> +
> +	if (!(substream->runtime->info & SNDRV_PCM_INFO_MMAP_VALID) ||
> +	    !(substream->runtime->info & SNDRV_PCM_INFO_INTERLEAVED))
> +		res &=3D ~DSP_CAP_MMAP;
> +
>  	return res;
>  }

[Severity: High]
Will substream->runtime->info still be zero here when SNDCTL_DSP_GETCAPS
is called right after open()?

snd_pcm_attach_substream() zero-initializes runtime, and
snd_pcm_oss_init_substream() defers parameter setup (runtime->oss.params
=3D 1).  runtime->info is only populated in snd_pcm_hw_params(), which
snd_pcm_oss_get_caps() never triggers.

As a result, querying SNDCTL_DSP_GETCAPS on a newly opened /dev/dsp always
clears DSP_CAP_MMAP even on mmap-capable hardware, breaking OSS
applications that require mmap or forcing them onto read/write.

Either parameters need to be applied before checking runtime->info, or the
check needs to use open-time runtime->hw.info along with
hw_support_mmap().

[Severity: Low]
Can these unlocked reads of substream->runtime->info race with
snd_pcm_hw_params()?

snd_pcm_oss_ioctl() invokes snd_pcm_oss_get_caps() without holding
runtime->oss.params_lock or runtime->buffer_mutex, while another thread on
the same /dev/dsp descriptor can update runtime->info concurrently:

CPU0                                CPU1
snd_pcm_oss_ioctl()                 snd_pcm_oss_change_params_locked()
  snd_pcm_oss_get_caps()              ...
    snd_pcm_oss_get_caps1()             snd_pcm_hw_params()
      runtime->info & ...                 runtime->info =3D params->info
        <-- data race

This creates a KCSAN data race on runtime->info and allows the two flag
checks to read inconsistent values during concurrent parameter setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D6
