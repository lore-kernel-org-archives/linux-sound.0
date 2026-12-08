Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770635;
	b=2aVLVepTJMxEEqxRDON2pPKbNX/q0Ck6BRP0lmkBmA9PtwPFACzmhci9RpR5gw8gV4vC
	 rAuBp8d2ejsi2StVLS2HX41gdJvMJ6eq223PKnX5Xa+Svj7sOXte0YB5HQNznEe5tizPB
	 kfeqSrwyzdsVG34mwnBBHZYRIhVGkz8BQPRO96NKttrG263M8eMbOfF/TR2sYxrtd3r+P
	 ivT6LTLSmrIw6dQ42QEW9CU2A0JpVcQ0996wgscgPvplPH9bdS/2VaQSKLwMx6ttApSj3
	 s07RUQ5JQGIgm2INQwNoR5ry2M1ZEjWGVlnx90tWiZUPwGX+7tEVzcmAujMaSCuES5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ri1KYV9U2e8fqeBy01pMc3BccaTDKb3P869ZnEscdH8=;
	b=aYD9dlxGbm8hw5W4ypQUSsIaB3J75/4FRfMGuu7f7KoCrjA5cjpltqT0PgFxzbQbTIoh
	 prQMgeCUfZyq3Lg8NST01XMaTJe9igNhPuSTcg2ChCWYfFR3aySquHIgvDDieWdu79v1N
	 931wPRvwRY62uSaNocWExJVnofC/1f8khuZCJr3lMObg1uS+kO+hbIlFj/irHB2GaZAUQ
	 IazAMXEdH+Qok0i5uXdMK2M00tHu1xdRlOrFCvOx8/+NyFk2YTe3oVwJPt0tn2XaVyuU0
	 ZmwxtX4RGuybS3fDsojAoJ3MEAwSmQCkXSAqMNf+qTaon6YwDpIqUReZmCoXEBHQHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiQxIz7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084D7606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiQxIz7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8934F1F0092B;
	Tue,  8 Dec 2026 22:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770634;
	bh=Ri1KYV9U2e8fqeBy01pMc3BccaTDKb3P869ZnEscdH8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IiQxIz7c+0sk6PVvSZ8eGELacSuishxGTlNNy6jKYmQYTGTeFHzC8QdGL2Fl0u8F1
	 G+FF5cU92ol+HIuVXhI9+yPMu94d0yzYi+I44fL8NXMhOHgCFcX/KNc9/1iX/cQjY4
	 ksCVU/aadgIr1nQpSae/7LTE3mQAFISC5RFmu7gG38gTDK2ZI2It5TSEcv28k4CAIX
	 RpEJgvi3rGE499/218+0TsSM5sO/XmJ4nYFOupk1WKUgaUIx5702gHEtKww6T6WXfd
	 2kNE0RCH+U6itw6R/P+otZEUXoCo7vCcYfc/2Klhk6IaFugsLxIHSLlGbAXEW7qYiI
	 mbjZ+06a3eXOw==
Message-ID: <sashiko-outbox-257648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/12] ALSA: pcm: oss: Fix locking in
 snd_pcm_oss_sync() around writing out
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-13-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-13-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 22:57:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ALSA: pcm: oss: playback sync error drops capture in
  snd_pcm_oss_sync()
- [Low] ALSA: pcm: oss: commit message contradicts diff in
  snd_pcm_oss_sync()
- [Low] ALSA: pcm: oss: missing Fixes trailer for snd_pcm_oss_sync()
  deadlock fix
--

commit 774d9ccc3b1e0a2cbe04b15d70f53c11ff3e3b47
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
>
> snd_pcm_oss_sync() performs snd_pcm_lib_write() and
> snd_pcm_lib_writev() for writing out the pending data, and this could
> lead to a potential deadlock like other writers.
>
> Protect the buffer access while the whole sync operation for playback,
> and unlock before the snd_pcm_lib_write*() calls properly.
>
> Move those writes to outside the locking, too.

[Severity: Low]
Does the commit message still match what this patch changes?

The message refers to unlocking before snd_pcm_lib_write() and
snd_pcm_lib_writev(), but commit "ALSA: pcm: oss: Use
snd_pcm_lib_get_and_xfer() for snd_pcm_oss_sync()" already replaced those
calls with snd_pcm_lib_get_and_xfer().

It also mentions protecting buffer access across the playback sync
operation, though runtime->oss.buffer_lock was already held across that
block since commit "ALSA: pcm: oss: Fix races at preparing substreams".

> Reported-by: sashiko-bot@kernel.org
> Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This fixes a pre-existing deadlock from holding runtime->oss.params_lock
across the blocking silence writes in snd_pcm_oss_sync().  Should this
include:

  Fixes: e3a5d59a17e9 ("[ALSA] Fix races in PCM OSS emulation")

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 9814a5bc45ab8..5d48310c74aad 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c

[ ... ]

> @@ -1688,34 +1689,37 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_fi=
le *pcm_oss_file)

[ ... ]

> +unlock:
>  		mutex_unlock(&runtime->oss.params_lock);
> -error:
>  		mutex_unlock(&runtime->oss.buffer_lock);
> -		if (err < 0)
> -			return err;
> +		result =3D err;
>  	}
> =20
>  	substream =3D pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
> @@ -1732,7 +1736,8 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file=
 *pcm_oss_file)
>  		runtime->oss.prepare =3D 1;
>  		runtime->oss.reset_count++;
>  	}
> -	return 0;
> +
> +	return result;
>  }

[Severity: Medium]
Should a playback sync error still return early instead of falling through
to the capture substream?

On a full-duplex descriptor, if SNDRV_PCM_IOCTL_DRAIN is interrupted by a
signal (-ERESTARTSYS), execution now continues into the capture block,
which prepares and drops the capture stream, discarding captured audio and
resetting capture state before the syscall can restart.

In addition, any error from the capture block overwrites playback's saved
result, while an interruption on runtime->oss.buffer_lock still returns
immediately without touching capture.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D12
