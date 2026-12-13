Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181132;
	b=BI5V4B7iDZzPYV1nkDwfs0Ryd5uJdH5QlEc2GWDbZCNxtX+H4gPI99OTO7g+Vt9PD4WT
	 g94TekwfYwBQPHDnwUMpf0e6igZ3m2KcmCglbFyVfBz3g+Wsw+e0p9vQHfEgXIwbTXwPL
	 I7dw59WwplqmaqzcCchvv3dYDvHL+dyFUdaAmhPRnAPMwwQ5dmwGWWdzqHItzdgw1Jk0g
	 2bcjnBqelKxt1HieRM/GReoz7ctFuKKYl2pQ+zUlvtj2HufxMe1NJnC30q7MEGAbeMmFf
	 p44ztfWDizA2ZmaOcmEzoV8BCuzKl1WW7ZzNSsXDNBiWRZY7+LcwFQoNdJxcS0JEzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=neDghRcQiKcL31ubDKoQChCpBCPdfbX2ZUhlgvx2ReY=;
	b=sK/ExKm2Jb0vfMREnq9rr5x7kbDvdcw8+aQsxEbLuaXK3qumwYMVdN4hTPdOSJTpFsS6
	 6Cz1zuOXOnx2LNypVaTMl8AK3ydapTyisNm7n8scgpWIqEoR8qlGKTTZ6p+SWY0EjfzNc
	 y6eEzn6G2PgPmy/j3mKtfCGbLB+/vsgyNxU3H3mCcxUK+kV6aR7ZWS4DFM66sJSmWB5og
	 9HqtpnFoRccpTgeiR9ztnufcsHPqLwDztbzNvdhk88xVuZa4hPxSmBVu+mRBZbdMQrHrl
	 qqJfXKXfdf0M4hMftoggtr18jUxF/IDu81ScrXnbfgcHsYPbA1Zfbnqr2oIgJ9S9ccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7Ov88mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B07606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 16:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7Ov88mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5201F01562;
	Sun, 13 Dec 2026 16:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181131;
	bh=neDghRcQiKcL31ubDKoQChCpBCPdfbX2ZUhlgvx2ReY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7Ov88mEuF7nHM7/hYOeKlLATiwupdE0P+KwIUmcQpt15rgHjMJaDTOM1I2DTg2KY
	 q52I86zqQbHOVrskX3+ZGoMR/CnbTKcYiwLPkoXDuFLMO5Hdey/LDQ3wnlO2GK65x3
	 qHiDZyZsgfaYMLPVxm52O12YHRkK4bi7iWYlgvCY8RYldYmMu/0JOdSSqSjYkPw4P6
	 aI9bXT1XlIsbJDO/pWmh1RoBdkk9x2lKOvdJcNMT1W03Q3IDDBKc7AnH51ci/EW8jm
	 nFbqyDeHU7IqBAEXMMTB7bKZrOjKs7x0t2KGRLPHMxfOeXqy9HenOw8hKcF4CLoA14
	 HVW6vkS+peOdQ==
Message-ID: <sashiko-outbox-267006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack
 after a plug event
Reply-To: sashiko-reviews@lists.linux.dev
To: "J Sangster" <jdsangster24@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213164849.158186-1-jdsangster24@gmail.com>
References: <20261212183210.3119608-1-jdsangster24@gmail.com>
 <20261213164849.158186-1-jdsangster24@gmail.com>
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
Date: Sun, 13 Dec 2026 16:58:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: hda/ca0132: unlocked bitfield RMW race in
  ca0132_unsol_hp_delayed()
- [Medium] ALSA: hda/ca0132: premature cross-jack unblocking in
  ca0132_unsol_hp_delayed()
--

commit 880035c9e32cbd85b5d002ded6b21f0b4e9b2fc4
Author: J Sangster <jdsangster24@gmail.com>

ALSA: hda/ca0132: Report the front headphone jack after a plug event

This patch updates ca0132_unsol_hp_delayed() to clear block_report on both
the rear and front headphone jacks before syncing jack reports, instead of
only unblocking the rear jack.

> diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
> index b7c97a0793bc6..80a55db97a327 100644
> --- a/sound/hda/codecs/ca0132.c
> +++ b/sound/hda/codecs/ca0132.c
> @@ -4914,11 +4914,18 @@ static void ca0132_unsol_hp_delayed(struct work_s=
truct *work)
>  	else
>  		ca0132_select_out(spec->codec);
> =20
> +	/*
> +	 * hp_callback() blocked the report of the jack that had the event.
> +	 * Leave the other one alone: the flag shares its word with
> +	 * jack_dirty, which a new event of that jack may be setting.
> +	 */
>  	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
> -	if (jack) {
> +	if (jack && jack->block_report)
>  		jack->block_report =3D 0;
> -		snd_hda_jack_report_sync(spec->codec);
> -	}
> +	jack =3D snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
> +	if (jack && jack->block_report)
> +		jack->block_report =3D 0;
> +	snd_hda_jack_report_sync(spec->codec);
>  }

[Severity: Medium]
Does checking jack->block_report before clearing it avoid the data race on
struct hda_jack_tbl's bitfield word?

In struct hda_jack_tbl, jack_dirty and block_report share an unsigned int
bitfield, so clearing block_report is a non-atomic read-modify-write.
ca0132_unsol_hp_delayed() runs on system_wq without a lock while
snd_hda_jack_unsol_event() runs concurrently on bus->unsol_work without a
lock:

CPU0 (unsol_hp_work)              CPU1 (bus->unsol_work)
ca0132_unsol_hp_delayed()
  if (jack && jack->block_report)
  load {dirty=3D0, block=3D1}
                                  snd_hda_jack_unsol_event()
                                    event->jack_dirty =3D 1
                                    hp_callback()
                                      tbl->block_report =3D 1
                                      schedule_delayed_work(...)
  store {dirty=3D0, block=3D0}  <-- clobbers jack_dirty

When jack_dirty is lost, jack_detect_update() returns early without reading
the pin, so both snd_hda_jack_report_sync() and the rescheduled
ca0132_alt_select_out() see stale pin_sense and miss the plug transition.

In the reverse order, a concurrent jack_dirty update from
jack_detect_update() or snd_hda_jack_set_dirty_all() can overwrite
block_report back to 1 after CPU0 clears it, leaving jack reporting stuck
blocked.

[Severity: Medium]
Can ca0132_unsol_hp_delayed() prematurely unblock a new event on the other
headphone jack?

Once ca0132_unsol_hp_delayed() starts running, a new event in hp_callback()
queues a fresh 500 ms run of spec->unsol_hp_work.  If a front headphone
event arrives while ca0132_alt_select_out() is still handling a rear event:

CPU0 (unsol_hp_work)              CPU1 (bus->unsol_work)
ca0132_unsol_hp_delayed()
  ca0132_alt_select_out()
    /* reads old pin_sense */
                                  snd_hda_jack_unsol_event()
                                    hp_callback()
                                      front->block_report =3D 1
                                      schedule_delayed_work(...)
                                    snd_hda_jack_report_sync()
  if (front && front->block_report)
    front->block_report =3D 0  <-- unblocks new front event early
  snd_hda_jack_report_sync()

Userspace is then notified of the new front headphone state immediately,
before its 500 ms settling delay and output switch have run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213164849.1581=
86-1-jdsangster24@gmail.com?part=3D1
