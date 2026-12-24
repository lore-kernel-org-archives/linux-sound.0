Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123848;
	b=m/JJnXKMFmkqzyu2axU6TxkV+FGSuhjCuc2zIMxjmUs4Bl/ba2PyqCb0h3kOAl28QN7I
	 rQ29dSgcaPeFWCzZ81MsxwHhbzeLAXD2CUYh3JmWYjUyqAw7iftMwdAyS2V/TVt5yKRiD
	 3jYFJF7BIQm1BObhRwu8QZrPmVrUExon8Mky4ten8MVjIMTBfOe+WUBvZaAJaGQ/61M5y
	 dVmy8G+DXtgRVRL+Th0k0FBhl51pVCJmamX2SJLYSuidIV8H+omIS7YJVW0MuCz7HRo8W
	 ZThEUhqJueiCgNwv+LZ6VHmmAbdOHqle1CVNfzqfR57BzoTfb5UHEGvc60WOzpZPR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjsKP2RP1stNZe/E/KKQ4OLanAHhLpDuSkm3Rr4DYkY=;
	b=0V6ovh6O4o54JJq8enRKTm1D8ASPK5+zm2X+6TncsNHkVD9kae8TYbbzszz8QgE+rstc
	 rK265Umbc5tpoLJhaFnss7y/vsyj45SM8F9jub2FEUj0Pw7VAr3V2Xpn1dv4icllA0iK+
	 EQWxdvrz8Yze0k3J3Zq4i/dlpvwNp7VuwBLdy9/G8jcB4SuJZoPd0l57YkAlmNpKgcJBF
	 o8/BgoRtKPD+FptcuBHvNRF+TW41YK3k68Aq8QbG1ob/lhNz+JVPjiciKXrHSe3X1Ri7s
	 uidfprKn32qfzXECya2uDFocC9m0leq7XV63SG+J37FsYfmwWtWvsyv7D+WIG/nB3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfweEoJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4391E606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfweEoJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA58A1F000DA;
	Thu, 24 Dec 2026 14:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123847;
	bh=HjsKP2RP1stNZe/E/KKQ4OLanAHhLpDuSkm3Rr4DYkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lfweEoJ0gvxKDgvv9sQe1Dbh/LHqZLFvl1aJDBvQkSKa6a60lxbCt78Ir8hx8mwZC
	 diYGK6MPt28aIpRmkuiV5Og+t0zNpNQ6XQevndOZmQ4ZiSw/3OFPXieQrkskX4ZTMg
	 xStDF9LHS938GpJkdWNAjSBpC1foCF3a3v/vYNYUae21TO5zIs4lBmx0Hh3LHCWxyR
	 HQqAVs6SgvO85MS1595RsssImAYH3brM+TPI6yb+MaE6HNkjfh2q7PBXdIM3AAtrsf
	 Jjexuj4FkLDdBdZhhMcMC5y6N3FuunojanrFL5J9VZbgMq78AViDmpNBO//z/iugqP
	 iqRU0/oRx352g==
Message-ID: <sashiko-outbox-287449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] ASoC: renesas: rz-ssi: Do not use read-modify-write
 to clear status flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: linux-sound@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224143447.519469-7-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
 <20261224143447.519469-7-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 14:50:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: rz-ssi: missing unwind on rz_ssi_start() DMA FIFO
  timeout
--

commit e3d99f8a2d3436fe3500ca8fed14c0ec0c502bea
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

ASoC: renesas: rz-ssi: Do not use read-modify-write to clear status flags

This commit replaces read-modify-write updates of SSISR and SSIFSR with
direct writes of the inverted status masks so that clearing one flag does
not accidentally clear another flag set concurrently by hardware.

> diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
> index 5afeeef49170d..6544a5d601c35 100644
> --- a/sound/soc/renesas/rz-ssi.c
> +++ b/sound/soc/renesas/rz-ssi.c

[ ... ]

> @@ -368,9 +367,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, stru=
ct rz_ssi_stream *strm)
>  	}
> =20
>  	/* Clear all error flags */
> -	rz_ssi_reg_mask_setl(ssi, SSISR,
> -			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
> -			      SSISR_RUIRQ), 0);
> +	rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
> +					     SSISR_ROIRQ | SSISR_RUIRQ));
> =20
>  	strm->running =3D 1;
>  	if (is_full_duplex)

[Severity: Medium]
Does the DMA TX FIFO fill timeout added in commit "ASoC: renesas: rz-ssi:
Fix channel swap" leave the hardware in a broken state when rz_ssi_start()
returns early?

In full-duplex mode, rz_ssi_start() stops the already-running peer stream
with rz_ssi_set_idle(), enables the error and FIFO IRQs in SSICR/SSIFCR,
and releases the FIFOs from reset before polling SSIFSR for TX FIFO data.
If that poll times out, it returns -ETIMEDOUT without unwinding.

ALSA's undo path then calls rz_ssi_stop(), which returns early without
touching hardware because the peer stream still has running set.  The peer
stream stays halted in hardware while ALSA treats it as running, and the
failed stream's IRQs and FIFO remain active.

On SNDRV_PCM_TRIGGER_RESUME, snd_pcm_undo_resume() skips the suspend undo
for a still-suspended stream, leaving SSICR error IRQs, SSIFCR_TIE, and the
TX FIFO enabled even in half-duplex playback.

In rz_ssi_interrupt(), error recovery also ignores the return value of
rz_ssi_start(), silently wedging one or both streams on a timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224143447.5194=
69-1-claudiu.beznea@kernel.org?part=3D6
