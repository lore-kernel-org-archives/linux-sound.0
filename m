Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741083;
	b=zh1kJpr3dXMaVjIcorDe9RNfFLDa/wFXH7AzbXSpExgBe88XIBPEYQbpWXAX7MUyAZr7
	 7vn831/F7vcmJaB6Sezk7mA1vbNNCVQSKanDZg1dnLrHQYt19uOZpOOnA4Uqc+8kzqzIF
	 vZDPCrbX0QZvUV49LpiFU81cZXNilF2m3CTFovadXfEczKt6SwmS2bBFpgC14cbTu2CHa
	 MOumssIXAQzo4Sw/lsJuCbNc6a4y91Ga5b9eH6k/7Zjkg6MgnQv7u4f463YqQ76WYN/1m
	 Jj8Kj9OTvMxcoQ4Q5VKBAuHMlUoWCzV6VocaCElGk8rgMbh+m65tAazPDxJjfLQ3o3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHQ6rFcMIG7slwzL+QuEPA0vl1uiyL+4OIyA5eWdV7U=;
	b=TMtIKUCAQs7d6bori7DxtO9mEWkhVi1yA5UwUpbR5jEZXxq3FJh7Aohmrc4qA30QYrzj
	 3ma5ztXHADxWg41/E22aA1aqL8dQj8+1k9Tu0oPZiWZHJk5sc/X08bzbS37ZW065if6fX
	 i67Dx165eN9ixmU8HUfvYAS7uqv4vyQo6XOM7/BVx6/OxHTNbYAoaoK9NYR6saGfJhYBs
	 MN5Brtb8ri2bMNzx9+VS5w13ZfeZmOPbeyKKDyi8dsCT1AWzE1afspIXE32IsEbgN40we
	 lw7nxnra0WjgiAmHI+v8Mftn63P0G2MwD+GgKqrqIIoFi6KcLpXEM1kYIcOICffUBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0ypwp6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F14606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0ypwp6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38A61F0092B;
	Tue,  8 Dec 2026 14:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741082;
	bh=XHQ6rFcMIG7slwzL+QuEPA0vl1uiyL+4OIyA5eWdV7U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W0ypwp6BC5G+l7CpDOLW5zMlmaaW/gUkP36QMYs1Buv15x8UuEgpDizTNCjc8wYxA
	 iwcGZ22apvE5RJgvDF0a7egFtxnX2QLV6+suEeySoSxsJOlJevBWIgwdD7MCDaJrEG
	 uhs5TTWXn/I4LRNd2u/OHsP1eC+XFJFCkb6ZGRCJhGvMYJ5kDO5LjRIC0ff3yLv5A8
	 4g5wXCTLYr54IClC8I9c1P0cAT6arnBnMBbnOZqDJ7O9QytzZtTx1/EWtRehYjPhsh
	 J8069wMSrw+zo/ADAh9ZF9cFad/dYVNJKinQCRoraKJQm7DPmAtGRiK+eGcDfWzAq6
	 ibTyrDZ5WrMBQ==
Message-ID: <sashiko-outbox-256790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/11] ALSA: pcm: oss: Don't process after reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-5-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-5-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:44:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: oss: ABA race on prepare flag bypasses reset check
  in write2/read2
- [Low] ALSA: pcm: oss: missing Fixes trailer for commit 146f66975baf
--

commit d2f2393c661bd07d6fe5570d084531375591a456
Author: Takashi Iwai <tiwai@suse.de>

> ALSA: pcm: oss: Don't process after reset
>
> snd_pcm_oss_reset() can be issued in the middle of read or write, and
> it can reset the buffer offset.  Meanwhile, a blocked read/write can
> return after that, and it still tries to proceed without knowing the
> reset offset, which can result in a bogus buffer position.
>
> Add sanity checks at the end of snd_pcm_oss_write2() and *_read2(),
> so that it can see whether the stream has been reset or synced.
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
This fixes the concurrent reset window opened when commit 146f66975baf
("ALSA: pcm: oss: Unlock mutex temporarily for sleeping at read/write")
temporarily unlocked params_lock around __snd_pcm_lib_xfer().  Should
this include:

  Fixes: 146f66975baf ("ALSA: pcm: oss: Unlock mutex temporarily for sleepi=
ng at read/write")

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index d9bea39f26966..782f4a9a8ca2e 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1398,6 +1398,9 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_su=
bstream *substream, const cha
>  			return frames1;
>  		bytes =3D frames_to_bytes(runtime, frames1);
>  	}
> +
> +	if (runtime->oss.params || runtime->oss.prepare)
> +		return 0; /* it's been reset */
>  	return bytes;
>  }
> =20
> @@ -1506,6 +1509,9 @@ static ssize_t snd_pcm_oss_read2(struct snd_pcm_sub=
stream *substream, char *buf,
>  			return frames1;
>  		bytes =3D frames_to_bytes(runtime, frames1);
>  	}
> +
> +	if (runtime->oss.params || runtime->oss.prepare)
> +		return 0; /* it's been reset */
>  	return bytes;
>  }

[Severity: Medium]
Can a concurrent ioctl clear runtime->oss.prepare back to 0 before
params_lock is reacquired, bypassing this reset check?

CPU0                              CPU1
snd_pcm_oss_write1()
  snd_pcm_oss_write2()
    snd_pcm_oss_write3()
      mutex_unlock(&params_lock)
      snd_pcm_lib_get_and_xfer()
        /* partial xfer, waits */
                                  snd_pcm_oss_reset()
                                    /* wakes xfer */
                                    mutex_lock(&params_lock)
                                    runtime->oss.prepare =3D 1
                                    buffer_used =3D period_ptr =3D 0
                                    mutex_unlock(&params_lock)
                                  snd_pcm_oss_post()
                                    snd_pcm_oss_make_ready()
                                      snd_pcm_oss_prepare()
                                        runtime->oss.prepare =3D 0
      mutex_lock(&params_lock)
    if (params || prepare)        <-- both 0, reset missed
  period_ptr +=3D tmp               <-- period_ptr > 0, buffer_used =3D=3D 0

When __snd_pcm_lib_xfer() returns a partial frame count after the reset
wakes it, snd_pcm_oss_write2() returns that partial byte count instead
of 0.  Back in snd_pcm_oss_write1(), period_ptr advances while
buffer_used stays 0.

This corrupts subsequent playback buffer offsets, and with partial-frag
enabled it underflows buffer_used - period_ptr into an out-of-bounds
read past runtime->oss.buffer.  The same race applies to
snd_pcm_oss_read2(), allowing it to return stale pre-reset bytes.

Tracking a reset generation counter under params_lock instead of
checking the boolean prepare flag would still catch resets after a
concurrent ioctl re-prepares the stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D4
