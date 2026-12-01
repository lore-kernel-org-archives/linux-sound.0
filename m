Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118618;
	b=AVcNZq/03K8ztAN+jI77L+3Z0qE1SH4YSUucLRjpRZ1jI/VyvBQSlOUTa3gFTboq1efh
	 yE0zr7qWQUfGQK/v2ISfa7M8jf0+PlbJozYrz5j+u1mkmuC8Oc9qZ/piZiZCzSSskFH5O
	 Fzl6G/Ii6Q3LvbWPFvExvFIukM8xM6K21NgY1Yz1mzzWZ84N+MZU0UsnHo2kCR/05Ftvf
	 SWlw49nWPvmvfTIUaBgr8xAsylgLetpCMg0d/vyErn8JB7mjxFhobDVACrLNWXm7LjvsN
	 ftv8g8fcTMYJeqQQAE3SkEcDnAuYGHxjblg051mmv2SIkOH1ypbN6UhDm52zyTnxJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MW3ry72b1Cnz0JI3koQe8JHCWDL/b9XpEvW4Lxju1aM=;
	b=yUk2L4Hf/KSDSn+7ocp/hNGWK+ca4RyLyiI57S6ESIsmNDq13rGgr5DZDqB65gkunBIN
	 j+td1lCIloBGN2f06399CR70iT+uACvmip8qwFqudQVgDxWKW1TvBBy4U7GcbLbd0ZAHd
	 20Dsq0GGk3Anksyy2RhQXkp8xTHvgj6KaqBgHCxha+wTF+WIkLS9g/nO1WMXJjKKtTTYz
	 SF3XG9U3CBX8/gysavA5YvoaK9M/bPySgybF25Cbg2GepR8D3ij3hxuhMLOKNnH3Hw9+0
	 ZWYk4LGxxamalmvfuxBKXoB6H0tBI+UEQFZ1e7Xjiy+YcTVll4Q1vi/LriUhgt7Vx5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2dkSXSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96803606A339
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2dkSXSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D54C1F00893;
	Tue,  1 Dec 2026 09:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118618;
	bh=MW3ry72b1Cnz0JI3koQe8JHCWDL/b9XpEvW4Lxju1aM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K2dkSXSRgErhBvn9njkzgQufTAD8arRob3UoKpC1irITiyY1BLvZLdDBYqCzEz/LW
	 dFHwaDBfX3CdIPEOK2ywLjRrK4/e2NuAT5D6S9+8KKJ02d1MLHz+wnJnypUY54DGX6
	 rCi60JodGOzoPdc0eNGPKlsHwtZLleJDcBG9OEavAOtxn2wlWyFMyyf6BDUS0SBbU3
	 MKYgiZ1gW/uh7K4UUVVHKsgsi7cTxkRvTlvArSrg685/9BiqMQDdh03eoH0DbD3wmT
	 D/QRpgH2xhgpb9eu0a6eXl2WrXGRAGM4jjceHeafjbhG5XUk8rDwQzlzcXfrnvpxkx
	 fxHbnGO5mfflw==
Message-ID: <sashiko-outbox-242997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ASoC: stm32: spdifrx: Enable clock before
 setting substream
Reply-To: sashiko-reviews@lists.linux.dev
To: phucduc.bui@gmail.com
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261201094343.26675-3-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
 <20261201094343.26675-3-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:50:17 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: stm32: spdifrx: missing Fixes trailer on bug-fix commit
--

commit bfd9b8a85edd8cb69232031c9f34500e1b4034f4
Author: bui duc phuc <phucduc.bui@gmail.com>

> ASoC: stm32: spdifrx: Enable clock before setting substream
>
> Enable the clock before assigning the substream to avoid leaving
> a stale substream pointer if clock enabling fails.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

[Severity: Low]
This fixes a bug present since the driver was added.  Should it include:

  Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201094343.2667=
5-1-phucduc.bui@gmail.com?part=3D2
