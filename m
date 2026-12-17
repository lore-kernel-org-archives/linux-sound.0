Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496472;
	b=dTBijIfg9zNCtMBGlysaEXzEHEATgdPjdeLzs3Pi39dCUsgC+ihh/qXrxIbSzo4PXXHj
	 dkDo/VLezkZhQrORrfoWTtFZOHd9qwNgDcQBHeVy5Nmdp+S/b+w4DF3Wqb28odg2cywwc
	 fT3kCnVDo7+BO4i60ht/HlrVPxBsVlvTxCf3hOX4Lob2z59S3sno+o89j8/VkkLtWu0Kj
	 nwIe7jgYmx9hZJjctZj4J2GkAhwow/zdb7N0RPEMMYfRGDHaGC9YkXpUsNKn6t9pMoGle
	 zwAwFpnZ56wv/KdT1xP6Yv58OgeYY/vo0h8T1WoJb1Gm0UNoW8/8njHhRieioklZHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=34bPi4bfpejJaEvusFjtNS2GTHVKrEV49gwI9zCAZNE=;
	b=y8qSo5oHFgCeIdBid1xWhcoeQeQs3pHoBudGDgCdb8fBDyVZkijRKrbt9rOdg70oD2M6
	 pEl77lvBbrdLJNAfGGHfRNk6yKPBJ3fgYPAaISrcLoXh5rHxfe1cDA7F7QjuHNRkKmXMa
	 Mh39f95fDjgbqmGK4nNBycp2Mln+RJESfLyKHT/gwCuHA1RlwgNhzOGdZYmQ/zyfV42qm
	 0PGW22f0Jf5TeG808toQ5FHglIQ6QEnW+Ff7z0/OA1mQK2lPIbFRB77NYFou88T58Cyk+
	 PX7rnaLzy0TBWNM51VG6yt3DBg/1K976AajXrmYtAEIpyZr2zRxmMcPdGSeQXvTRzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfKJyLbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86851606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 08:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfKJyLbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF291F00936;
	Thu, 17 Dec 2026 08:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496472;
	bh=34bPi4bfpejJaEvusFjtNS2GTHVKrEV49gwI9zCAZNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AfKJyLbTpi/CS5tqAsM0pFl0kY3xsOYr9ukaij67HCnjXhaX8UeWn7LKLwhW8woAh
	 BSTn2rtOZRAzppF3D7sAa9ql/IkApPk+Kdlgyo8D26eVYnAtC0wLh8CVB6T7Sw99+R
	 b9k7I4CesKezEZ2gv50p3HqmH6lRVwcJYvldFxCm7aDZ3S8ceLPIyc0i33MA8zNYkN
	 K7KF5YVmNEgM7Ci4d1rEODxb8GUAvEf7ll53KcIHPEyvJVttLVSuu8PDO6fEl/x2kz
	 WxTCO32V/47CuQae9K+1PRkm/nC4Qk2t/eE4G9Yo0OHHsscZ9Y8iWKNLsjPCCmcSaC
	 7bb7pPIJmIbHA==
Message-ID: <sashiko-outbox-274786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217081838.453-3-luob87709@gmail.com>
References: <20261217081838.453-1-luob87709@gmail.com>
 <20261217081838.453-3-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 08:34:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ALSA: aloop: delayed snd_timer_start() return breaks
  snd_pcm_action_single()
- [Medium] ALSA: aloop: TOCTOU and state-lag races bypass
  stop_capture_work on START
- [Low] ALSA: aloop: missing stable prerequisite for
  snd_pcm_stop_single()
--

commit 4fd61537162944b1e01a9401ab553253b22479e6
Author: Bin Luo <luob87709@gmail.com>

ALSA: aloop: Fix format mismatch bypass via paused/suspended capture

This patch defers stopping a mismatched capture stream to a workqueue item
using snd_pcm_stop_single(), adds parameter compatibility checks on pause
release and resume, and guards timer buffer copies against mismatched
streams.

> diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
> index 824d320b665bf..8bfe2e7ea4a56 100644
> --- a/sound/drivers/aloop.c
> +++ b/sound/drivers/aloop.c

[ ... ]

> @@ -384,15 +385,111 @@ static bool is_access_interleaved(snd_pcm_access_t=
 access)

[ ... ]

> +		if (should_stop)
> +			snd_pcm_stop_single(substream,
> +					    SNDRV_PCM_STATE_DRAINING);

[Severity: Low]
Will standalone stable backports of this patch fail to build?

This commit carries Cc: stable@vger.kernel.org, but snd_pcm_stop_single()
was added in commit "ALSA: pcm: Add snd_pcm_stop_single()", which does not
carry a Cc: stable tag.  Adding Cc: stable@vger.kernel.org to that commit
(or noting the prerequisite) would keep stable backports building.

