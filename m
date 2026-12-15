Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356189;
	b=o8hw9qb8GKY7BkHdE5YPOrJLkAdPNU8nNP+w4KgCEgOr439QHvLs6K47qD0oNQBp8A5p
	 57fuWHiTy4/oK6P+ZRwIZpSHewtD9/rq3R+ZwhosEBXiNuJYDKz1/mBvWPk+aQRzNKWDA
	 mvomdkL6cXoxS45/E2nUf3LKRe0I/r7wTbkMk17l6Ka/G/D1+hHf9+fVRlRickBeRGcn+
	 UKpieUiD1n5DvqqZ6wi2/poKKaWzZiVRzUQbhMFP05YnSqASdQv/hmpg4nebVAtjae20z
	 129g1uOgPhNvqVfYl7qzEtRG5m8LN5LTnzsYZmMgaw2h10cLpUnYsyygapDeVntukGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cM6IkJpxet3m0OFqeiixMtQrMiQ9DK6g8Oyp8aiHPVY=;
	b=DXzKMN1fZ6Ai3Qdc7v5D6ISLCLukgKKKAAy5+XToS2ZO/zMzaWtaddrkvPQytMOtDfSx
	 TDVlXJfHFf/2/tR/928zUpvXLnB7MbQF+AOKjVnZCSDBfog2p1Sei7NYvd8HxT07yhnul
	 lsZEx+lGywHRJN9T/JQzG0HG/md3d1PnxWY82r5PZUzfbNQxqe0gwJaEKtDhBWnbkeoKZ
	 dBqYnVuomUnnj6CrqaUAr8KqPGa4AM4ByMbMfWP5EATafd/n6Clm0Ou7AhYssYxyjZoIu
	 Ld0rkCGHVjopP5enkIzbXSmL4RLjcQ9uQovAVHd/6X3HIrPJij0K3/pJYWVEAD2S52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5rk3qi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9841606A687
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 17:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5rk3qi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A221F00936;
	Tue, 15 Dec 2026 17:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356189;
	bh=cM6IkJpxet3m0OFqeiixMtQrMiQ9DK6g8Oyp8aiHPVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5rk3qi1mqEfggqMA70aeKiXLKPIvS2xzxfPtpxoqPguYvLPMhiVhfU9WaISRr4M+
	 +unCUQxn1udJx0tJhXWVPbeH6Q6A4qPqLAS6QidI5YJI9yqLaIIaYThY3BI42Ofo0n
	 p/4v/xh0Kiw4eS4qAMVHd0kQLPZxbJA3gOjxiUytym7wP327BoV+EyOl7PNsSOFO08
	 NU4ezrclze6c02ECKFq0Id1CAgbDeJ8RsNFdoow2f+6rMSld29GJoRIfnTzezx4PJa
	 rrGsXGG3rTraj7c95AC1P9hHUT5YAf2lXusFzd2BL8c4E2V8KBxKSdv7RgYyD1p0Fl
	 cIex9eYyMHksw==
Message-ID: <sashiko-outbox-271170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/ca0132: Don't unblock a jack report for a
 newer plug event
Reply-To: sashiko-reviews@lists.linux.dev
To: "J Sangster" <jdsangster24@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215172308.3319961-1-jdsangster24@gmail.com>
References: <87zeu63g4o.wl-tiwai@suse.de>
 <20261215172308.3319961-1-jdsangster24@gmail.com>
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
Date: Tue, 15 Dec 2026 17:36:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/ca0132: delayed_work_pending() races with suspend
  cancel
--

commit cc09280e008d7ed5452354d7807e8db24359c37b
Author: J Sangster <jdsangster24@gmail.com>

ALSA: hda/ca0132: Don't unblock a jack report for a newer plug event

This commit adds a spinlock to serialize hp_callback() and
ca0132_unsol_hp_delayed(), keeping headphone jack reports blocked when
unsol_hp_work has been queued again before the running work finishes.

Link: https://lore.kernel.org/all/sashiko-outbox-268451@kernel.org/

> diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
> index 252e2c14dff49..25be0e1c36ec3 100644
> --- a/sound/hda/codecs/ca0132.c
> +++ b/sound/hda/codecs/ca0132.c

[ ... ]

> @@ -4914,13 +4916,22 @@ static void ca0132_unsol_hp_delayed(struct work_s=
truct *work)
>  	else
>  		ca0132_select_out(spec->codec);
> =20
> -	/* hp_callback() blocked the report of the jack that had the event */
> -	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
> -	if (jack)
> -		jack->block_report =3D 0;
> -	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
> -	if (jack)
> -		jack->block_report =3D 0;
> +	/*
> +	 * hp_callback() blocked the report of the jack that had the event.
> +	 * If a newer event queued this work again meanwhile, keep the reports
> +	 * blocked: the next run selects the output for it and unblocks them.
> +	 */
> +	spin_lock(&spec->unsol_hp_lock);
> +	if (!delayed_work_pending(&spec->unsol_hp_work)) {
> +		jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
> +		if (jack)
> +			jack->block_report =3D 0;
> +		jack =3D snd_hda_jack_tbl_get(spec->codec,
> +					    spec->unsol_tag_front_hp);
> +		if (jack)
> +			jack->block_report =3D 0;
> +	}
> +	spin_unlock(&spec->unsol_hp_lock);
>  	snd_hda_jack_report_sync(spec->codec);
>  }

[Severity: Medium]
Can delayed_work_pending() race with ca0132_codec_suspend() and leave
jack->block_report stuck at 1?

ca0132_select_out() and ca0132_alt_select_out() drop their runtime PM
reference before returning, so suspend can invoke ca0132_codec_suspend()
concurrently with ca0132_unsol_hp_delayed():

CPU0 (kworker)                    CPU1 (suspend)
ca0132_unsol_hp_delayed()         ca0132_codec_suspend()
  ca0132_select_out()               cancel_delayed_work_sync(...)
  /* drops runtime PM ref */          __cancel_work(...)
                                        try_to_grab_pending()
                                          /* sets pending bit */
  spin_lock(&spec->unsol_hp_lock)
  delayed_work_pending(...) =3D=3D true  <-- skips clearing block_report
  spin_unlock(&spec->unsol_hp_lock)
                                        set_work_pool_and_clear_pending()
                                        __flush_work()

try_to_grab_pending() sets the work pending bit without unsol_hp_lock, so
ca0132_unsol_hp_delayed() sees delayed_work_pending() as true and skips
clearing block_report even though no newer hp_callback() queued a run.

Since neither suspend nor resume clears block_report, headphone jack
reports stay suppressed until another plug event completes a full 500 ms
cycle.

While cancel_delayed_work_sync() waits in __flush_work(), the work item is
also disabled, so a concurrent hp_callback() during runtime suspend sets
block_report =3D 1 while schedule_delayed_work() silently returns false.

Tracking pending events with a driver-owned flag or sequence counter under
unsol_hp_lock instead of checking delayed_work_pending() would avoid
racing with workqueue cancellation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215172308.3319=
961-1-jdsangster24@gmail.com?part=3D1
