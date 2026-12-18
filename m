Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566434;
	b=Kkb22dQUWu8eMDaCw6wyR9RWLH25ZO7VrTo+ksmrwVYOHL1JCw2bDL4WZRZIpBSlABbY
	 h1wdQBkNBka6D1F99fm+pzmSEIJd3+oXmgz2tHSAeymCWSBZlEG25CLZUpg3W71VMAzxM
	 Ov4yljpWulEx7NY0mS7lQ/tB10V6XIoQMZ5yCYKASDuka5hbZuVJfwzqbiOtWR+Al9a/D
	 D6VZ79IS1WWyR5g4x5Wk3N+Hp+Ale7+o/CCpQ1l6+yGrW5RI250/rykelF7p99bMkIeSW
	 NKb/1om143T8TdOI6qiVO5VG6a79NzAcXWM2UXpfYfdKjsLNyrQlUoBDoYgQTxLJK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9AD7MEn0QExoinTpTfhe5UFiVN6+Ur3v5ap6Qej63L4=;
	b=B5VsRCx3Sg4Ol9WT0j9bAqf53cLMOqczD6XGTIzjh0D/x8jHxIgXmqgKRq19gT81W0RH
	 0fBuoGx/NX/qW3BK4bmbQmnv96lQfp8GKKpDH+a2l/Jasoluvx2n2h8Ya2XvpifNaf+7Q
	 5Avbrvna+P295m78tW08Q5PSfTmSP8oImIjwJJVum16rRF+/31P4taw4u8wOWSD1swwQp
	 xuIW8px2DBjpvharItmNx7AhK+hW2i9jpb5Iceqg3muXcpDnJHNc3U0YqAEr/DxhDQRzh
	 2pvMU9x4Rwf0nm91Me3M/medqprRaDSOSK+PmSOOrv/XdI7ics+3HuFhY+tVFobkmCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dCYMUo/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB699606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 04:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCYMUo/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575191F000D9;
	Fri, 18 Dec 2026 04:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797566434;
	bh=9AD7MEn0QExoinTpTfhe5UFiVN6+Ur3v5ap6Qej63L4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dCYMUo/QIxO/HwSh4FcjgCKPk9bEyJ4dM/zzmzmB6XFFlNKp+iYTBDekYE76Uzplw
	 Fu5PSZPUQs+GKBIGjHdgrbrbmVQJoSmZD6d4Bkn1BauD9LYTQHCz4fjAnndg4scZDX
	 3+2YA/PTVv3ksZ3TvP3Ni30KRZCXScqcTZzAJ/F3ldo7Xf+rYAXwYs2DPOXhzTTk+4
	 /NVTzkGKhQjxAaa7hO9WHvQIGByEU0Az25W7b2FHyTvSiXSulbWZcldLFbx/30ZXbV
	 48LQqTLKARAOWlGKKNZdOETws/cqaN9D5DuJ9rBcvy34MQ+yfm50e/pl3TjKiz5iLc
	 MBJNEnL6gVEqA==
Message-ID: <sashiko-outbox-276676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: pcm: Don't start a linked stream alone at drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218034534.135592-1-z2ad0nam@gmail.com>
References: <20261218034534.135592-1-z2ad0nam@gmail.com>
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
Date: Fri, 18 Dec 2026 04:00:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: snd_pcm_do_drain_init() drops data on linked
  playback-only groups
--

commit 7272148f736478c1a19c641fdbe552fdf711c087
Author: Sanghyun Park <z2ad0nam@gmail.com>

ALSA: pcm: Don't start a linked stream alone at drain

This commit skips starting a prepared playback stream in
snd_pcm_do_drain_init() when the stream is linked, transitioning it to
SNDRV_PCM_STATE_SETUP instead of SNDRV_PCM_STATE_DRAINING.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index eea710ae59fa5..5b75c42de274a 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2181,7 +2181,8 @@ static int snd_pcm_do_drain_init(struct snd_pcm_sub=
stream *substream,
>  		switch (runtime->state) {
>  		case SNDRV_PCM_STATE_PREPARED:
>  			/* start playback stream if possible */
> -			if (! snd_pcm_playback_empty(substream)) {
> +			if (!snd_pcm_playback_empty(substream) &&
> +			    !snd_pcm_stream_linked(substream)) {
>  				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
>  				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
>  			} else {

[Severity: Medium]
Does this introduce a UAPI regression for linked playback-only groups?

When an application links multiple playback substreams (such as via alsa-li=
b's
multi plugin), writes fewer frames than start_threshold so they stay in
SNDRV_PCM_STATE_PREPARED, and calls SNDRV_PCM_IOCTL_DRAIN without an explic=
it
start, this change forces every member straight to SNDRV_PCM_STATE_SETUP.

In snd_pcm_drain(), a blocking drain then returns 0 while silently discardi=
ng
all queued frames, and a non-blocking drain returns -EAGAIN even though no
stream is in SNDRV_PCM_STATE_DRAINING to wake poll().

Checking whether all linked members are startable playback streams before
starting would prevent the hardware/state mismatch without breaking linked
playback-only groups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218034534.1355=
92-1-z2ad0nam@gmail.com?part=3D1
