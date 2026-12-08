Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741666;
	b=wmxDd/nuvRfVJWRIqMlUXYZF18YcYmqByCwMNghqpDxyi6JMdlt9dSpo75w2fJCUnwab
	 UGZBqdJi+V3MWEVBKZ998SHyckDrPsYZrkVkFknncjZ2DNzAh5ud6ejwGmPuOCddYHdR/
	 7GYXR/ZIIhIlgiNYaGu30/OJJPVFCAoBG4U6/udq1K3DDVwdM108PXAgvbIGheAslCND3
	 anRiSjbt4ZbzXVJefFjfVtmpn4QI+Ye9EW4l6ORh9lvJ6MTi/Rn9XJ+PIchIUcRHquR20
	 6icsAQG/UmW2KOHe74hK5HL4+kt9EGOQKwvOgVR91770BRuYKstbLZmYgPyiGoye7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LjTxiZbptZjGnIDV0dQH6UeYsT0tC90OfIDY3Yt5NFw=;
	b=CZV2jBLWxKq0Dp9Y4A08ZWX7FWQoVIhrxM7nCPW0vqjksmrtM5USPGlcPJBgdyj60EbR
	 cwjiySpWOJ3EPCUOXWAJsvgWU1lTWNmi/sF1RygLVT3PLGEqkPZAXPwlbH0kpWcu76vZw
	 D+o5Nz+TfC0Z6IUGXqDz/A7K2anyab09I5j7WP0hkHQtFUVVZDhNq/egMgK/tXV+MmT1Z
	 n5cpMEyFJtuutjE5NfQV2QcIYaTmhmZ+JekLotU2cLHrjLAcWtvVBaD1qzrJh2DaNgiCg
	 GB615qofVGmG/zdQ17+Xvh9uB8+Ugg6Egt/CXouTGFjwdE6URZxscECGuugKdkrH1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCAATQfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF2A606A681
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCAATQfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CB61F00A10;
	Tue,  8 Dec 2026 14:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741665;
	bh=LjTxiZbptZjGnIDV0dQH6UeYsT0tC90OfIDY3Yt5NFw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DCAATQfuzkGYIeD1QesRrCiEhGtuVxidI4mFedwMjNrGjdTu2DG+w0UeeY+Pj1BoK
	 NFhAsqnl0bNNa6f8l+eMQzmwXLBPaXHmxPtxUCBAZ//gP+HXJK8XOU3jWi4xZbXcjy
	 nGjQhUKgm6yWibeqxlLfat+qGika4Ayu3lfCQyk0uDHcb69/SurCJlNzeElitwcrr9
	 mWNoWOEVQd4Q648LZjOCnoKuj2Bmlh475Iz4fZne1xmW7ZuDyA/ma2DEnsxY+Yxc4e
	 IX7dBqzMAjADDJluEXbLmFJ6s1lb7Lq8yLyrQoc03nRzmIVbaVUjJEVJJxIBDdLyao
	 LIVV5zcvzfv6A==
Message-ID: <sashiko-outbox-256809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/11] ALSA: pcm: oss: Fix races at preparing
 substreams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-10-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-10-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:54:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: leaked params_lock on error in
  snd_pcm_oss_get_space()
--

commit e88dd7926c3f71c193f5cf1aa04ac26d1d38b24d
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix races at preparing substreams

This commit widens runtime->oss.params_lock coverage across OSS PCM
preparation and ioctl handlers, replacing snd_pcm_oss_make_ready() with
snd_pcm_oss_make_ready_locked() and converting several locking paths to
guard().

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 371c4ac30c820..4af539733582a 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2294,10 +2268,12 @@ static int snd_pcm_oss_get_space(struct snd_pcm_o=
ss_file *pcm_oss_file, int stre
>  		return -EINVAL;
>  	runtime =3D substream->runtime;
> =20
> +	mutex_lock(&runtime->oss.params_lock);
>  	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params(substream);
> +		err =3D snd_pcm_oss_change_params_locked(substream,
> +						       !!atomic_read(&substream->mmap_count));
>  		if (err < 0)
> -			return err;
> +			goto unlock;
>  	}
> =20
>  	info.fragsize =3D runtime->oss.period_bytes;

[ ... ]

> @@ -2336,6 +2312,10 @@ static int snd_pcm_oss_get_space(struct snd_pcm_os=
s_file *pcm_oss_file, int stre
>  		"pcm_oss: space: bytes =3D %i, fragments =3D %i, fragstotal =3D %i, fr=
agsize =3D %i\n",
>  		info.bytes, info.fragments, info.fragstotal, info.fragsize);
>  #endif
> + unlock:
> +	mutex_unlock(&runtime->oss.params_lock);
> +	if (err < 0)
> +		return err;
>  	if (copy_to_user(_info, &info, sizeof(info)))
>  		return -EFAULT;
>  	return 0;

[Severity: High]
Does snd_pcm_oss_get_space() leak runtime->oss.params_lock when
SNDRV_PCM_IOCTL_DELAY or snd_pcm_oss_capture_position_fixup() fails?

sound/core/oss/pcm_oss.c:snd_pcm_oss_get_space() {
	...
		} else {
			err =3D snd_pcm_oss_capture_position_fixup(substream, &avail);
			fixup =3D runtime->oss.buffer_used;
		}
		if (err < 0)
			return err;
	...
}

In the !runtime->oss.prepare branch between the two hunks above, a
failing SNDCTL_DSP_GETISPACE call (such as -EPIPE on capture overrun)
returns directly instead of jumping to unlock.

Leaving runtime->oss.params_lock held deadlocks any later OSS ioctl,
read/write, or file close (snd_pcm_oss_release() -> snd_pcm_oss_sync())
in uninterruptible sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D9
