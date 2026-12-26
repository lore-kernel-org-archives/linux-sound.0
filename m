Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291379;
	b=gUIL7G3U/aKZzqEhLkLZHCQPX3IbenliCqA5/yk3TJrO/Oo/FF24VLSK687oaxKnShz8
	 OJGabKn5yga8uiiOLVjPemFUmgwAyv2IxgeRqENyxTomVdRHSLSvk+G4fLChneVzKykx8
	 AxLXIurjXMEbavFFEif1HrA1L5vR5kfZuDXFQTR41bAcn2t544igSpr2kEK9ZOyD3CrMO
	 eiyHxK8m3PXT9/hRcb5TMib6g2xLU7Ujp1E+USLRRVcMaXnMJhGYxM5apnBvGXO1S062o
	 nr4QKFkhWH75fKtVjAT7K1tcfVue5vbo384Hd0oPkE6cqYICFSq6T+28iVsLCe29LTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yzHIjvC+ByJd9CMLugGytqIxDqk7HTS3/5bK2ST7jWo=;
	b=PIQlUgWeqQIiGkxME5m3Wgw1b6dL0iL+uZozt8iWhchHjH5tUF+pAvLzb0av6d+qv+HB
	 6M3UQGbqwpUWoWG6xqhC1/9BRHtwgPPQFC9/PzagNedbBLUMH52/YnnX+spaM0aAE6gCo
	 UzCytza3AyPMQbIvZt9oVqJsQi3hpu6A7C6Kk1VPmIGfWY16MomomoKl+InN4yQKb0hs9
	 9PTmu+NerdDKg1PoCPyAyFYlapB16KJa3t6ChQwDCMZkVFYsoPuZRCMdmJqGc04owRb+Y
	 ocPyAaFO5BKKWK/ZSpLljN+iVSlLIDP0S+OgN3epZQuofADOg+aQQ14TN8PsoyCEhHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMkjRTdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E647606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMkjRTdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283F11F000D9;
	Sat, 26 Dec 2026 13:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291379;
	bh=yzHIjvC+ByJd9CMLugGytqIxDqk7HTS3/5bK2ST7jWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMkjRTdLlZiEG0Vknyd/nyp1PLmPpybZCUfTb37r47pzPLddLlMsZVJaUoY6vuuFj
	 Zm+g7S/ciJ7gsnWiRI8//aihCgR5q46riu0Y0GNtq2iZqN/PHgJ5IEUDPIv/HbgET1
	 lNgAtuH5xIeUedwSctscmCGoxhFI7z4R0QaXlAF4KqFomTfvyFmTQy0YK6G2bjHty4
	 BAHlo4gBe9OWONyoW+1XFIqzGsdD99wjiM4Ed0BeaYE3TZ7HS3RPf8Grz+YUIdO1Uc
	 5eSvQ+aMMPDcD1hwzaUXkusZdIwDnjmgtS3tN0SzVqkVHU2bblcnOZT2H9ZpxEGm6l
	 IfXabgidy+LOw==
Message-ID: <sashiko-outbox-288965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: Intel: atom: Set SNDRV_PCM_INFO_BATCH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Firth" <jasper.m.f@hotmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <SYYP282MB17439A21BD1B0E44BD2185B0DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
References: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
 <SYYP282MB17439A21BD1B0E44BD2185B0DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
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
Date: Sat, 26 Dec 2026 13:22:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: Intel: atom: missing Fixes trailer for commit d927fdae5cb2
--

commit 1380c183e3ae1a5eb3c4eda4b09f363e29aaf4ed
Author: Jasper Firth <jasper.m.f@hotmail.com>

> ASoC: Intel: atom: Set SNDRV_PCM_INFO_BATCH
>
> The position reported for a stream only moves forward once per period:
> the DSP updates it when it signals the end of one. User space cannot
> tell, because the driver does not set SNDRV_PCM_INFO_BATCH.
>
> PipeWire and PulseAudio check that flag to keep more data queued. Without
> it a client asking for low latency makes PipeWire underrun continuously.
> On a Chuwi Hi8 (Cherry Trail, rt5651), "pw-play --latency 256" gave 621
> errors in about 15 seconds.
>
> Set the flag. sst_media_prepare() overwrites the info field, so set it
> there as well, or it is gone when the parameters are set a second time.
>
> Tested on that tablet with both patches built for 6.18.70: the same test
> gives no errors, and playback and capture run at the right speed.
>
> Signed-off-by: Jasper Firth <jasper.m.f@hotmail.com>

[Severity: Low]
This fixes continuous underruns caused by omitting SNDRV_PCM_INFO_BATCH
in the SST platform driver.  Should this include:

  Fixes: d927fdae5cb2 ("ASoC: sst v2: Add mid platform driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SYYP282MB1743BAB45E=
64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM?part=3D2
