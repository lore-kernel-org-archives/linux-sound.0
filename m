Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248257;
	b=gJAzJadXY26Ei7q4qo49cunrioI3Ub5Fxedqq3tlhJ9PXJ0Fr4ysTc3liHk4uotzdIcC
	 iSDHp2VJWsWwg0D4QjT0sTEcFs6M2hACROIAHm7Y6VmFaXLqfr6uar0Z6/7DZn/pJMtCI
	 b2XKGtBpbY7PS5wSnFcrEYJuOfHqM8SX8a2MQoMPPLAmvWp7XFxiZSAXORfqEu7/xk+KU
	 lG/eFQgepZAYmo5qUONqYr1GAK3gSw6q8A9hd/SKOXmx5UxF0IzO4p+hOv07Ug1N3dQA6
	 xPmQoHKRC764EO1MDDRxJ+PnD/3kBE4V9v84L8oUe0Zq8t0cebkm0c4CwAUyclnv4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tJ1QB1qMelL4w9I+egMFxJ6zQByvAkgOb9c+BbSQNl0=;
	b=VHBeDisIlc+BWIaGqxHe1rFDHJ8WPOcX2yBqJd2NrZoe9F4HpYyIw6qrdn529eWWSDsn
	 s3FU2xesFixJyT2h11ylEyE6jM97q4WQik2WUhvGmuwXBx7ALWNCX/kOADAxOrTvL/Ii+
	 d7bkZoqO4b10GwJM0OVuLn7q2gBRdjzmtrkt/P8ErcPfOTAYObSx4Dp+QPEnHXzrJ2GxJ
	 1nq21cDP5tvq3g7CNzmwMG/vSn39nCQGU18KqBv2JGXFSbUwwcTqsEVjiqGOGRD1icoyE
	 D7CssyMov0m/BUCjlfUIz4AvwRuRQX6uDRn5fBgmBR0DZSZFgSa7y4wc3P9tWtiCWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSoeSajG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA51606A695
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSoeSajG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14CEE1F00936;
	Mon, 14 Dec 2026 11:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248257;
	bh=tJ1QB1qMelL4w9I+egMFxJ6zQByvAkgOb9c+BbSQNl0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SSoeSajGLXhIMPfiAjxfSEX2x6Lchbr/rqEDH68rhThQOfn6Zq8Ar+eD73O1Bl0rE
	 nwj0kYDdTC4X7Csz09BM7VAAzSh9svnI9pK8ezxSxQwqlf1t9RltkX9wlOwXWcE/Bt
	 sT1ZCQia+lJeBD/3tyj2ceZhSCjx+rhT6hPA9a+H1ig+B+fz4qXUY4LWRsVOykRaPV
	 ZvGOhCXfFXl8dtPMktNq9J09K4UYVlnrgD1cj2uAHhg2OEQyEJhP5P2iW5EDQqb+Zh
	 kXW7zHINtXlj83nXuPFowYnMNTmjWvo6+LwIeI2BZMzXppJFMVNpxHcikV2aEZKA00
	 6PUJ1T/jUru9w==
Message-ID: <sashiko-outbox-268451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ALSA: hda/ca0132: Report the front headphone
 jack after a plug event
Reply-To: sashiko-reviews@lists.linux.dev
To: "J Sangster" <jdsangster24@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214112647.1442693-3-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
 <20261214112647.1442693-3-jdsangster24@gmail.com>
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
Date: Mon, 14 Dec 2026 11:37:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: hda/ca0132: ca0132_unsol_hp_delayed() races with
  hp_callback()
--

commit f8d7b0f1d4ffb524325fc654f6eed761620c9518
Author: J Sangster <jdsangster24@gmail.com>

ALSA: hda/ca0132: Report the front headphone jack after a plug event

This commit updates ca0132_unsol_hp_delayed() to clear block_report on
both the rear and front headphone jacks before calling
snd_hda_jack_report_sync(), so front panel jack events are no longer
permanently blocked from being reported to userspace.

> diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
> index b7c97a0793bc6..252e2c14dff49 100644
> --- a/sound/hda/codecs/ca0132.c
> +++ b/sound/hda/codecs/ca0132.c
> @@ -4914,11 +4914,14 @@ static void ca0132_unsol_hp_delayed(struct work_s=
truct *work)
>  	else
>  		ca0132_select_out(spec->codec);
> =20
> +	/* hp_callback() blocked the report of the jack that had the event */
>  	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
> -	if (jack) {
> +	if (jack)
>  		jack->block_report =3D 0;
> -		snd_hda_jack_report_sync(spec->codec);
> -	}
> +	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
> +	if (jack)
> +		jack->block_report =3D 0;
> +	snd_hda_jack_report_sync(spec->codec);
>  }

[Severity: Medium]
Can ca0132_unsol_hp_delayed() race with hp_callback() and clear
jack->block_report for a newer plug event?

hp_callback() runs on bus->unsol_work while ca0132_unsol_hp_delayed() runs
on system_wq with no shared lock.  While ca0132_alt_select_out() or
ca0132_select_out() is switching outputs, a new event on the other jack
can set block_report =3D 1 and queue a fresh 500 ms delay:

CPU0 (system_wq)                   CPU1 (bus->unsol_work)
ca0132_unsol_hp_delayed()
  ca0132_alt_select_out()
    /* switching outputs */
                                   snd_hda_jack_unsol_event()
                                     hp_callback()
                                       front->block_report =3D 1
                                       schedule_delayed_work(...)
                                     snd_hda_jack_report_sync()
                                       /* updates front->pin_sense */
  front->block_report =3D 0          <-- clobbers front->block_report
  snd_hda_jack_report_sync()       <-- reports new state ~500 ms early

Clearing block_report unconditionally on both jacks causes a data race on
jack->block_report with hp_callback() and snd_hda_jack_report_sync().  It
also reports the new jack state to userspace before the 500 ms settling
delay and rescheduled output switch complete.

While single-jack clobbering on unsol_tag_hp already existed, this change
extends it to unsol_tag_front_hp and allows rear and front jack events to
clobber each other.

Synchronizing block_report updates with a lock or checking whether a newer
event was queued before unblocking would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112647.1442=
693-1-jdsangster24@gmail.com?part=3D2
