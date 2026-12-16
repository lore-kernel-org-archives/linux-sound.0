Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409161;
	b=iqAncAanRrnpzyfTVMOWJd6scg71fqB2MZKavrj0W9DNlXKkC7Xs5WSyzuQk14hBwi51
	 9saVDHCUEgsBr8GmsVEy1r7wJUH0KtSENPDQu6ie1OvNGQLsFPkkFzJleqd0go8Ec5MPz
	 wrcoCsCnJuPFIv7h5hvEYh58m1k1/5O8t/Jsz5byguVuaJzoUGaimB+HD5KIXmYcWCb/y
	 Bu93tZrJj+xvbgd0YfxLWrKKGJofF0zXh7yPqaxrMla1lZq/bAYt7iq/Tnpz/V7PeWkNJ
	 N+aA5RNQ7aPKQCRuoM2hxxNCWvmTK6uDzviTTLtARNvOc3mA51PKlZc1rpAw2eYI3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZChCI1HrAADopBODllNzPezbejpXvwL6hLNN3kCs2Jk=;
	b=RP09vlBcyysd2576RJ+OI61yjVuMg950v/bN3NYt0pSNmc956xVI+U2VwuBgOTaca/Pl
	 ak1xWc/IokPpHrTk9yilsWfsa4M0cBkkZ/RFlHSc7vC1f2GNURqW6gurssgb6SfzwTOu4
	 5/qEnGMhMZcILOjywhXgBKwvID+7mqzODN1BFGZNm6hirazqDspJVQ/kmWl7LeD/A00g/
	 V+C4jo13Y2kJM2wDruxY9vxXnybt4qnoHeZ6i+iS845o1jO1eRTqU44VMnlv78UmnivQt
	 UUU98cuWbbwd01U83aFEkTJgZrGSQi0Ywo//18TWuCBTGPL7s8i2v3UszriAiboP69Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgN+fdn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50215606A32E;
	Wed, 16 Dec 2026 08:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgN+fdn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3EB1F0156E;
	Wed, 16 Dec 2026 08:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409161;
	bh=ZChCI1HrAADopBODllNzPezbejpXvwL6hLNN3kCs2Jk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgN+fdn8ut4hrdcRrwRIUfM8H1Glu5082ahZCZAp3nc8B3Nuy1Ahd6nUV1cv/Ol1t
	 uzlfovhWDz9iJhJrcyq2cF0uAe9jnaN6zBBmyUFWUHOaQR/EgLxYj/XmIi/ZeH8j/C
	 RtADw30VZShrRs7oMBCvNVIhXs2QGzebjphLI6PqgqYbDsCZfhmecQmhzV8/GfdEwQ
	 uE+GMu3tuuYdd4e/WNOKLI4IVUhB0G5bhtLjCFGfw4sjKGjy53PuAO888IrRXSvbv2
	 DshAirvGfq7R9EcdEs9U6dZcYyzZK+7SEgSE7dsK/XU3JTQeyZczIX2DhvGjOPLaRj
	 z0wmWDUxvCXqg==
Message-ID: <sashiko-outbox-272477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/25] ASoC: qcom: audioreach: cache VI calibration
 results per speaker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-14-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-14-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:19:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: qcom: race between audioreach_arm_vi_calibration() and
  stale VI events
- [Low] ASoC: qcom: audioreach: misformatted negative Q24 in
  sp_vi_q24_to_int_frac()
--

commit ea9c002bd8d915fbd2bae4e5870ec363976076e9
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: qcom: audioreach: cache VI calibration results per speaker

This commit adds a mutex-protected cache for per-speaker VI calibration
state and measured R0 resistance in audioreach, logging each state once
per speaker and recording R0 when all speakers reach a terminal state.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index b7a5b1625e663..c132610a8391a 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> +static int sp_vi_q24_to_int_frac(s32 val, int *frac)
> +{
> +	*frac =3D (int)(((s64)(val & 0xffffff) * 1000) >> 24);
> +
> +	return val >> 24;
> +}

[Severity: Low]
Does sp_vi_q24_to_int_frac() format negative r0_cali_q24 values
incorrectly?

For a negative non-integer two's-complement Q24 value, val >> 24 floors
toward negative infinity while val & 0xffffff is the positive remainder
above that floor.  For example, -0.5 ohms (-0x00800000) produces
r0_int =3D -1 and r0_frac =3D 500, logging -1.500 ohms instead of -0.500
ohms on out-of-range VI_CALIBRATION_STATE_FAILED readings.

Values in (-1.0, 0.0) also lose the minus sign when r0_int is printed
with %d.  Formatting the sign separately from the unsigned magnitude
(using unsigned or 64-bit negation to avoid S32_MIN overflow) would
handle both cases.

[ ... ]

> @@ -1493,6 +1615,14 @@ static int audioreach_register_events(struct q6apm=
_graph *graph,
>  	return rc;
>  }
> =20
> +static void audioreach_arm_vi_calibration(void)
> +{
> +	guard(mutex)(&sp_vi_r0_lock);
> +
> +	sp_vi_r0.armed =3D true;
> +	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
> +}
> +
>  static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
>  					    const struct audioreach_module *module,
>  					    const struct audioreach_module_config *mcfg)
> @@ -1520,6 +1650,8 @@ static int audioreach_speaker_protection_vi(struct =
q6apm_graph *graph,
>  		return -EINVAL;
>  	}
> =20
> +	audioreach_arm_vi_calibration();
> +
>  	rc =3D audioreach_register_events(graph, module);
>  	if (rc)
>  		return rc;

[Severity: Medium]
Can a stale EVENT_ID_VI_PER_SPKR_CALIBRATION frame corrupt sp_vi_r0
right after audioreach_arm_vi_calibration()?

Because sp_vi_r0 is module-global with no graph, port, or generation
tracking and VI events are never unregistered on stop, late per-frame
events from a previous run can still be queued on apr_rxwq() during
PCM re-prepare:

CPU0                                CPU1
q6apm_lpass_dai_prepare()
  q6apm_graph_stop()
  audioreach_speaker_protection_vi()
    audioreach_arm_vi_calibration()
      sp_vi_r0.armed =3D true
      memset(seen_states, 0)
    audioreach_register_events()
                                    apr_rxwq()
                                      audioreach_vi_calibration_event()
                                        sp_vi_r0.r0_cali_q24[] =3D ...
                                        sp_vi_r0.armed =3D false
                                        <-- latches stale R0, disarms run

The stale frame sees armed set and seen_states cleared, so it wipes the
previous cached result even if the new graph is never started.  If that
stale frame is terminal, it also latches the old R0 and clears
sp_vi_r0.armed, causing genuine events from the new run to be dropped.

Unregistering the VI event on graph stop or tracking the active graph
and run generation (and arming after draining or unregistering stale
events) would avoid mixing events across runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D13
