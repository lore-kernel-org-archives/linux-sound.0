Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576261;
	b=AZX9kJEJWTz45dUjvJSgO5HA1p25e5sWsQvcmY8hO1WzBsVn0POrnJnDQVTmR7tyhLRU
	 pUcMMLShrifwVrqHShjzdVqUcqR7A57eaYZviXCRpn6gtiYn+PpimMLT2BToyjKxlxHYr
	 mO8zUv13/3Og2jfrXIQL+ntpOtbUdyzEUglNUixd6UID5cs3ZPYq6ar0/kHrCEbQHD6OJ
	 GIP5hXMpwzghDYxWBV4QQvNhDTvUHHtmm+N9Sw4mu/98+Kp+wL4eBhPJjX4/hM0ZL+/0K
	 15h+NwKsCQqB1who+l8SJISa1/nFHq/5E8m/6kDYcuSoLFp6A7eVenHeWACbYGWYBOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EI/cuTeVPUzsnfqipJ26do9b98O8gorOUdlIfSompTo=;
	b=UXNSwO01vBoDSyY9tcTDV9Y8oUuU3JNv8BS0cL66Vk3yvz6xZOX6nZ9Drx3tAoEahsby
	 VXTR6lUVAu/c5PMQTGU9lcN1pjCyttYzQmzg5qmJZGiAVVhwezSyaLDoqo9sVL2pagFQ/
	 X01na4rjQoD/45QsMH8xDuAeIydz3HH47mV7MKdr78Y1hCvjTs5OeUApCFaE0nqNIV35A
	 HlrrLb7t0KD2aCCSV/XxyOI9mt0EW3/FJn66SelS64wqupS6DOw4RlsmeHqmKH7A4BLc1
	 okzwpaaHuDX1b9mScld1SKjGHCe5L1+beMBmfo0Kv9vIBNIGZCD7TJ1FwOpWVrfPSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMe2TxYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55760606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 06:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMe2TxYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4391F000D9;
	Fri, 18 Dec 2026 06:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576261;
	bh=EI/cuTeVPUzsnfqipJ26do9b98O8gorOUdlIfSompTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WMe2TxYvCjZ5AUSTlavxYEv7mvOwysvP9AQayBLwyBYO5b1kAPHyo3ewKMVlGscVx
	 GMI767PH+TwiImLYDVEHRJ7xWb4CUXN0Iz9htS8gDAgMEegupSlfyPomvYYQonFnLP
	 uLyN4F7hRKgOe36i45EWv3IZh5ciu6Fd4AgvskyigzqIWh+X3U7jPgvBhqxUtq5r83
	 9Q0jrynx9XvClU0jngCNbqNenMHQ0V/E+q7YMzMz4ywilJVS+ShluYmO618GSZOa4R
	 vj164LaJ0lzsAhLjNbBr4L5/jdNh5t/VJl4RWtnEP5ed+v/A9VXyPcQ1w1tkHGLD42
	 EFkA2qnmxL9aw==
Message-ID: <sashiko-outbox-276850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: pcm: Don't start a linked stream alone at
 drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218062937.142935-1-z2ad0nam@gmail.com>
References: <20261218034534.135592-1-z2ad0nam@gmail.com>
 <20261218062937.142935-1-z2ad0nam@gmail.com>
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
Date: Fri, 18 Dec 2026 06:44:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ALSA: pcm: TOCTOU in snd_pcm_drain_can_start() leaves DMA
  running in SETUP
- [Medium] ALSA: pcm: drain re-starts already-running linked playback
  streams
--

commit 0202dc7f4a7c629b3a0311b97dd801d2616b7288
Author: Sanghyun Park <z2ad0nam@gmail.com>

ALSA: pcm: Don't start a linked stream alone at drain