[ ... ]

> @@ -473,10 +560,12 @@ static int loopback_trigger(struct snd_pcm_substrea=
m *substream, int cmd)
>  	struct loopback_pcm *dpcm =3D runtime->private_data;
>  	struct loopback_cable *cable =3D dpcm->cable;
>  	int err =3D 0, stream =3D 1 << substream->stream;
> +	bool stop_capture =3D false;
> =20
>  	switch (cmd) {
>  	case SNDRV_PCM_TRIGGER_START:
> -		err =3D loopback_check_format(cable, substream->stream);
> +		err =3D loopback_check_format(cable, substream->stream,
> +					    &stop_capture);
>  		if (err < 0)
>  			return err;
>  		dpcm->last_jiffies =3D jiffies;
> @@ -487,14 +576,19 @@ static int loopback_trigger(struct snd_pcm_substrea=
m *substream, int cmd)
>  			cable->pause &=3D ~stream;
>  			err =3D cable->ops->start(dpcm);
>  		}

[Severity: Medium]
Can concurrent capture and playback starts race past stop_capture_work and
leave both streams running with mismatched parameters?

loopback_check_format() drops cable->lock before loopback_trigger()
reacquires it to set cable->running without rechecking compatibility:

CPU0 (capture)                    CPU1 (playback)
loopback_trigger(START)
  loopback_check_format()
    (cable->valid !=3D BOTH, ok)
  /* drops cable->lock */
                                  loopback_prepare() /* mismatched */
                                    cable->valid |=3D PLAYBACK
                                  loopback_trigger(START)
                                    loopback_check_format()
                                      cruntime->state =3D=3D PREPARED
                                      stop_capture =3D false
                                    cable->running |=3D PLAYBACK
  spin_lock(&cable->lock)
  cable->running |=3D CAPTURE       <-- both streams run mismatched

Both streams then stay in SNDRV_PCM_STATE_RUNNING, so capture runs
indefinitely receiving silence instead of moving to
SNDRV_PCM_STATE_DRAINING.

Two related windows can produce the same result.  First, even after capture
sets cable->running and returns from loopback_trigger(), cruntime->state
remains SNDRV_PCM_STATE_PREPARED until snd_pcm_post_start() runs, and
loopback_check_format() checks only loopback_capture_is_active(cruntime)
instead of cable->running.

Second, loopback_capture_is_active() reads cruntime->state and
cruntime->suspended_state without capture's stream lock or a read barrier,
while snd_pcm_post_suspend() uses plain stores, so weakly-ordered CPUs can
observe SNDRV_PCM_STATE_SUSPENDED with a stale suspended_state.

Validating format and updating cable->running under a single cable->lock
critical section, and treating cable->running &
(1 << SNDRV_PCM_STREAM_CAPTURE) as active in loopback_check_format()
(letting loopback_stop_capture_work() recheck cruntime->state under
capture's stream lock), would close all three windows.

> +		if (err >=3D 0 && stop_capture)
> +			schedule_work(&cable->stop_capture_work);

[Severity: High]
Does checking err >=3D 0 here (and in SNDRV_PCM_TRIGGER_PAUSE_RELEASE /
SNDRV_PCM_TRIGGER_RESUME) mask a broken positive return from
loopback_snd_timer_start()?

__snd_timer_start_slave() always returns 1 (and snd_timer_start1() returns
1 for a delayed start on an already-running non-slave timer), which
loopback_snd_timer_start() propagates straight through loopback_trigger().
The PCM core requires 0 for success:

sound/core/pcm_native.c:snd_pcm_action_single() {
    ...
	res =3D ops->do_action(substream, state);
	if (res =3D=3D 0)
		ops->post_action(substream, state);
	else if (ops->undo_action)
		ops->undo_action(substream, state);
	return res;
}

On an unlinked resume, returning 1 skips snd_pcm_post_resume() and leaves
playback in SNDRV_PCM_STATE_SUSPENDED, and snd_pcm_undo_resume() then skips
SNDRV_PCM_TRIGGER_SUSPEND because snd_pcm_running(substream) is false while
suspended.  That leaves cable->running set, cable->pause clear, and the
timer running, so stop_capture_work stops capture into
SNDRV_PCM_STATE_DRAINING and later timer ticks call
snd_pcm_period_elapsed() on the suspended playback stream.

Unlinked start and pause release also roll back via undo_action while
stop_capture_work is still scheduled.  Normalizing positive delayed-start
returns to 0 in loopback_snd_timer_start() and checking err =3D=3D 0 in
loopback_trigger() would satisfy the PCM trigger contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217081838.453-=
1-luob87709@gmail.com?part=3D2
