Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079698;
	b=nhgk9QedLSt46KVIY4/K9VwAeYDWVnBkLyByt4xVghl44GNeg0AgNi8E56r/z4dvLyc7
	 F6XtazummXgCVOD0di7CZrFQGS0Yqm7L40YW+0cs1Oe27mqMQehkB697Fgba/YusT9vnH
	 PfHFBbT5J1nuk3NfkgyjpgvFFVbZexNW2f4xHTjf+AyTg65g0TUQ/Z1wyqSX6UoX0BvUd
	 EhVjLS8Ie3pTSjwzbXC2jv2ZsBxXr58PGmHEbA+JET6RnjD342lglHosr8HyV7s4fNL0r
	 wvZIast34sBkh2YtNu6c0gd/HfTRHwK5JAwMP1+fnQqxIe9DyRctI7cKJ37wclB4kOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mS5WpEY2a3PFOzo96PyUEqcQP9s7G7WgUVtqYB1B9gQ=;
	b=1z+/uaBFZDgY/hZLI59kUd4ro6maX7zwFb++lrRlicCRbhZDAMxBNRKZpSdRiJp5Z9Xd
	 MeGDt/mPpMUp1shSG/1mBkANUNiyfa4S0D9m0qr86NM/YAAt03hNXqiSGjgrWmY7YvGIY
	 nUMVPMFglgtr0Ul1xZXaA7U/P/9SY1LPZUzAA3OQTGyEV7b0rL7g3BdS72x2gs7ipeXOw
	 6aivkM62LDP9AkAWYkggW0Ww2Wk+z/M3i6QNKvzBupqaTnAq8zcUsuStD4jObp5GHf0ja
	 V45Hrd+1cQ3ERmzfuKD2GQwOwvMiXeejjxH8oVRMkJgoqhVLufaPLFRNZPEl8SfuqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9auyWRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768CA606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9auyWRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F302E1F000D9;
	Thu, 24 Dec 2026 02:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079698;
	bh=mS5WpEY2a3PFOzo96PyUEqcQP9s7G7WgUVtqYB1B9gQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=I9auyWRjE+6X1fOwBBp9+gclZ6QeqZ2NFLryK8ouXMGgGDVb5YBu2eIsYxZe+r3it
	 9dyfdHW/cuwk3ghHlLb6SOm23z/gGk/ICvR2YZpAV2Ci5H7StByYysJA2AnF/PSiJ9
	 8TT4TQ+QG2xTviJl3IeaazKqRO2XelGMByeBTtOs5XY9le1Cgz+ULBK7Z+Rrlbbfrk
	 KrneeczXK94AqdICxaJ9wN/6tHq5zO+/762ZHf9+D7/nX/Agl8Zx5kI+EYk47e6vrb
	 eqSoyz839vTG0JbMr/s/eB79pDrQoiLGEY9dAenyxm3brtSlPf/FetAj7l8RiuvNR6
	 0mMxZh79zFGcA==
Message-ID: <sashiko-outbox-286770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/6] ASoC: ts3a227e: Recover jack state after failed
 register reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224022004.1746487-2-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
 <20261224022004.1746487-2-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:34:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: ts3a227e: ts3a227e_pause() skips button release during
  suspend
- [Low] ASoC: ts3a227e: ts3a227e_card_ready() locks private card->mutex
--

commit 5a26c12d0b2c7ce8ec64b83ea28aeb8db63a6cdc
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: ts3a227e: Recover jack state after failed register reads

This commit serializes jack interrupt handling, delayed recovery work, jack
registration, and PM callbacks under a mutex, retrying non-destructive
register reads and scheduling delayed recovery after I/O failures.  It also
tracks ALSA card registration and disconnect callbacks and retries disabling
key detection synchronously before suspend.

> diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
> index dfd16ac19469f..d498346ff5dec 100644
> --- a/sound/soc/codecs/ts3a227e.c
> +++ b/sound/soc/codecs/ts3a227e.c

[ ... ]

> @@ -166,67 +187,395 @@ static void ts3a227e_jack_report(struct ts3a227e *=
ts3a227e)

[ ... ]

> +static bool ts3a227e_card_ready(struct ts3a227e *ts)
>  {

[ ... ]

> +	struct snd_soc_card *card =3D ts->jack->card;
> +
> +	/*
> +	 * Registration runs inside card bind. Wait for its final DAPM sync.
> +	 * Disconnect can take our lock during teardown, so never block here.
> +	 */
> +	if (!ts->bound) {
> +		if (!mutex_trylock(&card->mutex))
> +			return false;
> +		mutex_unlock(&card->mutex);
> +		ts->bound =3D true;
>  	}
> +
> +	return snd_power_get_state(card->snd_card) =3D=3D SNDRV_CTL_POWER_D0;
>  }

[Severity: Low]
Should a codec driver lock the ASoC core-private card->mutex directly?
card->mutex is managed internally in sound/soc/soc-card.c with lockdep
subclasses, so trylocking it from ts3a227e_card_ready() reaches into
subsystem-private state and is fragile against ASoC core locking changes.

In addition, ts3a227e_bind() registers a synthetic SNDRV_DEV_JACK device via
snd_device_new() without calling snd_device_register() if the card is alrea=
dy
registered.

Finally, the wait_card path in ts3a227e_process_events() re-queues key_work
indefinitely every 1280 ms while ts3a227e_card_ready() stays false, instead
of bounding retries or using ASoC lifecycle callbacks.

[ ... ]

> +static int ts3a227e_pause(struct ts3a227e *ts)
> +{
> +	int ret =3D ts3a227e_stop(ts);
> =20
> -	ts3a227e_jack_report(ts3a227e);
> +	if (ts->buttons_held && ts->online && ts->jack && ts3a227e_card_ready(t=
s)) {
> +		ts->buttons_held =3D 0;
> +		ts3a227e_jack_report(ts);
> +	}
> +	if (ret)
> +		ts3a227e_recover(ts, ret);
> =20
> -	return IRQ_HANDLED;
> +	return ret;
> +}

[Severity: Medium]
Does gating button release on ts3a227e_card_ready() skip releasing held
headset buttons during system suspend?

snd_soc_card_bind() adds a device link via
snd_soc_component_device_link_add(), so snd_soc_suspend() runs before
ts3a227e_suspend() and sets card->snd_card to SNDRV_CTL_POWER_D3hot.

ts3a227e_card_ready() then returns false in ts3a227e_pause(), leaving
buttons_held non-zero and pressed keys reported across suspend until card
resume completes in D0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022004.1746=
487-1-mauriziocasciano7@gmail.com?part=3D1