This commit restricts snd_pcm_do_drain_init() so it only starts a
prepared playback stream when every stream in its linked group is a
playback stream that is running, draining, or prepared with queued data.

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index eea710ae59fa5..dc465de6a07cd 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c
> @@ -2173,6 +2173,32 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_s=
ubstream *substream,
>  	return 0;
>  }
> =20
> +/*
> + * Drivers supporting the synchronized start may start all linked streams
> + * at once, so start from drain only when all of them end up draining.
> + */
> +static bool snd_pcm_drain_can_start(struct snd_pcm_substream *substream)
> +{
> +	struct snd_pcm_substream *s;
> +
> +	snd_pcm_group_for_each_entry(s, substream) {
> +		if (s->stream !=3D SNDRV_PCM_STREAM_PLAYBACK)
> +			return false;
> +		switch (s->runtime->state) {
> +		case SNDRV_PCM_STATE_PREPARED:
> +			if (snd_pcm_playback_empty(s))
> +				return false;
> +			break;
> +		case SNDRV_PCM_STATE_RUNNING:
> +		case SNDRV_PCM_STATE_DRAINING:
> +			break;

[Severity: Medium]
Can allowing SNDRV_PCM_STATE_RUNNING and SNDRV_PCM_STATE_DRAINING peers
here cause synchronized-start drivers to re-start an already-running
stream?

snd_pcm_link() compares stream states without holding stream locks, so a
concurrent start or drain can leave a linked group mixing a prepared
playback stream with one that is already running or draining.  When
snd_pcm_do_drain_init() then calls snd_pcm_do_start() on the prepared
stream, drivers such as azx_pcm_trigger() or pcxhr_trigger() walk
snd_pcm_group_for_each_entry() and re-start every same-card stream,
corrupting audio or desynchronizing hardware state.

Deciding once before mutating any stream state and requiring every
member to be in SNDRV_PCM_STATE_PREPARED would avoid re-starting active
streams.

[ ... ]

> @@ -2181,7 +2207,7 @@ static int snd_pcm_do_drain_init(struct snd_pcm_sub=
stream *substream,
>  		switch (runtime->state) {
>  		case SNDRV_PCM_STATE_PREPARED:
>  			/* start playback stream if possible */
> -			if (! snd_pcm_playback_empty(substream)) {
> +			if (snd_pcm_drain_can_start(substream)) {
>  				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
>  				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
>  			} else {

[Severity: High]
Can re-evaluating snd_pcm_drain_can_start() on each linked substream
leave hardware DMA running while the core moves the stream to
SNDRV_PCM_STATE_SETUP?

snd_pcm_action_group() calls snd_pcm_do_drain_init() sequentially for
each member of the group.  If two prepared playback streams S1 and S2
are linked on a synchronized-start card and userspace has mmapped S2's
control page read-write via snd_pcm_mmap_control(), another thread can
update S2's control->appl_ptr after S1 has already started both streams:

CPU0                              CPU1 (userspace)
snd_pcm_action_group()
  snd_pcm_do_drain_init(S1)
    snd_pcm_drain_can_start(S1)
      (both non-empty -> true)
    snd_pcm_do_start(S1)
      azx_pcm_trigger(S1, ...)
        (starts S1 and S2 DMA)
                                  S2->control->appl_ptr =3D hw_ptr
  snd_pcm_do_drain_init(S2)
    snd_pcm_drain_can_start(S2)
      (S2 empty -> false)
    __snd_pcm_set_state(S2,
      SNDRV_PCM_STATE_SETUP)      <-- DMA still running

Because snd_pcm_do_drain_init() does not check whether
runtime->trigger_master !=3D substream, S2 moves to SNDRV_PCM_STATE_SETUP
with its DMA active.  Userspace can then unlink S2 and call hw_params
with a larger buffer or hw_free, freeing S2's DMA pages while the
hardware is still reading from them (DMA use-after-free).

Deciding whether to start once before invoking snd_pcm_do_start() on the
group (or honoring runtime->trigger_master !=3D substream) would keep
stream states consistent with hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218062937.1429=
35-1-z2ad0nam@gmail.com?part=3D1
