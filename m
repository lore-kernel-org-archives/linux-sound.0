Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429847;
	b=kIr24KCf0DU4oDqMclPnsHzB4PDx3HI/zDxC+HjBNagjrpa4lXhHVVrFuMe8tv8cWewn
	 9XObmLFsXrW5JW/Yo/DPB4BJW9G++/ygcXGLgGwHAYoIqCVKa0vfJHGCZPrVs2liNWK0O
	 J3gJG09IVpq0dSeGeKoKwA2HIlnPiZEu7ZlOPA7ql78u7tKlswDnk44biZsUYznOM5PZn
	 2KK3yvkwPkqFZeBWedwS9flqDreccWBcfDzeLM/UP9H8in8aajyHp1Ufayd1u4oK0bBe1
	 QBPXOQGXKTCvl81DxIERIwiahEDEmX+QTuHQDgQvy3nyvdFER5jjEl46BXQ60sG5J7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U+D/XC8uKtmiHvrWc2FOpDHS7f3tAreVROI3eI3aFyM=;
	b=3d8BVS1AXTBskqoYL3kttPBmDGmgda7rQ+lmazZ9+B2FNR07AEnf1X68O8GNVbDEdsv/
	 lMHGXYd9NPKxlcjFpAMuvEm8UkgdZ1UhBONh5w3jMChTY4UqDlaWIryBPseVoHJKuuvlz
	 ItYf15xm5ssiZwyJK3A40lKCwjtMoakvyuptmnRiT+iEuN/dvhJbvwCmDz0NmBt6ksm4U
	 a2WcNsDKvRBiPuO2+Z+HWJCs2DK8TTG5QaUcLuAIc8vb1K3I531uDVFqmPVYcdfq47W7U
	 otDXkqEyz1NdLf3enfQIS66mVmmzPK1iRNCt4PyzCfzMRBxUSBW3Yah+UFUU/AInjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmjh4non;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AE606A333
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmjh4non
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8AC51F01566;
	Wed, 16 Dec 2026 14:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429846;
	bh=U+D/XC8uKtmiHvrWc2FOpDHS7f3tAreVROI3eI3aFyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zmjh4non1+9h9+/SFzdQkCIY7UThmSJTWwEtDndJTJVpRNAfWvtgeOIFkEBLWIXKb
	 DkYNL5sdQV6p1GnGzv0wwAujm1I4BvjpwVrnV985DDt4z4jUKyqRpUy1pfQYunsZ5m
	 D8bWO4n9RgJJtM/w6P3RtAPNRmOw8BDzUVfAQ68EVO4in04oMh3dTIn1AJEANLecF1
	 08/p6dLDI3/kLv6TwzAi/RCW1qssmBub9vFs2np85YI2SJ8W5pN1zFm7lrHqqnaKe9
	 bAdke8zpxCpYPuTQJebkekenBwl6SaierGE1dpNn21vnYalAnbf4HXZcfMnk26dgEz
	 R0UJJ+XQjqjjg==
Message-ID: <sashiko-outbox-273151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: rockchip: gru: Release CPU OF node references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <F3lb-E-q3et6ysxWRU9OTCn4kQajFEVabxq1Fbbd-S2CsYRAb3Mk12Mxv9oNz3ar1l4ioJzOdVTIMwpBAKKCwy8s8Olj9bVP30c1wD1mIr8=@proton.me>
References: <F3lb-E-q3et6ysxWRU9OTCn4kQajFEVabxq1Fbbd-S2CsYRAb3Mk12Mxv9oNz3ar1l4ioJzOdVTIMwpBAKKCwy8s8Olj9bVP30c1wD1mIr8=@proton.me>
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
Date: Wed, 16 Dec 2026 14:04:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: rockchip: Fixes trailer cites wrong commit 0d52954ffe80
--

commit 15f23241350cf89026be34a769ae86db05446653
Author: Minwoo Choi <binast.c@proton.me>

> ASoC: rockchip: gru: Release CPU OF node references
>
> rockchip_sound_of_parse_dais() takes references to both rockchip,cpu
> nodes. It may store them in DAI links, but neither reference is ever
> released, including when no codec link uses a CPU node.
>
> Register device-managed put actions immediately after parsing each
> node. The actions run after the managed sound card is unregistered,
> so DAI links can retain their nodes throughout the card lifetime.
>
> An x86_64 QEMU KUnit test parsed synthetic CPU nodes and released the
> device resources. Each node's put count changed from zero to one.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: 0d52954ffe80 ("ASoC: rockchip: Parse dai links from dts")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

[Severity: Low]
Should the Fixes tag cite the commits that introduced the two leaked
references instead of 0d52954ffe80 ("ASoC: rockchip: Parse dai links from
dts")?

Commit 0d52954ffe80 ("ASoC: rockchip: Parse dai links from dts") only moved
the existing index-0 rockchip,cpu lookup from rockchip_sound_probe() into
rockchip_sound_of_parse_dais().  The index-0 leak dates back to c6eac8a36a84
("ASoC: rockchip: Add machine driver for RK3399 GRU Boards"), and the
index-1 lookup was added later without a matching of_node_put() in
3313faf1053e ("ASoC: rockchip: Add support for DP codec"):

  Fixes: c6eac8a36a84 ("ASoC: rockchip: Add machine driver for RK3399 GRU B=
oards")
  Fixes: 3313faf1053e ("ASoC: rockchip: Add support for DP codec")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/F3lb-E-q3et6ysxWRU9=
OTCn4kQajFEVabxq1Fbbd-S2CsYRAb3Mk12Mxv9oNz3ar1l4ioJzOdVTIMwpBAKKCwy8s8Olj9b=
VP30c1wD1mIr8=3D@proton.me?part=3D1
