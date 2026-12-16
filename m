Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430367;
	b=uINfRhk1L0L/MI4kKBld/0Gmrs1N0Zj+FiAkBXHsRN0xwZDoXnK1NietV6pPtTWVkNJt
	 gKIxL0rZhRvjgXqciFOsLywedPuhk6N2uoefMrpN4KtOili44qy6QWW1OT8sG5WlZmRqX
	 zgdwNMpaEW5ACLCZtzWdaMQj7tTXm00X1yx0a9hrpWNuz4bgrMaEc9oZAr/Jr9Hr5eJB7
	 dq1ikVsqWxeIrWNRfTdZe0Oa271Kgc8ZupRSabj2akm7QhdMn72GuJ2ijU+48E4Usjw+o
	 i7tygUIZfdtK8cvt85lAqfhMnmU8dp/Mrf/9mAILwve5naA53xM5pEg5WX7+MRV01vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6jMiGbfjiFLvlXGIbNV8h5Q6gvkLjhwAOqppg76+OZo=;
	b=yzIy+TtQ8M9RIn/sf9dBeiboMQNzt37yf19uUCcgyaOQTfesIsMhbEcWB+umLfCrFme4
	 AaoFEjDnvCPIzo6HxJxtW7VZ8RZwFUswKKtPrTAQb4SDNL33z9NNkehJ9ykOA+KV7NB2K
	 jkG22OYQf2/PnZqo0tSzmJ7hViOeXco3gRT8/vggrXFawwVDawRTWt4B40EQvlNKooTIa
	 A/jiz6CIBrbLeEbJCGOdEkwADTpRfj25ah2E64xeImuC/7Dki90O/EMPnIDocilY8cfvK
	 QmoFRng8Fe+fSLN3iHJPFsFPXVtHStvf2BU4d5gKiAESOU+P8umLvhlghOYIvs+YKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqTMjils;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C648D606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqTMjils
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECCA1F01565;
	Wed, 16 Dec 2026 14:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430367;
	bh=6jMiGbfjiFLvlXGIbNV8h5Q6gvkLjhwAOqppg76+OZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NqTMjilsDSEys/N0+hA3PjtVABLFXfUbolFdzgYttIjltZDTmaIisTh5exYo5tvoD
	 RCB/zbEc6HQ3Q9QYBsz8aFZDncRhDliG3zrXI1DYSN7SUxtnzgVtkRXIi4Rz/CTOgR
	 jhNq/dW3oLLhj1FaFu+VWE/zHOv2Y2Gwoix2D4gcPCtlCri2TaG+OhdtYPWHeKa79T
	 etQYTLrbBcFbNWp6vyjsJQcwbKbVq1wGRgInKO2aE03c2l5usIgbeFLECdEbQS5OuD
	 svy9OstCCMmwJFD1RZSlUQ/ioG4k+rK3hHG4aNuU2IItq5sLd9R7PoZcJxZygCgxX/
	 /OCNBRYWYoJOQ==
Message-ID: <sashiko-outbox-273178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: mt8173-rt5650: Release DAI OF nodes
 after card teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <5GL5JrYTBpKMkCKuuVDYSA0ZmQNJEP5boc-ZyvpSBUPWMIIaUpnVGD8MOtB7jSHJrNPrhMFHW0y4v6gRizDmI4heOsQ9E6i6oR52KxbVqO4=@proton.me>
References: <5GL5JrYTBpKMkCKuuVDYSA0ZmQNJEP5boc-ZyvpSBUPWMIIaUpnVGD8MOtB7jSHJrNPrhMFHW0y4v6gRizDmI4heOsQ9E6i6oR52KxbVqO4=@proton.me>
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
Date: Wed, 16 Dec 2026 14:12:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mediatek: missing Fixes trailer for premature
  platform_node release
--

commit dff795dbbb9dbf3de999b36984918a774c39dc20
Author: Minwoo Choi <binast.c@proton.me>

> ASoC: mediatek: mt8173-rt5650: Release DAI OF nodes after card teardown
>
> The MT8173 machine driver retains two codec OF nodes and releases its
> platform node before the registered card finishes using it. Registration
> failure and device removal can therefore leave references or shorten their
> lifetime.
>
> Register managed cleanup before card registration, return the nodes after
> card teardown, and clear the static DAI link pointers. A QEMU KUnit test
> checks the cleanup order.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: 0f83f9296d5c ("ASoC: mediatek: Add machine driver for ALC5650 code=
c")
> Fixes: 97e1145a416e ("ASoC: mediatek: Add HDMI dai-links to the mt8173-rt=
5650 machine driver")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
The premature of_node_put(platform_node) after devm_snd_soc_register_card()
in mt8173_rt5650_dev_probe() was introduced by commit 493433785df0 ("ASoC:
mediatek: mt8173: fix device_node leak"), rather than the two commits cited
above.  Should this also include:

  Fixes: 493433785df0 ("ASoC: mediatek: mt8173: fix device_node leak")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5GL5JrYTBpKMkCKuuVD=
YSA0ZmQNJEP5boc-ZyvpSBUPWMIIaUpnVGD8MOtB7jSHJrNPrhMFHW0y4v6gRizDmI4heOsQ9E6=
i6oR52KxbVqO4=3D@proton.me?part=3D1
