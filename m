Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670566;
	b=qDSlaiTA5QAYiX5EWPHecVH38/UejedbPQYBjsWgYOON4NiFpL//HwwzGPw1j3GeTlqP
	 9jj298P/oKJ6zwt4Dn0HAfATh3IbT/bkXDMX+WHa+j9lEvurrf24H3XKbDvAG5HZl4g5o
	 DJbu1hOoAGuFz9QfhiF/tWPWc/7IgHvJlVw5r/v31DD5geOmJAIrRkR+QOfeEJM2LFmbU
	 V245t/1r/m3K8jnX+9TebQUL+zx2RfKcLCBM8z1rzR8sJg/r3KCbL1gmlWuZAlzMWdStW
	 smDf00PlFyMScsIZkdgUogwUIO5uGY5UHNCl3q5OL1eiCNljuJtLBjaxyY50HnSU7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=I52RoVNIl+4Wc2qNNEnAa6QV9f64f1e9S3NmEvrxQ+g=;
	b=im7Uh3kMhp1QI0h0/NY+v98hm7ITVfooQmOz5TRZz0orE6ele1CKsOz+YvS0h5U3kMS3
	 HOp1bofh1bpST0iO9ZxCAHFMuPHu1cbWDxh2VS8s0wFPPw90ufO8lYmDsLvrG+ZHTbz55
	 LbKu5+xKqd+SrXQMWZ5IQPxhtQZN2ATbWYabfC3MQsDRauRPcp+5/ZnjuP7cpS9RZvKPe
	 XnXfkd86khOh99Wysk8vwWCZbFN7SAUzfNK7gFR96rLb7H5WTvzk4/QfnNjcchhlIYiFO
	 StT4xmS+0qlh0ioYe3mloLTGQhw4IUwisWcWF87H/rCeC5SXnYyqwtNimFmK5oHmQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sq80/fyB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B14606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq80/fyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24DB11F00936;
	Mon,  7 Dec 2026 19:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670566;
	bh=I52RoVNIl+4Wc2qNNEnAa6QV9f64f1e9S3NmEvrxQ+g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Sq80/fyBWWX0ufxg+a+xV8TBLnvdSqcdWjqx8TxseFkoCyAw2oRa82HZYd4W9oTS1
	 3AIzbdXUuTLyl4B6IJK6ZT0Ck++k6D5ND/AIIkGDSjb6B9aw657CycTaPuMpy9LFe5
	 G8tTfSl5En32vA9wO5x9U2K70VLILNKbfrJqGxQh0KjZLSs8ybhf8lrrWQ30i5miPT
	 XmPJir4BfcNVcGhQe+0prutnN5oBphmRauFASXMAy5dMhwchV24WNAlwhYDymcJo5o
	 Rw7HmQcAzyd+S5xdsVhj5htq/349dKPhODtiXt4qAxt0ErFCheGSYPXJwE3Rt3KepR
	 IMXPEzGHQoHHA==
Message-ID: <sashiko-outbox-254833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] ALSA: gus: Use snd_device_free_sync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261207163534.2395807-6-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
 <20261207163534.2395807-6-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:09:25 +0000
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
- [Medium] ALSA: gus: snd_device_free_sync() is a no-op for GUS timers
--

commit dce21be7c4e91d309ad2d4a1990b8b98ec578fa4
Author: Takashi Iwai <tiwai@suse.de>

ALSA: gus: Use snd_device_free_sync()

This commit replaces snd_device_free() with snd_device_free_sync() when
freeing the GUS GF1 timer1 and timer2 instances in snd_gf1_timers_done().

> diff --git a/sound/isa/gus/gus_timer.c b/sound/isa/gus/gus_timer.c
> index 14dcde138bc74..7b32259671314 100644
> --- a/sound/isa/gus/gus_timer.c
> +++ b/sound/isa/gus/gus_timer.c
> @@ -170,11 +170,11 @@ void snd_gf1_timers_done(struct snd_gus_card * gus)
>  {
>  	snd_gf1_set_default_handlers(gus, SNDRV_GF1_HANDLER_TIMER1 | SNDRV_GF1_=
HANDLER_TIMER2);
>  	if (gus->gf1.timer1) {
> -		snd_device_free(gus->card, gus->gf1.timer1);
> +		snd_device_free_sync(gus->card, gus->gf1.timer1);
>  		gus->gf1.timer1 =3D NULL;
>  	}
>  	if (gus->gf1.timer2) {
> -		snd_device_free(gus->card, gus->gf1.timer2);
> +		snd_device_free_sync(gus->card, gus->gf1.timer2);
>  		gus->gf1.timer2 =3D NULL;
>  	}
>  }

[Severity: Medium]
Does snd_device_free_sync() actually wait for any pending GUS timer users
here?

The only synchronization snd_device_free_sync() adds over snd_device_free()
is snd_card_file_sync(), which waits for matching mfile->data entries in
card->files_list.

ALSA timers share a single global timer minor device with card =3D NULL and
never add entries to card->files_list (open clients are tracked via
timer->open_list_head and timer->kref instead), so snd_card_file_sync()
returns immediately without waiting for timer users.

Additionally, snd_gf1_timers_done() is only reached via snd_gus_dev_free()
(SNDRV_DEV_LOWLEVEL) in the second pass of snd_device_free_all(), after
card->files_list is already empty and pass 1 has already disconnected and
freed SNDRV_DEV_TIMER devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163534.2395=
807-1-tiwai@suse.de?part=3D5
