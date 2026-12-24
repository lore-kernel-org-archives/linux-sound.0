Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123789;
	b=2Ep6WA1QDiTLlbT2Ff0qyuvJgUbIbQa/O3b1NHwu0vMAb/0j9KxuQf+OWCGEyZpuxFza
	 yX/f5sTMRAf+l2vZqDmEDT0hOwT2Ih+tKECL9/FlrENFIIXk0ieVIzeFDUrYbGPU37pmK
	 XxXgqDi4vdYnRNKqwLrcG3P2cHEl2y2p8JL25uyqYIwHQGHe814giGqcwMhRd0b3LYKB2
	 ya8+5VIyFhgx/49fc/gJLnpjpkTx+Cyxvs8SfuLEsI0MGudV+sqD0caJwhjNm33vLBsno
	 Ts+PX8uxeIhlLXeThs117R5QUiXwmvhYvJ6PucK6Pu9kGPLqXwjLxKbz1edyU9fc7xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hUbhz4i4V0qp/QV8ZEL7yQYPmy+7adel/dF0v51es8w=;
	b=pBjJ5jM8cYVhCWO3POvQaLiviGImLiUUl//0mick2/pBvZCyypkfC95LuoxQaRZ8q+K+
	 ZTs7pA4XPqJhfMm85EAWuvXF+Dx8IytINWWzf975D51+v1qlSb47x9MPUqI78D4XW+lw+
	 7kqLkbiC3gfExE1LU7nZpBejr48R2hMtrnU2QtVE3BzLKeITHLu4TcBndDeOUAOAkg1qQ
	 jgcR5LVGkWsDcYTWICELJyydH12fdwYJ9TxT1yAHkjlXpfhcFfK1F8eMuxjr/7aQY724u
	 CMLjNrhzPyW0JODfNAC66QgTpGrj8NJWDZWkBABO4Zs+jq6jXDLr8aKAyscJdPIm9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GxJZOiL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CE4606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxJZOiL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB4A1F000D9;
	Thu, 24 Dec 2026 14:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123788;
	bh=hUbhz4i4V0qp/QV8ZEL7yQYPmy+7adel/dF0v51es8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxJZOiL/hEFoQhoPG/EHjOcFXxqQE+d5/WrKdpRotM4SgY/7kUJ930DTawIxL5obE
	 AJi+AkOgpecv0VPICTNBMXsvyB+0E0l9kvYNJ2lrZf7CJ6iDfwVdXAy0WAWJ95E2e4
	 xTAmvAqaqYKSVJVqWhKNER31eNBq1tkIKh1gK3upzs0OeYQKUM4F8s5LYfyaRhXgDK
	 ks/nCZlhzLxVj1KQjTJxYLy8qs2ktKemOu9p1KUSVUTjQXsYN83oUBzfuFxRu36lmB
	 Sv7vHDdLUaVrEFUsdBY6HQu/51QrGC6hbzGi2rZAL2ktOBgVEE3m5m2efrkCIXA/Lq
	 KTFqn19rzqdiw==
Message-ID: <sashiko-outbox-287446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] ASoC: renesas: rz-ssi: Fix period elapsed reporting
 with a single period
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-3-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-3-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:49:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: renesas: rz-ssi: single-period short buffers still hang
  with -EIO
--

commit 0a118110014f6ad3305286d8f9827ba91d52360f
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single period

This commit replaces period index tracking in rz_ssi_pointer_update() with
a per-period frame counter so snd_pcm_period_elapsed() is called when a
buffer has only a single period.

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index 8bdffb48df4dc..2dde30a20b5c4 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c
[ ... ]
> @@ -455,10 +454,10 @@ static void rz_ssi_pointer_update(struct rz_ssi_str=
eam *strm, int frames)
>  	if (strm->buffer_pos =3D=3D runtime->buffer_size)
>  		strm->buffer_pos =3D 0;
> =20
> -	current_period =3D strm->buffer_pos / runtime->period_size;
> -	if (strm->period_counter !=3D current_period) {
> +	strm->period_frames +=3D frames;
> +	if (strm->period_frames >=3D runtime->period_size) {
> +		strm->period_frames %=3D runtime->period_size;
>  		snd_pcm_period_elapsed(strm->substream);
> -		strm->period_counter =3D current_period;
>  	}
>  }

[Severity: Medium]
Does single-period mode still hang with -EIO when a period is shorter than
two jiffies?

rz_ssi_pcm_hardware allows periods_min =3D 1 with period_bytes_min =3D 32, =
so a
single-period buffer can be well under two jiffies (under 8 ms at HZ=3D250).
When a period completes, strm->buffer_pos wraps to 0 before
snd_pcm_period_elapsed() runs, so rz_ssi_pcm_pointer() reports pos =3D=3D 0:

sound/core/pcm_lib.c:snd_pcm_update_hw_ptr0() {
    ...
		delta =3D runtime->hw_ptr_interrupt + runtime->period_size;
		if (delta > new_hw_ptr) {
			/* check for double acknowledged interrupts */
			hdelta =3D curr_jiffies - runtime->hw_ptr_jiffies;
			if (hdelta > runtime->hw_ptr_buffer_jiffies/2 + 1) {
				hw_base +=3D runtime->buffer_size;
    ...
	if (runtime->status->hw_ptr =3D=3D new_hw_ptr) {
		runtime->hw_ptr_jiffies =3D curr_jiffies;
		update_audio_tstamp(substream, &curr_tstamp, &audio_tstamp);
		return 0;
	}
    ...
}

When userspace blocks in read() or write() with no mid-period pointer query,
new_hw_ptr stays 0 and hdelta is 0 or 1, so the wrap check fails.  The core
then resets runtime->hw_ptr_jiffies and returns 0 without advancing hw_ptr,
so later interrupts fail the same check until the stream times out with -EI=
O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D2
