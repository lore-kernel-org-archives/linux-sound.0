Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409395;
	b=IvtgVVBedLoku/Rx3AQbK3P5YXmjoTKVLDiSf/iCLDoUsTm1AVJjSXlhIQuS6m0D/2Xy
	 IjX0QlgkDmHaix0B8LXr+WSvApqUxA3mUImXjGX+AgGdlYEolIY+/lQW42rxf4s6E+c3T
	 qAbI0LaYxD32aX8KiUHgTUAL+tYroqNg4DOyylXcG48Xmc83CI0Ep0Vmt3nXj7YgAR/3s
	 2ou7tt5ctljdpt7aUw7DRrhdcrshRRS+2868rB/c3pL8XJWfxONt0hAN9mrWnd9sAKxdu
	 ePTXri4f0UR5qA4AJwW6qrNl1zgQ+/UJE19MHdRSlCHBAiDGuCVQ6ACrzlW+MY5K0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9QDxvq6F06+NjMcDqCvbmCrtLpRuFk5J48Za+M2qDTA=;
	b=0elUah68ZbKia145OhgltjPpwZV8g8jzEA4+MEGR2n+oAmTvHXR9EWeNXvzUmHqvBlzg
	 LZEbMSOQZ6ZZ3LIi8bwL1VwUYCo28qWKdE5hsYj1ahAF6VUfOMCYoVEy7Q7bgyMl2XsZd
	 7cHM2kgNyWW3JlPv8hdT3b1wsUp/rBsBLJ/iNAQihqrccLWKdX0sMC0EujsbWP4RDXyae
	 saRxfEWJbpsN2NxlKfXGAuDzIn46GUppGwVJSiY4SQiQnb2Bc9jr6ClbpXNQH1OIy3GkZ
	 EQshsGeAK7JwvBkJgS7EDSs6gdQrW5lzZpI/GUQOcS7vR4dKC6VyeE3CJVkYcUyYOBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnzhPxcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B0D606A322;
	Wed, 16 Dec 2026 08:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnzhPxcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B321F00936;
	Wed, 16 Dec 2026 08:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409394;
	bh=9QDxvq6F06+NjMcDqCvbmCrtLpRuFk5J48Za+M2qDTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MnzhPxcmuIWPYbn67ZjjCx4f01JAIYDyHMbI4dU0jL5HrVeDhnK11GvilT/jlq0L/
	 OaIHdoI+EZsvdeKVfUhAegwOGK5ZqtEGTX/zLStue4BEqFW2t5JwyjFSyzZf4TPt04
	 xOFA3mYQp/V2ltLoOCaUZCcc3m9VaU48U4kR+3wxwEl+74Q16LrwG1O6OulCHxUQ7O
	 QgCamrMCXM8YRGjALwFNps/OHQ4AJHC1o8t0idyoSUUIlogExmueCj3zq1FGlyQob2
	 BhRaRBNMaNZcKx8II3sHHJSrBHdIR0g5kILYXD5LTDzCSZP4wtDQoGRXBHOTBosGtm
	 JItVv+8OWrtaw==
Message-ID: <sashiko-outbox-272488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/25] ASoC: soc-pcm: add multi_direction_codecs link
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-3-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-3-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:23:14 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ASoC: soc-dapm: dapm_codec_stream_event() affects unflipped
  codec DAIs
- [Medium] ASoC: soc-pcm: split dapm_power_widgets() passes break
  sequencing and pmdown
- [Medium] ASoC: soc-pcm: opposite-direction codec DAIs receive
  unflipped mute_stream()
- [Medium] ASoC: soc-pcm: soc_pcm_hw_clean() ignores pmdown_time for
  flipped codecs
- [Medium] ASoC: soc-pcm: soc_pcm_dapm_update_dai_at_stream() always
  writes stream
- [Medium] ASoC: soc-pcm: substream->stream flip lacks no_pcm guard and
  races PCM core
- [Medium] ASoC: soc-pcm: substream->stream flip races with
  dpcm_be_dai_trigger()
- [Low] ASoC: doc: multi-direction-codecs.rst contradicts soc-pcm.c
  implementation
- [Low] ASoC: soc-pcm: snd_soc_runtime_action() tracks wrong direction
  for flipped DAIs
--

commit 03504962553433aa8b77d8d3b16bad17a7772d95
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: soc-pcm: add multi_direction_codecs link flag

This commit adds a multi_direction_codecs flag and an optional
multi_direction_params_fixup callback to struct snd_soc_dai_link so a
single-direction backend link can also configure and power up
opposite-direction codec DAIs.

