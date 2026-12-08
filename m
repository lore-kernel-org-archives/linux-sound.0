Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718309;
	b=w07vB4voQ4CJnTmcdbxC1LlqO4Vo/4F6o0sfiGjE+X6gybDOwM7MGSDr2AS5ZT6tPauO
	 i8PupRsCdzlqiTf/Tsc9v/FeSqAS/UnKg92qM2Gyz61hYI4T4wDh/nhgYvnHg+w0iwSK2
	 pEWA4OmQXJPHI+NJM87BmYNr8rlPERdVXbbxKEi0Zc/TZO4VMWclmllnb1eOaCYp/3txp
	 WNR5W3SM/c4Ta0MHDehOY7//gGsf81eU347pT/EEbHpkzqGrmjBR+WZXl4nIdKb8olV3+
	 qnnd0B0t++WDJJ2JrCdgzHzJ/Vp6pWnh8Ctd29RJm2LzvheXjdynvKuYEIjMGpGeHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Qp8sfT8P1IHFmpN7aBYI3jSoUd2nfwNbnjQAU7kL6I=;
	b=baIyAdgQgwXXeYaBKqDumuqPVqSG55+U2M+1epfdAyWLw6S0IvdYwuEPHZ+9baXckLVD
	 ZqYj4q1D+m/hJjkXdJAwNJyaDs9zUmONDgAGog8QYDs+AdtWdUIHZKil/7ywdbDmeUEv8
	 Tu/4Ae5+7PIYHLalG8G+bzsnpp78B6VpaqGN2ZA95cITunn6yDjpVWBQpzjN1lXfxP/oM
	 UHJ6T/p9k74N6WqMHiJ61E9pJ+SfBJGaiu82ztC2GoCSRXjZ8u+9PeZMzBQnxy1vy0vjK
	 Oz3wHPBep2WSFrBRsz/2vCpTk/4/DmWWccjrcIafDc3ennN5wlnBBCIkh6rnnqrlgHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg+Auv0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4780606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg+Auv0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C051F0092B;
	Tue,  8 Dec 2026 08:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718309;
	bh=8Qp8sfT8P1IHFmpN7aBYI3jSoUd2nfwNbnjQAU7kL6I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xg+Auv0htUH13HdAjTMCfXhp2itAaqTPC7pTRMXDoC3K3gE11/UsbnjC0wJ5iHIa+
	 Sogo/t8vWi/IWyAPbvy1yIePndDM2BWdL3LUefaya1LcUn4ybtc1hFbocLBNobh3GT
	 YVhUi/DGM78s+93v2nSbjwwIdpYMz3O4J/29nz3ux5/pHSVCEiML+Gpl3T/BtSAqug
	 WeG0dIlyptJK2br13MfRzkJ1/rV0oWt91U+KTKiv0wNX9NKr7nD/UinHZbI29MvJbp
	 YAFk+45sYVNjEmR6LSjGRn9C6nJ759PFUM8IpEdSL2l6+/v1W6ZzmMylzPsAlU4jbI
	 euC4nCJUKp0Jg==
Message-ID: <sashiko-outbox-255975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/10] ALSA: pcm: oss: Set DSP_CAP_MMAP only when
 mmap-capable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208080939.2483722-6-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
 <20261208080939.2483722-6-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 08:25:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: oss: incomplete mmap capability check in
  snd_pcm_oss_get_caps1()
- [Low] ALSA: pcm: oss: commit message says runtime->info but code
  checks runtime->hw.info
--

commit b4e3020c7375d6b8a9aa04e1f0e3eeca4e27f485
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable

This commit clears DSP_CAP_MMAP in snd_pcm_oss_get_caps1() when the
substream's hardware info does not advertise SNDRV_PCM_INFO_MMAP_VALID
and SNDRV_PCM_INFO_INTERLEAVED.

> hardware driver.  Clear the flag if runtime->info doesn't tell the
> capabilities.

[Severity: Low]
Is "runtime->info" accurate here?  The code checks
substream->runtime->hw.info, which holds the unfiltered open-time
hardware capabilities rather than runtime->info (populated after
snd_pcm_hw_params() with hw_support_mmap() filtering applied).

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index a974a47c3f818..f03f408e5e424 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -2038,6 +2038,11 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_su=
bstream *substream, int res)
>  			res &=3D ~DSP_CAP_REALTIME;
>  	}
>  #endif
> +
> +	if (!(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP_VALID) ||
> +	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_INTERLEAVED))
> +		res &=3D ~DSP_CAP_MMAP;
> +
>  	return res;
>  }

[Severity: Medium]
Can this check still advertise DSP_CAP_MMAP on drivers where mmap is not
supported?

Checking raw runtime->hw.info for SNDRV_PCM_INFO_MMAP_VALID and
SNDRV_PCM_INFO_INTERLEAVED misses SNDRV_PCM_INFO_MMAP, hw_support_mmap()
(including dma_can_mmap()), and open-time SNDRV_PCM_HW_PARAM_ACCESS
constraints.

For example, sound/drivers/pcmtest.c sets SNDRV_PCM_INFO_MMAP_VALID and
SNDRV_PCM_INFO_INTERLEAVED without SNDRV_PCM_INFO_MMAP.  On such drivers,
snd_pcm_mmap_data() rejects mmap with -ENXIO, so OSS applications probing
DSP_CAP_MMAP attempt mmap() and fail instead of using read()/write().

Since snd_pcm_hw_constraints_complete() already runs at open time,
checking SNDRV_PCM_ACCESS_MMAP_INTERLEAVED in the
SNDRV_PCM_HW_PARAM_ACCESS constraint mask along with
SNDRV_PCM_INFO_MMAP_VALID would cover these cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080939.2483=
722-1-tiwai@suse.de?part=3D5
