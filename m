Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855822;
	b=wIQv1s5cQSZnJohizx4Z5osq6RMIBwuVO+Nz3ufbDScJFGM1uzr+qsL6ocXzrtNnazLE
	 06GDDnuN3PTjKIfkWR1tdJJmvfkv7KUWgS3sSsG2OXfOESzWsNFCagXnjER5hNpFWOELa
	 u1cyphUl/6D6i3FmGwWaZ4xEhK5L0LO6kMfWm6mCrcZt3m/afFJZtq4F5IJm2O/A7dbhM
	 E7SSm7nfK124ZKIw3PfRm49PFHVTNr4HQsHroZrthRz75cZUtaAS+VMuHPMY222cGQXg0
	 /eoJOlfhP/fVM5R5ZE4uEhD0PfzdToNGWA6sTpTvJju58Xzqap31m/muuuOGnBMJn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aQnV8odJ0eMFeO5Bd69gDhIVfbbEK3lG2hP+WuP8nw0=;
	b=XRpHcooJFgPzEjT0+vsZpTUIkIN2KzsYAUWO2I0pn4PAHoixrR3PX705J/ouDOEwcAIf
	 twn29mKxOCgdjNDQ+iDGuIwZrTn6gudvtITm6oNZw1E1TJF6bmmXl1D5RzGOwRwn2d0x8
	 //fQ6Uukajxv3X3WdNzxtgNslmt7gYw6/MfLiu0ii2dexcHl21y0EIY9z3+WwwIooY5kQ
	 US+ElAFNt98zFhQicq3caigXYJ/LrGqKcy2bMB73JxCflq99qBowmzkmTYoEGRqLd0OdV
	 tUSPyH3PqrA5DsChu027c7Emoalm6i9W7TqXmOYa4XI0YYzat5mkfUJgD892Ha9ITeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwUM7Roi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D79E606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 02:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwUM7Roi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871521F000CA;
	Sat,  2 Jan 2027 02:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855821;
	bh=aQnV8odJ0eMFeO5Bd69gDhIVfbbEK3lG2hP+WuP8nw0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwUM7Roi+P0QQiucL8ns7n4MIaSj7+hRnu3Km0JzaL8NZTN0LHwtOpQQAI52PXKS8
	 6Osb8go8Xh9h/VPsAOV5x2Or4MYYIgpf3tclwqDdoAwz+vMWkGLSak02cHx6/oEsTT
	 jGfBmJdasRx0dlOBIDUl3mvp3O88BJ6pMnZdy8MQFVoJ0cZLSjV9+Ba+9HlXWI1yec
	 foU61PBxpXCngFLbh0Ti8gThY1DMFAEfbtAIiPQgR0v3IRItPYgh0zBKue6mskJEq+
	 yI2DlwSV6rnh090uFH5Zvd6+cjZ0Uh0aWz0JZdZl1xG5i4GgdZ/ECZSHjkAoeZJIKY
	 AmJHpW4+zILmQ==
Message-ID: <sashiko-outbox-295133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a
 global timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chase Fiore" <chasefiore@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
 <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com>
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
Date: Sat, 02 Jan 2027 02:10:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: aloop: loopback_snd_timer_constrain_period() rejects
  32-bit periods
--

commit 708c6fcb26a70461b4209ed4c5c2ed0ae2bb1d26
Author: Chase Fiore <chasefiore@gmail.com>

ALSA: aloop: Constrain the period to the tick of a global timer

This commit constrains SNDRV_PCM_HW_PARAM_PERIOD_TIME to the resolution of a
global sound timer and requires an integer period size when opening a loopb=
ack
cable.

> diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
> index 824d320b665bf..1ef1222e3cc4c 100644
> --- a/sound/drivers/aloop.c
> +++ b/sound/drivers/aloop.c
> @@ -1372,6 +1372,39 @@ static int loopback_snd_timer_open(struct loopback=
_pcm *dpcm)
>  	return err;
>  }
> =20
> +/* One tick of the sound timer is one period, see
> + * loopback_snd_timer_check_resolution(). Let hw_params know that.
> + * call in loopback->cable_lock
> + */
> +static int loopback_snd_timer_constrain_period(struct loopback_pcm *dpcm)
> +{
> +	struct snd_pcm_runtime *runtime =3D dpcm->substream->runtime;
> +	struct loopback_cable *cable =3D dpcm->cable;
> +	unsigned long usecs;
> +	int err;
> +
> +	/* The resolution of a PCM timer is the period time of its stream,
> +	 * which may still change before this one is started.
> +	 */
> +	if (cable->snd_timer.id.dev_class !=3D SNDRV_TIMER_CLASS_GLOBAL)
> +		return 0;
> +
> +	usecs =3D snd_timer_resolution(cable->snd_timer.instance) / 1000;
> +	if (!usecs || usecs >=3D UINT_MAX)
> +		return 0;
> +
> +	/* The resolution is rounded down to nsecs. The range of one usec holds
> +	 * the exact period time and is shorter than one frame.
> +	 */
> +	err =3D snd_pcm_hw_constraint_minmax(runtime,
> +					   SNDRV_PCM_HW_PARAM_PERIOD_TIME,
> +					   usecs, usecs + 1);

[Severity: Medium]
Can this [usecs, usecs + 1] period-time window reject previously working
configurations on 32-bit kernels?

snd_pcm_timer_resolution_change() computes runtime->timer_resolution in
unsigned long arithmetic and halves mult to avoid overflow:

sound/core/pcm_timer.c:snd_pcm_timer_resolution_change() {
	...
	while ((mult * fsize) / fsize !=3D mult) {
		mult /=3D 2;
		post *=3D 2;
	}
	...
	runtime->timer_resolution =3D (mult * fsize / rate) * post;
}

On 32-bit kernels, halving an odd mult and scaling the truncated quotient by
post can put runtime->timer_resolution more than 1 us below the exact period
duration, while SNDRV_PCM_HW_PARAM_PERIOD_TIME is refined in 64-bit
arithmetic by snd_interval_mulkdiv().

For example, at 44100 Hz with a 65536-frame period,
snd_pcm_timer_resolution_change() computes 1486057984 ns, whereas PERIOD_TI=
ME
is in (1486077, 1486078) us.  A userspace-driven global timer set to
1486057984 ns now constrains PERIOD_TIME to [1486057, 1486058] and fails
hw_params with -EINVAL.

Setting the timer to the exact floored 1486077097 ns passes hw_params, but
then fails loopback_snd_timer_check_resolution() with an xrun on the first
tick because 1486077097 !=3D 1486057984.  That leaves no timer resolution t=
hat
can make these previously working 32-bit configurations succeed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101205639-aloo=
p-period-9a6685ce811f-0@mail.gmail.com?part=3D2
