Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934748;
	b=4dTwtHQg2yVw0QTDrOwLclWEkZ4APROCkS6MRj9zbOSWrH3DVPrY287QFiBsJPeiBtt5
	 WcF7zQQuaN5ywRjkgiJHXCUTB3fKrQIuuOMhv5+aMIdbqPFkH6MBdb7fOMfkGMmdCBEbT
	 4WLLSoaRwfDS+QWSrKSqRwDQovRLKXejK44PT9VjGHfUlK4sgEKvkTnd7Fqz/jdOxuH2W
	 HA998DV9BEu7a0pmO5fMM+LpJvsg3y+3ltsDKNRc7ett2pvuwfnSc1XJjOB3R+qtTGROg
	 fy1u/poD8hBQqpYq7VHM2Uas7u2dysPYuaOpmhIiuClu0GT64XhZJHOQMmHDK+xJ8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934748;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pA6tIrU+QxQw25WagnnycpiFPNlzb3S3SofW54/wf8U=;
	b=3lzPuaNZlP8tupNvA+cqY7IZl3Gqit7Z4wy2d7Ty7zjXcAf2wqDppP1C8ZX0OekhETYm
	 KlwZKlomcyKbFGcem7JUdiYDAC50RG8zoSbucxndT9NdM4oNLN/dApCval9kwYWeAAkbd
	 0EclaOxfiDySqxWmEuYf+juz6lifkTD+X2z6nU6+f2ZdF4v43ToHrjKOZZ2hhx/3zXRam
	 r0JHPVUhvAefRLQwKwr/0uSSd1yyvQK8YNodcQwmUrPNK3wGfc9C5dJixohv3eolG/Az1
	 WlA61qaOrowyLWAb1hMwemc8B08Y5QiYKZT9Mwo64w0LBbWS7NApugODwmbedxp12wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnHDcynF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D52606A338;
	Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnHDcynF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEB21F000DB;
	Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934748;
	bh=pA6tIrU+QxQw25WagnnycpiFPNlzb3S3SofW54/wf8U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HnHDcynFrc03hFTAjNqXdbhuFtKHEFqxezsxd4Xl7peWDQQJOoKIIFAqwE0HOW2lp
	 BdAozQuDTiU/7FcQ8shPeZe2mb3U1uMHEaggivi5sp8IX2E3+i/xa05F+x8KyHsNp0
	 4UXwFx4Jk6lONa2EazxzhvmSzoflWBmW+AGaC1RimjgDI/l9YSbjZJMbbTVWETT+8J
	 tYJmGp8LxgpSzi4ctot4IAhusCDn6J3UX4I1nXKlCLyNHxU+C1bsYsWMX0mlnb9K9Y
	 NpaCch8MC+ZSzVUCPvFXSlqOu1nziEJgdep9+gpZhcsxA9ZwwO+BT+HFge1ef5y8lt
	 B9UP9aejqAxOg==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Michal Gagos <michal.gagos.dev@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Steven Eckhoff <steven.eckhoff.opensource@gmail.com>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: tempo,tscs454: Convert to dtschema
Message-ID: <20261222-macho-taupe-myna-3ee5b7@quoll>
References: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214214925.7876-1-michal.gagos.dev@gmail.com>


On Mon, 14 Dec 2026 22:49:25 +0100, Michal Gagos wrote:
> Convert tempo TSCS454 audio codec devicetree binding from .txt to .yaml
> 
> Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
> ---
> This is my second kernel patch, feedback is welcome.
> 
>  .../bindings/sound/tempo,tscs454.yaml         | 57 +++++++++++++++++++
>  .../devicetree/bindings/sound/tscs454.txt     | 23 --------
>  2 files changed, 57 insertions(+), 23 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
>  delete mode 100644 Documentation/devicetree/bindings/sound/tscs454.txt
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




