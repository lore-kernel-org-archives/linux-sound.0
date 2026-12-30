Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619517;
	b=Htzp9Dl5ilj90+xp+3OFZWH+UFOj297W1XHMlpxSS6e2TsnUSpeacgAHzoCYu5B77LNg
	 YeRxoQXXI4AZfmMshukZy+SEdeVwYVGNC6TQQDgj+6OF4iTIysOKtfSsfBGJxQdMBwRs5
	 U9CCSkxCJUcikEVhqD3mhG64ftEyPLHwW39Jis2jJcnV8aUYeJXF3D1bUF7XTFz7Fnpw9
	 HPFQWwv85IImfQgPfCzumsSRyjRiSlp0KWM1Elya63rto/TyIrOBGwZ7DpT3ZnZRNqIpQ
	 UECQA8daXQvo/KagKBSIXvvgMmaR9I2ejiM7yFz7ZmGONhBzhUkopJ1khxsHs5s4cXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BuzvgVFWltzzdWtRje9qBC0VEg+DUfTu3NWl2JjMPz8=;
	b=OiPoX5oSpln8CB7tjS8HS1v7LY7Y6VWjb2Jotu4vSwadZBQcZGA4r0QmCT8W0WlEFI2T
	 fCU0v6h676ouJ0syQzKaophbimuz41h0jj9lD5MKHkvocEyTnWRpBXNTJvslZA2ybSGEB
	 uKt5Evznki/tRibnBdrTIPTqZ+ye/CZPCJt5bM3QuO5rA/PwdWRVPNTvtdqKCrrZs8dZN
	 hNiQB0I8w1clfWZq1h55Cdy7CEkwnXA1U+3fy/lTWr4URhxcyj/5hesy16qono4315fK3
	 NxLsLdZwO4kiuoye8xNKPgF+TLxMNBgEMPs+UO9nPf3ML+MRnpAgsohLCqkhE8pXzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSjZ3f13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B2606A335;
	Wed, 30 Dec 2026 08:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSjZ3f13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10151F000DB;
	Wed, 30 Dec 2026 08:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619517;
	bh=BuzvgVFWltzzdWtRje9qBC0VEg+DUfTu3NWl2JjMPz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSjZ3f13l56Q88hvyBUthg/w9fFv8eY64lZ8vBMvGbuH/GkY/Z2ipym6I5bP6GuV8
	 jXPrE0Uyyqeh96Xolw/oHRFd6jnsEAnA+ow00c+y4Ymqw+OtfyxTr/II6OneYEx8r4
	 D7JPR2NrHTGPdbv8awE5WBAz4vF0YdJ7hvLdLo2DgeiknlsnWZmMzePD0bwQ9PebiR
	 8cbGFPnYwYenbDzjuWt0wdQUYx2fGA9dkBmti+IkdORnAb7eZ7hcbw+U8PUC5hyeYD
	 KCVg0vjUy+1NaFL5csyctXEu95idTdF/ig07omveq9mm4btjhE2YqyKLMzmNWSVCQS
	 qw/C7rAxbRZ4g==
Message-ID: <sashiko-outbox-292491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ASoC: qcom: sm8250: cap Y700 playback to 48kHz
 for CS35L45 protection DSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <179861873018.9388.8861697667021939487@163.com>
References: <179861872626.9388.4041115127084787641@163.com>
 <179861873018.9388.8861697667021939487@163.com>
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
Date: Wed, 30 Dec 2026 08:31:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ASoC: qcom: sm8250_snd_startup() caps rate for all boards and
  BE links
- [Medium] ASoC: qcom: sm8250_snd_startup() adds undisclosed 44.1 kHz
  rate floor
- [Medium] ASoC: qcom: sm8250_snd_startup() enforces FE rate cap in DPCM
  BE startup
- [Medium] ASoC: qcom: sm8250: BE startup rate cap bypassed on shared
  multi-FE playback
- [Medium] ASoC: qcom: sm8250: runtime DAPM BE connect bypasses and
  leaks FE rate constraint
- [Medium] ASoC: qcom: sm8250: data race on FE hw_constraints in
  sm8250_snd_startup()
--

commit cc2b1c9a63a2ff680d6ae1ed00af880ecd5e30f9
Author: River Zhou <riverzhou2000@163.com>

ASoC: qcom: sm8250: cap Y700 playback to 48kHz for CS35L45 protection DSP

This commit adds a playback sample rate constraint of 44100 to 48000 Hz
in sm8250_snd_startup() to restrict playback rates for the CS35L45
protection DSP.

> diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
> index 89e5259388b98..9be9a5ad53f7e 100644
> --- a/sound/soc/qcom/sm8250.c
> +++ b/sound/soc/qcom/sm8250.c
> @@ -116,6 +116,10 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_=
pcm_runtime *rtd,
> =20
>  static int sm8250_snd_startup(struct snd_pcm_substream *substream)
>  {
> +	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
> +		snd_pcm_hw_constraint_minmax(substream->runtime,
> +					     SNDRV_PCM_HW_PARAM_RATE, 44100, 48000);

[Severity: High]
Does this unconditionally restrict playback rates for every board and
backend link handled by sm8250.c?

snd_sm8250_dt_match[] serves nine unrelated board and SoC compatibles,
and sm8250_add_be_ops() attaches sm8250_be_ops to every DPCM backend
link regardless of endpoint type.

As a result, playback rates outside 44.1 to 48 kHz regress across all
those boards and on non-CS35L45 outputs such as DisplayPort, USB offload,
and WCD headphones.  If this cap is specific to Y700, it should be scoped
to that board or handled in the CS35L45 codec driver.

[Severity: Medium]
Why does this set a 44100 Hz minimum rate when the commit message only
describes capping the maximum rate at 48 kHz?

QDSP6 playback front-ends in q6asm-dai.c and q6apm-dai.c advertise rates
down to 8000 Hz and resample them to the fixed 48 kHz backend.  Passing
44100 as the lower bound causes SNDRV_PCM_IOCTL_HW_PARAMS to reject valid
sub-44.1 kHz playback streams such as 8, 16, or 32 kHz voice audio.

[Severity: Medium]
Is constraining the front-end runtime from a DPCM backend .startup
callback the right layer here?

Every link using sm8250_be_ops also sets link->be_hw_params_fixup to
sm8250_be_hw_params_fixup(), which forces the backend rate to 48000 Hz
in dpcm_be_dai_hw_params() before configuring the backend CPU and codec
DAIs, while QDSP6 resamples the front-end stream.

If CS35L45 protection DSP firmware genuinely cannot run above 48 kHz on
links without a 48 kHz fixup, that limit belongs in the CS35L45 codec
driver (where CS35L45_RATES advertises 88.2 and 96 kHz) rather than
mutating front-end hw_constraints from a generic machine driver backend.

[Severity: Medium]
Can a second playback front-end sharing an active backend bypass this
rate constraint?

When a second MultiMedia front-end opens a backend that is already in
use, dpcm_be_dai_startup() skips __soc_pcm_open() because
be->dpcm[stream].users is non-zero.  sm8250_snd_startup() never runs for
that stream, leaving it free to select rates up to 192 kHz.

Compressed offload front-ends opened via soc_compr_open_fe() also bypass
this cap because they do not run snd_pcm_hw_refine() on hw_constraints.

[Severity: Medium]
What happens when a backend is dynamically connected to or disconnected
from an open front-end via DAPM mixer controls?

When dpcm_run_update_startup() connects an idle backend to a front-end
that already negotiated 96 kHz, sm8250_snd_startup() only narrows
hw_constraints for future ioctls and does not revalidate the active
rate, so the 96 kHz stream proceeds into playback.

Conversely, when a backend disconnects or dpcm_run_update_startup()
unwinds on error, dpcm_be_dai_stop() only clears be_substream->runtime
and cannot roll back hw_constraints, leaving the narrowed [44100, 48000]
rate limit permanently stuck on the open front-end.

[Severity: Medium]
Can calling snd_pcm_hw_constraint_minmax() from sm8250_snd_startup()
cause a data race on fe_substream->runtime->hw_constraints?

ALSA PCM assumes hw_constraints is only mutated during open and never
takes card->pcm_mutex when reading it.  When a DAPM update connects an
idle backend to an open front-end (for example, a secondary stream that
skipped startup on a shared backend), the two paths hold disjoint locks:

CPU0 (PCM ioctl)                    CPU1 (DAPM mixer update)
snd_pcm_hw_refine_with_lock()       snd_soc_dpcm_runtime_update()
  snd_pcm_buffer_access_lock()        snd_soc_dpcm_mutex_lock(card)
  snd_pcm_hw_refine()                 dpcm_run_update_startup()
    constrain_interval_params()         dpcm_be_dai_startup()
      snd_interval_refine()               sm8250_snd_startup()
        reads rate interval                 snd_pcm_hw_constraint_minmax()
                                              snd_interval_refine()
                                                writes rate interval
                                                  <-- data race

This causes unsynchronized multi-field writes to the shared
struct snd_interval, permitting torn reads (such as min=3D44100 with stale
max=3D192000) and inconsistent refinement in SNDRV_PCM_IOCTL_HW_REFINE and
SNDRV_PCM_IOCTL_HW_PARAMS.

A write-write race also occurs during open after dpcm_fe_dai_open()
activates the front-end and drops card->pcm_mutex, letting a concurrent
snd_soc_dpcm_runtime_update() race with snd_pcm_hw_constraints_complete()
and clobber the [44100, 48000] constraint back to [8000, 192000].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861872626.9388.4=
041115127084787641@163.com?part=3D2
