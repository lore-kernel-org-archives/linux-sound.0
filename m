Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669049;
	b=uetTzyw3XKsBUouX1av6CU+Leb7yHNOBVjoRlQrMu2T1grPo5+UN6GKoifEU8RuXjdp6
	 +gVM1F7mKPOdHU/aL5quyVQeGcC/DtQFk0p9DfA3kvjl1BbIINns2cZOWrERTIv8Nv1S+
	 fVBNbyyR8A2xnYYeEZ7lADl8fB892FHrCnUFmkfxfYs/a0Myw4+Kf3ZwMq3WLWlWBn8hY
	 ncUqEcYtcCJCTUvLrB6ct/9D5s9qFEt6FMeikHa8lA4rSYZ+3d1JGdBZWRQFKIIlJ0+Ng
	 qECDICOsNCpN/xEzJJVvjvJA0BVA6bLaEAYKgM4euRTFJ6iG0fr2GWL+dHGDQosuTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2zqQxlSp9H5hDimxac5l0fPcuQa3GTZEB8dgy6EF+5w=;
	b=sM7O7wa1KSMwFP2o56ZWeZTHHcrvMbxN5NWvuv94jGAijm2AhKOX+pxitNyYOSNTi6yf
	 3ww1E01bGQC3pB5BR7W7Jmjb3aUx91lwcRMw9zOBJhYJCYD3uVe71Lil+vfkpe+9/VHEx
	 hhuiLLogZJ4wVZWjdAkHxt0xQp4vZ8EaLc2DNoPI2Z6UUMpfwbte2Ngk3awFRLtwqQb/A
	 OpqVIQ3fOCkDt0vNys2IiCZNAIA3wEBuoWYhu1Kra86hvSz/jo+uQpD7To63r+P7q9G/p
	 avPY8TflzbA/7C+rjB6frTrJfq+nUOGVdEm7ziV6cP5nZDwfVTbbRUwCTg5eQBYkiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd191RJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA051606A336
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pd191RJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FB31F00936;
	Mon,  7 Dec 2026 18:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669048;
	bh=2zqQxlSp9H5hDimxac5l0fPcuQa3GTZEB8dgy6EF+5w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pd191RJXy3tskpgi6LEauvRQeL1skaqiLz5Z680uR3dFM97eP9TczSEvbWiq/ZNWr
	 qHEIM4AQJ3ZbyEMhtXDYRq6B7590x1hSWgqTccFEmvC+H8tSTJwr+M71ItXmWUd3W5
	 vIddoWu/Zfm/rna5d65Bk+q9h/CGymKukumI7Ml1aGjUKkasa7bKps6+1LIBYyePLI
	 n4nZmqU1+BBWeaB7QSZKeh/lED7UrTRbrtiot/2CNkBUL1k16iZVrzaMDKkZjqgYJa
	 i/TFt+vqJ5rg1MSKrjf/6OoCtI/vs6UCVeVPWQ7lVmtkBpFVwoWZoMaGhfWseFVv1q
	 T1r/TYCJ/NZ6w==
Message-ID: <sashiko-outbox-254771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/12] ALSA: pcm: oss: Change runtime->access
 properly on mmapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-8-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-8-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:44:08 +0000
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
- [Medium] ALSA: pcm: oss: stale plugin_first check in
  snd_pcm_oss_mmap()
--

commit 54b26e48b288886ce5026aaea9c9bd0ada9495b1
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Change runtime->access properly on mmapping

This commit updates snd_pcm_oss_mmap() to reconfigure parameters through
snd_pcm_oss_change_params_locked() with a new in_mmap flag instead of
overwriting runtime->access directly, and moves the
runtime->oss.plugin_first check ahead of that reconfiguration.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index df33aa23bfa02..2a70c90119f89 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -3002,11 +3003,6 @@ static int snd_pcm_oss_mmap(struct file *file, str=
uct vm_area_struct *area)
>  		goto unlock;
>  	}
> =20
> -	if (runtime->oss.params) {
> -		err =3D snd_pcm_oss_change_params_locked(substream);
> -		if (err < 0)
> -			goto unlock;
> -	}
>  #ifdef CONFIG_SND_PCM_OSS_PLUGINS
>  	if (runtime->oss.plugin_first !=3D NULL) {
>  		err =3D -EIO;
> @@ -3014,13 +3010,21 @@ static int snd_pcm_oss_mmap(struct file *file, st=
ruct vm_area_struct *area)
>  	}
>  #endif
> =20
> +	/* re-setup params: access is changed to MMAP */
> +	runtime->oss.params =3D 1;
> +	err =3D snd_pcm_oss_change_params_locked(substream, true);
> +	if (err < 0)
> +		goto unlock;

[Severity: Medium]
Can runtime->oss.plugin_first be stale here when runtime->oss.params is
still set?

On a full-duplex stream, snd_pcm_oss_set_rate() sets runtime->oss.params
=3D 1 on capture before snd_pcm_oss_get_active_substream() applies playback.
If playback fails change_params (for instance -EBADFD while mmapped),
capture is left with pending params and a stale plugin_first.

Calling mmap() on capture then either spuriously returns -EIO when the
new parameters no longer need plugins, or skips the -EIO check when
plugin_first was NULL and runs snd_pcm_oss_change_params_locked() with
direct =3D 1, silently overwriting runtime->oss.{format,channels,rate}.

Resolving pending runtime->oss.params with in_mmap =3D false before testing
runtime->oss.plugin_first would ensure the check sees current state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D7
