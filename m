Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740960;
	b=WAPWCeg5DL4MMaZmrw53e21ltQw7ZSYRu8EX2BqcjawtlxvYiDy6GTKqvQybwaz1FarF
	 wo/glH5V9o0ac8ve7eX4WPu64motlSaS50cw7/hgT2XOezrNlz7/RGio10qJgCu6xI6e5
	 ubV8z2eBPFF00wMeznEIQMX5oabVrj2iVehqjzakQhLdEyChWgbg5Rgs2c8RvmsKr2YV6
	 HX4BbC61T7d4OKtFzTbmaijxUClhsxDMu7abkJYrYZaGdy3ANJKqQY3LjjW8biknEd8Tp
	 orLQpoqeepPWb+eGGZgBcibcQCwb5WSTlYeq5tJCJt0jOilQ9Cb5thaRahytuLyhmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZU1RgmVzOdzIMDZJg6blz4lCJweC/0wlL5r9W7s4Qxk=;
	b=h7Kz1dZ5qHFl+l7GYNKqa9eiL4wpjQFpIqXP7a+t10IRVI6MMrLUh57P7G0p03+OcYC9
	 g1ncmGTAthlCgX6UYNvnjU357vtwBdvx+Q0xbYnMD0vM5LqqVVfr43G/0kdi22zJPGOpI
	 cFB6kVtJrQFwiR+wSB+YoDQLvBtym52An72QjfahloIr8ZaCtlklvDuFM5i1rsAaaiEfA
	 tdyH74k9aHPul+ZpYr3T73EmQJbCUN5NqCucR0XinGkMg5jruhVbX77xS7z8UCfb/eQbd
	 PeyUsr/Pl2QbU94m4lyWd6iYA3YsoEgVYXWC9cgaqmi9DDNHDSg8yD5FoTRwfWPxWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mc/gO708";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A81606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc/gO708
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2661F00936;
	Tue,  8 Dec 2026 14:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740960;
	bh=ZU1RgmVzOdzIMDZJg6blz4lCJweC/0wlL5r9W7s4Qxk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mc/gO708Ubjj3NiXZAGqv8YNMwqyXvDD+wXKBiLHBYHyJFhzW+4l38+cq4rtyp4Ey
	 n2QKJQu/InT/IsAZ8oJsb+5C5UI1G1XF2OqRZxm6P/CQDBDLM5BVG+JTIRl8a+wKhV
	 R0DkUADy2H3fczULgsZ6FiZue1eYHZhmgCJaDrjOF24iUh7s2qH3xn+6MGzPxHlcFA
	 bvDBJosjSM+Vyk2r9PozNFbUkVCz/uLGNNI1UrtlM4yBQucGIRBIb42Y0B4TrfeRKx
	 xOvg7pN6b2MIuxt0oDaueoVWU4fowYlOHSAADqu+HWa+oFvD3VoE6/8Q7skT23vWvM
	 iBfKs3C8iMw6w==
Message-ID: <sashiko-outbox-256775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/11] ALSA: pcm: oss: Unlock temporarily around
 schedule() in snd_pcm_oss_sync1()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-9-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-9-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:42:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: oss: missing reset recheck after relock in
  snd_pcm_oss_sync1()
--

commit 6fa3b10d2b80d7f7bd0fbe1ab6743ae3be727191
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()

This commit temporarily releases runtime->oss.params_lock around
schedule_timeout() in snd_pcm_oss_sync1() so other tasks are not blocked
while the sync loop waits.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 082a685cf24bb..371c4ac30c820 100644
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
Can dropping runtime->oss.params_lock here let a concurrent reset leave
snd_pcm_oss_sync1() writing stale runtime->oss.buffer data into a freshly
prepared stream?

CPU0                                CPU1
snd_pcm_oss_sync()
  mutex_lock(&oss.buffer_lock)
  mutex_lock(&oss.params_lock)
  snd_pcm_oss_sync1()
    snd_pcm_oss_write2() -> -EAGAIN
    mutex_unlock(&oss.params_lock)
    schedule_timeout(10 * HZ)
                                    snd_pcm_oss_reset()
                                      SNDRV_PCM_IOCTL_DROP
                                      mutex_lock(&oss.params_lock)
                                      oss.prepare =3D 1
                                      oss.buffer_used =3D 0
                                      oss.period_ptr =3D 0
                                      mutex_unlock(&oss.params_lock)
                                    snd_pcm_oss_post()
                                      snd_pcm_oss_make_ready()
                                        ... -> snd_pcm_oss_prepare()
    mutex_lock(&oss.params_lock)
    snd_pcm_oss_write2(...)  <-- writes discarded buffer

Because snd_pcm_oss_reset() and snd_pcm_oss_post() take only
runtime->oss.params_lock and not runtime->oss.buffer_lock, both can run
while snd_pcm_oss_sync1() is sleeping.

Once snd_pcm_oss_prepare() puts the stream in SNDRV_PCM_STATE_PREPARED and
clears runtime->oss.prepare, the next loop iteration writes the discarded
runtime->oss.buffer into the newly prepared stream and restarts playback.

Even without a follow-up snd_pcm_oss_post(), retrying snd_pcm_oss_write2()
while the stream is in SNDRV_PCM_STATE_SETUP fails with -EBADFD instead of
exiting cleanly as the state check before schedule_timeout() does.

After reacquiring runtime->oss.params_lock, checking runtime->oss.params,
runtime->oss.prepare, or whether both runtime->oss.buffer_used and
runtime->oss.period_ptr were cleared and breaking out of the loop would
avoid retrying on a reset stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D8
