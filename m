Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385681;
	b=fmbSFebKCjstH+W2hjNKCdec687OXA48/DeWAIJEeg5/5s6Negye3NXiZxLznqDzYF1A
	 aSKK32H5qMlv5ljgFKNPePkpBROiqsZmlkD/qnIIdkntD13oprl7xsiXWlYqZ6fbXLrGH
	 PZveZU6Fg78jdMdzY8hqvnR9PmXP+taKQbXdUgFLzndy2iSQdUG7CVdpPaZAl5QORUGg1
	 Oph2UROP4AWIF8t8udht1UVJgzjhCk+gjZbd4KEVj9cguV4BYbIevnWPjNq/KuwJdyE1l
	 rKvgmpf/k829P5RZ0hzQjxylkfe+p3bialfztixGzNbGONh4L1wcY5xDTJ2UALJ/Oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0S6txFz6dRc078zw9GbAYfBTipHVaW2GG8ws/10HVU=;
	b=yDSKP1Yl5ONzIZM+NJR2zPtjofWxD8vUjQQDwYO/NRIQjDWnf9QytPnQ/err/XVhMB4i
	 VDQ5DOU3tM5ZK3WywjnTiDqcTvmHAqoeGoHGL3YfNF5ZKolJcjft3mgB81V8C2P5JvKJd
	 v02NmyCbjNTDpmdCV+Xaz17tYtIGkDcRy884A58UQWbIA/Q4xEQjB5Gnww4wNYQxd+q3c
	 utl7RtyjiF34BS0qagT+AYflEbwmBx01CBvDDrm52fF+Fkcro5IZpN3/zwL+ouDhEQN4g
	 5twnn6+2AuZYKy35ULnGMpqbqGrR6Ylp3xsGeAQmtOe4mRF1/RJBcc8eT26117tpqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpD9AC9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B42606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpD9AC9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3C571F000D9;
	Sun, 27 Dec 2026 15:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385680;
	bh=v0S6txFz6dRc078zw9GbAYfBTipHVaW2GG8ws/10HVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpD9AC9AVuJxed0tem3t9G/Mf4kP0Zt1ykrdMKamt1db/FHtfIeU3EV9N2+MmnjGS
	 JL6wQuROG0N/r4YeE/6BvpTt1n4+kYJnUIpamMGo1PkAJb4APeS3nk0/Pwe0ptR9kE
	 DjHXg6CMyuajD29LyYNgm/EwECXR/U3xZECWfFyPHZwb9KL5gB7hp0zB33XCysWwAW
	 co9IZZ6czLVrnlsyG7qzAGUPfMxNoTlr2qCJuKELCwI6YSQKmnMANy54hXqfO0QYDg
	 l0weom07fYiE4v7GbU8vHw3v1WT4voOKFsmylWLeTlwG6o+q8Xz6WQ/DTifzZyoymm
	 4v30T7UKCYw6A==
Message-ID: <sashiko-outbox-289650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on
 power-down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227152631.2812750-2-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
 <20261227152631.2812750-2-alex092lap@gmail.com>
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
Date: Sun, 27 Dec 2026 15:34:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: es8389: non-standard AI co-author and session trailers in
  commit message
--

commit 1c843a277ee151128047f1fb2776981043f65c58
Author: Alexander Grec <alex092lap@gmail.com>

> ASoC: codecs: ES8389: keep the pin pulls on power-down
>
> The last write of es8389_remove() and es8389_i2c_shutdown() clears
> ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
> address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
> from address 0x12 instead. The address pin probably depends on the intern=
al
> pull. The next probe then gets no answer, until power is removed.
>
> Leave the register alone. The codec still answers after all the other
> power-down writes.
>
> Found and fixed with an AI coding assistant (Claude). Tested on an
> Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
> board support, over repeated module loads and unloads, a warm reboot and
> two cold starts.
>
> Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
> Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
> Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
> Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
> Signed-off-by: Alexander Grec <alex092lap@gmail.com>

[Severity: Low]
Should the Co-Authored-By: and Claude-Session: trailers be dropped?

scripts/checkpatch.pl flags Co-Authored-By: as a non-standard signature
tag.  Kernel co-authorship uses Co-developed-by: paired with a
Signed-off-by:, and Documentation/process/coding-assistants.rst notes
that only humans can certify the Developer Certificate of Origin.

The Claude-Session: trailer also points to a private session URL, and
the commit message body already discloses the AI coding assistant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227152631.2812=
750-1-alex092lap@gmail.com?part=3D1
