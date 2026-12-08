Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766888;
	b=lmP+JIjZ9mZQWMIL/uF6o8UVjtGYdJBMNY7ZGfnSHbjRYksUexMVG8lnGcSA1eMlmxOP
	 zPSyww+1KnPEkM9lwIn24Cqyg2kBFYh7dQUQda9uVTNtEfbE2pFqOfuAj8eidBDI6U4nM
	 53LwvwgZ3TMNfHu6KGwSlat0+PJGQne7s0YmLCTI7YeDNVB+N6jtVmoqD6wH7+iPDJDVO
	 9Hx1CTg8O6jJkryOC9KnVmpLppaDfGolkQ1nte6Tn5MqV1RvtTFQ664ROaCLkb94YkncF
	 SQ7Q2O8TdLlaZNuWjoA5OI6oARDQ0Qkkb34+AoIY3vhJLKX788Vn/kacDR6DdRLWSCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vnaJKDiqkaE6tnniROy9KzvHCQxS7U+UGV3Cam2Glw4=;
	b=vYDqeLrFy9Asj+VOtf5rTvcO3S/GINRXi0MiN5M7RAWOrBlWhu+hdmtHCucJx51jjHL+
	 /Xqcj+c5tBA/xUvOWwECXAPlzSSkmWlMsF60XNGe77JKn02ubfQFUJg60/MgXdRNAy+Ui
	 USyidP23UWLb/XLwVcRFjL00/YpoG+6tTlXPhwjUjy2Z7qLU5F6kyVVjs3qGh//731ZXG
	 OLbbkuOBXg/hbUM1IO1oeYChK3qGa4roHsG7RlB+K600RbVXUb9e59sL6eKv1wQA8bG/w
	 YYQkrmWPHN450IonJEFWyZ/TYD+arjilt/ZJTnjcj7D+kvu2t/OvvCxMQunVh7a50/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiAC99tq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30257606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 21:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiAC99tq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A011F0092B;
	Tue,  8 Dec 2026 21:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766887;
	bh=vnaJKDiqkaE6tnniROy9KzvHCQxS7U+UGV3Cam2Glw4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SiAC99tq8RinoFg1kfhTUcCy6C2Wk6Ulx4et3eIVQrDpY+HSrgC/E3VNQnTwiJ90f
	 rYikwRuRHL65cd6Lm1LZ+XK8lp+s9dU81OfPWL0NblraQFTLUB0mAEdjmhPMtpDAA6
	 CJQ7SgZNrUag2BHQ8hMT+Ay52t1Zqb01SnhjPUaTJ97aHcPncCNdc+KaEuNf5MG90V
	 h3kEOvqtLawZIMyxH18JrxRu/VxEeOYAeLzjwzWv8Lol//5wRIuMc1+Vs7PiQGhWT6
	 PvTT964ziPoJosCAtlJvfs18/DDTJUvttwsIt5s1aWYdgNYq0LJoIUkdcqgtTZxWIg
	 PKQMFj/jF9g0g==
Message-ID: <sashiko-outbox-257568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/12] ALSA: pcm: oss: Unlock temporarily around
 schedule() in snd_pcm_oss_sync1()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-9-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-9-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 21:54:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: oss: Missing reset check after unlock in
  snd_pcm_oss_sync1()
--

commit c0d1bac1f99186e5bee11ef16e18841bec352cd0
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()

This commit temporarily unlocks runtime->oss.params_lock around
schedule_timeout() in snd_pcm_oss_sync1() so other tasks are not blocked
while waiting for space in the PCM buffer.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 2f476e3f771dd..10db158793111 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1648,7 +1648,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substre=
am *substream, size_t size)
>  			set_current_state(TASK_RUNNING);
>  			break;
>  		}
> +		mutex_unlock(&runtime->oss.params_lock);
>  		res =3D schedule_timeout(10 * HZ);
> +		mutex_lock(&runtime->oss.params_lock);

[Severity: Medium]
Should snd_pcm_oss_sync1() check runtime->oss.params, runtime->oss.prepare,
and runtime->oss.reset_count after reacquiring runtime->oss.params_lock?

While snd_pcm_oss_sync() holds runtime->oss.buffer_lock,
snd_pcm_oss_reset() and ioctls calling snd_pcm_oss_make_ready() (such as
SNDCTL_DSP_POST) only acquire runtime->oss.params_lock.  Unlocking it here
lets a concurrent reset and re-prepare complete during the sleep:

CPU0                                 CPU1
snd_pcm_oss_sync1()
  mutex_unlock(&...params_lock)
  schedule_timeout(10 * HZ)
                                     snd_pcm_oss_reset()
                                       SNDRV_PCM_IOCTL_DROP
                                       mutex_lock(&...params_lock)
                                       prepare =3D 1; buffer_used =3D 0
                                       reset_count++
                                       mutex_unlock(&...params_lock)
                                     snd_pcm_oss_make_ready()
                                       snd_pcm_oss_prepare()
  mutex_lock(&...params_lock)
  snd_pcm_oss_write2(..., oss.buffer, ...)
    <-- writes stale pre-reset buffer

On the next iteration, snd_pcm_oss_write2() snapshots the already
incremented reset_count and writes the stale pre-reset runtime->oss.buffer
into the newly reset stream.  Without a subsequent prepare, it instead
runs on a dropped stream and fails with -EBADFD instead of exiting cleanly.

In addition, when snd_pcm_oss_write2() itself detects a concurrent reset
and returns 0, the loop check treats 0 the same as -EAGAIN and keeps
retrying instead of breaking out.

Snapshotting runtime->oss.reset_count before the loop, aborting when
params, prepare, or reset_count changes after relocking, and stopping on a
0 return from snd_pcm_oss_write2() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D8
