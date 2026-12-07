Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671767;
	b=lPiMmNN5WKC6oH5BYoBNjkrQFZOWlR/2g1vHVFXVJ6TCz6OZxyZnzIuPH0K5PB9IVCwM
	 PY4R8YRHzOXr5RLqXsWz+ejV3HUZplb4GAxkOV/JeDQaLI27UJlUYiKDrnlrYRTXCSLdS
	 55qEdHjlqoZDfbPITCqjvSWv52bu2OtEnTERpyYjwWR2QIQ2uMQXu9eS6v/Kpn+s5LoEa
	 c8HFs8nh4kRIxdZisWRDcaF+8FuTRPy4X1zgfd1mw/71VfTwjVyU8eWAagLdizlDlrvzC
	 w5z0HCXefgb/l47/TG/A8Nqf4D4X25bJiqJbFH3GFoDUdvQuox8yk2mqFHUUKppx/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7Aodnhj3Dr1CrR9CEHxFPNc0uGA4KIl2hkr+VtK1wKQ=;
	b=PRr1Uwt5K8+PHdLYcz+bO7Ne8znJMfIIZIeyJhH4GKKYXLWGartVYoAKH1wQs9iFPe4p
	 KcIaZumkRbMYfVXMKW6t5X9BertO0hTx7tGoZTiHZqD0npwCb/Ul6tJaiBTkFLFTsAzii
	 BZs43o4EIUeArSxHUg6xNhjkm/TRfXTnD0skOX8PXwTh0bNj6/Tkw2lHfHT3A7W9unggE
	 3tFA931SbWSQDGtFtTSPHEMo23NGpmJsRS/0Byn63YsjWEpKBVzml+BYUW+DgH5AmD9Gv
	 OLj35yFEV7hbFNkJcjeJ3kAC1ivCWrXONU7mZ8/xzjLwnxWmIjT5OEKh8UPf4DLeiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQM81NKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6CC606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQM81NKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71EBB1F00936;
	Mon,  7 Dec 2026 19:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671767;
	bh=7Aodnhj3Dr1CrR9CEHxFPNc0uGA4KIl2hkr+VtK1wKQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WQM81NKnwV5Nony9aR6vEKSJpMxnXUl2/4t6g13Hg5A9C00b1Di12jAsCqsGqwyde
	 TGWLQuKdGZEmCAEwtPH9a9MjsUor8+JhC0CBpQOV6tawWFSR50stJ3EMbEauFcNw3l
	 nlazq8iPwkNIIjinGnTXRO7wiT4mA/BhZbJyiuBStEBFt0NfC3Jcm3NBlIhjBXN53H
	 fcMN0L+UtlL47G99k1CzELAgw4r2WIHUJPayPkWQKTuBH+4QXHmBSYmmtW2LDQFDnK
	 sVvvW0Y3MqFf8rgxmCb0QHNn39rfgnEsd75cvPwog2Ivybdds8snQX/Q9ySlhOkyX/
	 Nms3qTAuGZ/WA==
Message-ID: <sashiko-outbox-254889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/12] ALSA: pcm: oss: Fix races at preparing
 substreams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207152546.2367344-10-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
 <20261207152546.2367344-10-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:29:27 +0000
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
- [Medium] ALSA: oss: nested params_lock lockdep splat in
  snd_pcm_oss_set_trigger()
--

commit a9a8467effe8aa475ccbfed4c44143e538cb3aaa
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix races at preparing substreams

This commit widens runtime->oss.params_lock coverage across OSS PCM ioctls
so that parameter changes, stream preparation, and trigger transitions
execute under a single lock, and replaces several mutex_lock_interruptible()
calls with guard(mutex).

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 707d4ccb94bda..71f9473caea71 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -2136,24 +2099,28 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm=
_oss_file *pcm_oss_file, int tr
>  	psubstream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
>  	csubstream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
>
> +	if (psubstream)
> +		mutex_lock(&psubstream->runtime->oss.params_lock);
> +	if (csubstream)
> +		mutex_lock(&csubstream->runtime->oss.params_lock);

[Severity: Medium]
Does locking both psubstream and csubstream params_lock here trigger a
lockdep recursive locking warning on full-duplex streams?

Both playback and capture substreams initialize runtime->oss.params_lock at
the same mutex_init() call site in snd_pcm_oss_init_substream(), so they
share one lockdep class.  When a full-duplex O_RDWR device handles
SNDCTL_DSP_SETTRIGGER, acquiring both mutexes with plain mutex_lock() hits a
possible recursive locking warning under CONFIG_PROVE_LOCKING, disabling
lockdep for the rest of the boot (or panicking with panic_on_warn).

Using mutex_lock_nested(&csubstream->runtime->oss.params_lock,
SINGLE_DEPTH_NESTING) for the second lock would avoid the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152546.2367=
344-1-tiwai@suse.de?part=3D9