> diff --git a/Documentation/sound/soc/multi-direction-codecs.rst b/Documen=
tation/sound/soc/multi-direction-codecs.rst
> new file mode 100644
> index 0000000000000..9555f763ba0fd
> --- /dev/null
> +++ b/Documentation/sound/soc/multi-direction-codecs.rst

[ ... ]

> +Only ``.hw_params`` and ``.hw_free`` are called on the opposite-direction
> +codec DAIs. Their ``.startup``, ``.prepare``, ``.trigger``,
> +``.shutdown`` and mute callbacks are not, so a codec DAI used this way
> +must not depend on them.

[Severity: Medium]
Does the core actually skip mute callbacks for opposite-direction codec DAI=
s?

Unlike snd_soc_dai_prepare() and soc_dai_trigger(), snd_soc_dai_digital_mut=
e()
does not check snd_soc_dai_stream_valid(dai, direction), and
snd_soc_runtime_action() marks every DAI on the link active under the
unflipped direction.  If an opposite-direction codec DAI sets .mute_stream,
__soc_pcm_prepare(), soc_pcm_hw_clean(), snd_soc_pcm_dai_trigger(), and
snd_soc_playback_digital_mute() will invoke mute_stream() with the unflipped
direction, contradicting this documentation and risking unexpected muting.

Separately, the machine-driver example below describes a DPCM backend link
but omits .no_pcm =3D 1 from board_dai_links[].

[ ... ]

> +  snd_soc_link_hw_params()               /* machine driver .hw_params */
> +  be_hw_params_fixup()                   /* DPCM only, applied by FE */

[ ... ]

> +* ``snd_soc_dai_symmetric_set_params()`` runs after the flipped
> +  ``.hw_params``. The symmetric-params tracking is per-DAI, so each
> +  codec DAI records the format it was called with in its own
> +  direction; nothing cross-contaminates.

[Severity: Low]
These two sections contradict the implementation in sound/soc/soc-pcm.c.

In dpcm_be_dai_hw_params(), snd_soc_link_be_hw_params_fixup() runs before
__soc_pcm_hw_params() and therefore before snd_soc_link_hw_params(), opposi=
te
to the ordering diagram here.

Likewise, __soc_pcm_hw_params() explicitly skips
snd_soc_dai_symmetric_set_params() when codec_stream !=3D substream->stream
because the symmetric fields on struct snd_soc_dai are direction-less.

> diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
> index d3d4ecbfc8ad1..8b5ba4fdd4adf 100644
> --- a/sound/soc/soc-dapm.c
> +++ b/sound/soc/soc-dapm.c
> @@ -4675,6 +4675,18 @@ static void dapm_stream_event(struct snd_soc_pcm_r=
untime *rtd, int stream, int e
>  	dapm_power_widgets(rtd->card, event, NULL);
>  }
> =20
> +static void dapm_codec_stream_event(struct snd_soc_pcm_runtime *rtd,
> +				    int stream, int event)
> +{
> +	struct snd_soc_dai *codec_dai;
> +	int i;
> +
> +	for_each_rtd_codec_dais(rtd, i, codec_dai)
> +		dapm_dai_stream_event(codec_dai, stream, event);
> +
> +	dapm_power_widgets(rtd->card, event, NULL);
> +}
> +

[Severity: Medium]
Can dapm_codec_stream_event() corrupt DAPM state on bidirectional codec DAIs
that were never direction-flipped?

__soc_pcm_hw_params() and soc_pcm_hw_clean() only flip a codec DAI when
!snd_soc_dai_stream_valid(codec_dai, substream->stream).  Here,
dapm_codec_stream_event() sends the opposite-direction event to every codec
DAI on the link unconditionally.

Because dapm_dai_stream_event() sets w->active and w->is_ep without
refcounting, __soc_pcm_prepare() powers up an unconfigured opposite-directi=
on
widget on a bidirectional codec DAI, and soc_pcm_hw_clean() (including on
hw_params error rollback) clears w->active and tears down DAPM power for any
concurrently active opposite-direction stream on that DAI.

Filtering opposite-direction events to codec DAIs with
!snd_soc_dai_stream_valid(codec_dai, stream ^ 1) aligns DAPM with
__soc_pcm_hw_params().  Rejecting multi_direction_codecs on bidirectional
links at link instantiation would also prevent concurrent opposite-direction
streams from clobbering dai->mark_hw_params.

