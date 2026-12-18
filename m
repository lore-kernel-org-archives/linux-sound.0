Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577708;
	b=cKogXjPKyGAF8oXibf5kYJ9z72a5cu8sSuOTGL2M227cFbrqxvznRrO4TB5bCnvpggdX
	 ekLTwYK9eQz8r6iWE2+Ew2vX944oOQqfYmWIk8dX453XBuJXg61QIU32olLDo3c1ZCpJA
	 8gDaALMVtTBpEs7jb0YpqatvjwnQ2rs8kDjUsXRKZKBbF7PhT8vXaYUSnxlLM8P69+Rg3
	 1dX43H52sKJvkzLT0egSSwyFbEonhDvUeGTuCshIEeoLdOH98h8XeIj7UHZA/v8ReE8e4
	 EwC6szfyKVVMXQdr0vb5zAheYiHZ5tp37xq8A1UBlspjqWEt0vAZFJ5oApLNXrZhF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J1fRzBVyrzhuavfzvLPB/vWDYt4LkIj2VDr7vf7xTHg=;
	b=L881XGowdljEc+2xnxxOXssOBJPx2IRph5O2b8C+OkoiG9a4GS0hHoLSD2jXij7C8vVk
	 LChAaX8N4Nay9g3e1/JYtrZ0g1GQVgdiIRTAgvt34v03mDgNq2dxHQ4vEXLQpzTLunAkk
	 L7fQX1ztDujyMUL7qEi2uwrma9CVkj7mQ/4vgWUR/mIF3RMjAulCkBkvLmb+bF0eg/V2u
	 V+TIFo33orMOHNSYep6Zgx9oqx5XivgJZ55UBtMVkqsb7S28X9lj7Y9woC8qUWhP814zE
	 PYXzqV60mKpEiXoOscv9XlBsxjzO0Fd77d97DnylJGAf/pTvktOQloCKCUDvYsJtGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol0naydC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2904606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 07:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol0naydC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED281F000D9;
	Fri, 18 Dec 2026 07:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577707;
	bh=J1fRzBVyrzhuavfzvLPB/vWDYt4LkIj2VDr7vf7xTHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ol0naydCqpqYfLV0/nEEyjU2NO4U/geOmlBFXtmOxpGGJt8EKhqU7hQQt9sxPZcsU
	 4rRM6JLqjZDOOiko+q0bHgRAikmvsN0GfzOlnW7f+pXWS4BnTv+dJ4p9/uqUNFxodl
	 TxiO33qbZSrpRfvH8NicD8zCbz/ij6yNWIyYKzmpqBnitST1P/J0zAj5VKo2I+cFCw
	 iwG1NcwymcMMkTUB1vPwoqdAUFPYKXNHKmh3EHJIQI4xk4jgo3oPdRysEtdt9L9B1/
	 zJrC/HWfSjY4+kxHOXiIx/YY8hKiuZNU4HEKbQMZ4CjMK6UQ3z0U9FywrmI2xY5p6H
	 7Rpl6DP1rtLxg==
Message-ID: <sashiko-outbox-276871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: cs35l35: Replace static rate constraint with
 SNDRV_PCM_RATE_* mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
References: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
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
Date: Fri, 18 Dec 2026 07:08:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: cs35l35: missing Fixes trailer for DPCM rate constraint
  fix
--

commit 62974e9bf8745410fbe1e329d5adec31bbfa39b4
Author: Devon Openheim <devopenm@proton.me>

> ASoC: cs35l35: Replace static rate constraint with SNDRV_PCM_RATE_* mask
>
> The cs35l35 driver declares SNDRV_PCM_RATE_KNOT on its DAI streams and
> registers static snd_pcm_hw_constraint_list rate tables in
> cs35l35_pcm_startup() and cs35l35_pdm_startup(). Neither rate list is
> ever modified at runtime.
>
> In DPCM setups where the backend runs at a fixed rate via
> be_hw_params_fixup (such as 48 kHz) while a frontend (such as an 8 kHz
> voice call DAI) has dpcm_merged_rate =3D=3D 0, calling
> snd_pcm_hw_constraint_list() in the backend's startup() callback
> mutates the shared fe_substream->runtime and rejects the frontend's
> 8 kHz rate.
>
> Replace SNDRV_PCM_RATE_KNOT and the startup() hw_constraint_list calls
> with static CS35L35_RATES and CS35L35_PDM_RATES SNDRV_PCM_RATE_*
> bitmasks on cs35l35_dai[]. Non-DPCM links and DPCM links with
> dpcm_merged_rate =3D=3D 1 still enforce the exact same rate masks via
> snd_soc_runtime_calc_hw() / dpcm_runtime_setup_be_rate().
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes a DPCM runtime bug introduced with the initial driver's static
rate constraints.  Should this include:

  Fixes: 6387f866a2cc ("ASoC: Add support for Cirrus Logic CS35L35 Amplifie=
r")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-cs35l35=
-static-rates-v1-1-ea7192ad91aa@proton.me?part=3D1