> diff --git a/sound/soc/soc-pcm.c b/sound/soc/soc-pcm.c
> index dac353fec4bcf..435ce57f42891 100644
> --- a/sound/soc/soc-pcm.c
> +++ b/sound/soc/soc-pcm.c
> @@ -986,6 +986,13 @@ static int __soc_pcm_prepare(struct snd_soc_pcm_runt=
ime *rtd,
> =20
>  	snd_soc_dapm_stream_event(rtd, substream->stream,
>  			SND_SOC_DAPM_STREAM_START);
> +	/*
> +	 * Only flip codec-side widgets; CPU DAIs must keep their recorded
> +	 * direction so later state that reads it stays consistent.
> +	 */
> +	if (rtd->dai_link->multi_direction_codecs)
> +		snd_soc_dapm_codec_stream_event(rtd, substream->stream ^ 1,
> +						SND_SOC_DAPM_STREAM_START);

[Severity: Medium]
Does splitting this into a second snd_soc_dapm_codec_stream_event() call
break DAPM sequencing and double full-card power passes?

Calling snd_soc_dapm_stream_event() and then snd_soc_dapm_codec_stream_even=
t()
acquires card->dapm_mutex twice and runs two full-card dapm_power_widgets()
passes per prepare (and per synchronous hw_free in soc_pcm_hw_clean()).
Because dapm_up_seq[] and dapm_down_seq[] only order widgets within a single
pass, playback speaker PAs power up before companion capture AIF/ADC widgets
instead of atomically in sequence.

Each extra pass also re-runs card-wide snd_soc_dapm_pre/post callbacks and
snd_soc_component_stream_event() hooks, and doubles widget graph walks,
async_synchronize_full_domain() barriers, and dapm_pop_wait() delays.
Handling multi_direction_codecs inside dapm_stream_event() avoids the second
pass and preserves cross-direction sequencing.

[ ... ]

> +static int soc_pcm_dai_hw_params_at_stream(struct snd_soc_dai *dai,
> +					   struct snd_pcm_substream *substream,
> +					   struct snd_pcm_hw_params *params,
> +					   int stream)
> +{
> +	int saved_stream =3D substream->stream;
> +	int ret;
> +
> +	if (stream =3D=3D saved_stream)
> +		return snd_soc_dai_hw_params(dai, substream, params);
> +
> +	substream->stream =3D stream;
> +	ret =3D snd_soc_dai_hw_params(dai, substream, params);
> +	substream->stream =3D saved_stream;
> +	return ret;
> +}

[Severity: Medium]
Is it safe to mutate substream->stream in place without enforcing that
multi_direction_codecs is restricted to no_pcm internal links?

Nothing in soc_new_pcm() or snd_soc_register_card() rejects
multi_direction_codecs on userspace-exposed (!no_pcm) links, and ALSA PCM
core assumes substream->stream is immutable and reads it without holding
card->pcm_mutex.  On a !no_pcm capture link, SNDRV_PCM_IOCTL_DRAIN can race
with snd_pcm_hw_free():

CPU0                              CPU1
snd_pcm_hw_free()
  soc_pcm_hw_clean()
    snd_soc_pcm_component_hw_free()
    snd_soc_dai_hw_free(cpu_dai)
    soc_pcm_dai_hw_free_at_stream()
      substream->stream =3D PLAYBACK
      codec_dai->hw_free()        snd_pcm_drain()
        (sleeps)                    snd_pcm_pre_drain_init()
                                    snd_pcm_do_drain_init()
                                      sees PLAYBACK on PREPARED stream
                                      snd_pcm_do_start() <-- trigger(START)
      substream->stream =3D CAPTURE
  snd_pcm_lib_free_pages()        <-- DMA use-after-free

Concurrent __snd_pcm_lib_xfer() and snd_pcm_mmap_data() also read
substream->stream before acquiring the buffer access lock, risking iov_iter
direction mismatches and mmap permission check bypasses.  Validating that
multi_direction_codecs links set no_pcm =3D 1 (and updating the doc example)
would close these userspace paths.

> +/* hw_free counterpart to soc_pcm_dai_hw_params_at_stream(). */
> +static void soc_pcm_dai_hw_free_at_stream(struct snd_soc_dai *dai,
> +					  struct snd_pcm_substream *substream,
> +					  int rollback, int stream)
> +{
> +	int saved_stream =3D substream->stream;
> +
> +	if (stream =3D=3D saved_stream) {
> +		snd_soc_dai_hw_free(dai, substream, rollback);
> +		return;
> +	}
> +
> +	substream->stream =3D stream;
> +	snd_soc_dai_hw_free(dai, substream, rollback);
> +	substream->stream =3D saved_stream;
> +}

[Severity: Medium]
Can flipping be_substream->stream here race with dpcm_be_dai_trigger() even
on no_pcm DPCM backend links?

soc_pcm_dai_hw_free_at_stream() mutates be_substream->stream while holding
only card->pcm_mutex, not be_substream's PCM stream lock.  When two playback
FEs share a multi_direction_codecs BE1 and FE2 fails hw_params on a second
BE2, the unwind loop in dpcm_be_dai_hw_params() omits the
be->dpcm[stream].users > 1 check and calls __soc_pcm_hw_free() on BE1 while
BE1 is in SND_SOC_DPCM_STATE_STOP and FE1 is still prepared:

CPU0 (FE2)                        CPU1 (FE1, prepared)
dpcm_be_dai_hw_params()
  BE2 hw_params fails -> unwind
  for_each_dpcm_be_rollback()
    __soc_pcm_hw_free(BE1)
      soc_pcm_dai_hw_free_at_stream()
        be_substream->stream =3D CAPTURE
        codec_dai->hw_free()      dpcm_fe_dai_trigger(START)
          (sleeps)                  dpcm_be_dai_trigger(BE1, START)
                                      soc_dai_trigger()
                                        sees CAPTURE on be_substream
                                        skips playback DAIs
                                        calls capture DAI .trigger() <-- bad
        be_substream->stream =3D PLAYBACK

This causes a data race on be_substream->stream, silently skips triggering
the playback CPU and codec DAIs, and dispatches .trigger(START) to the
opposite-direction capture codec DAIs.

> +/* DAPM counterpart, so the DAI's own direction widget gets updated */
> +static void soc_pcm_dapm_update_dai_at_stream(struct snd_pcm_substream *=
substream,
> +					      struct snd_pcm_hw_params *params,
> +					      struct snd_soc_dai *dai, int stream)
> +{
> +	int saved_stream =3D substream->stream;
> +
> +	substream->stream =3D stream;
> +	snd_soc_dapm_update_dai(substream, params, dai);
> +	substream->stream =3D saved_stream;
> +}

[Severity: Medium]
Does omitting the stream =3D=3D saved_stream check here introduce a KCSAN d=
ata
race on substream->stream for every ASoC PCM link?

Unlike soc_pcm_dai_hw_params_at_stream() and soc_pcm_dai_hw_free_at_stream(=
),
this helper unconditionally performs two plain stores to substream->stream =
on
every __soc_pcm_hw_params() call, even when multi_direction_codecs is 0.
ALSA core paths such as snd_pcm_info() and snd_pcm_poll() read
substream->stream without card->pcm_mutex, so this races concurrently on all
ASoC links.

Since dapm_update_dai_unlocked() only copies substream->stream into a local
dir variable, passing stream explicitly would avoid writing substream->stre=
am
altogether.

[ ... ]

> @@ -1053,6 +1113,10 @@ static int soc_pcm_hw_clean(struct snd_soc_pcm_run=
time *rtd,
> =20
>  	/* run the stream event */
>  	snd_soc_dapm_stream_stop(rtd, substream->stream);
> +	/* Flip only codec-side widgets; see __soc_pcm_prepare(). */
> +	if (rtd->dai_link->multi_direction_codecs)
> +		snd_soc_dapm_codec_stream_event(rtd, substream->stream ^ 1,
> +						SND_SOC_DAPM_STREAM_STOP);

[Severity: Medium]
Does calling snd_soc_dapm_codec_stream_event() here bypass pmdown_time
deferral?

On a playback link with ignore_pmdown_time =3D=3D 0, snd_soc_dapm_stream_st=
op()
defers playback teardown via rtd->delayed_work (snd_soc_close_delayed_work(=
),
which only stops playback), while this call immediately powers down the
opposite-direction codec widgets synchronously during hw_free.  That
decouples the companion feedback chain from the primary playback chain for =
up
to rtd->pmdown_time ms and defeats power-cycle coalescing between back-to-b=
ack
streams.

On a capture link, the flipped direction is playback, so this bypasses
pmdown_time pop-suppression deferral for those playback codec widgets
entirely.

[ ... ]

> +		ret =3D soc_pcm_dai_hw_params_at_stream(codec_dai, substream,
> +						      &tmp_params,
> +						      codec_stream);

[Severity: Low]
Does snd_soc_runtime_action() still track the active count under the
unflipped direction for these opposite-direction codec DAIs?

__soc_pcm_open() calls snd_soc_runtime_activate(rtd, substream->stream),
which increments dai->stream[substream->stream].active for every DAI on the
link.  When soc_pcm_dai_hw_params_at_stream() invokes a flipped codec DAI
with substream->stream set to codec_stream,
snd_soc_dai_stream_active(dai, substream->stream) returns 0 for the directi=
on
being configured and 1 for the unsupported direction, which also causes
soc_pcm_hw_clean() and snd_soc_playback_digital_mute() to treat capture-only
flipped codec DAIs as active playback streams if they define .mute_stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D2
