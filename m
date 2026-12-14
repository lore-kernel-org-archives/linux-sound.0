Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285483;
	b=KhuOS2MYBMMb+bYNVCxTynQcbW5wsykvDfxTZzdkCYNnh9UU8kBtc44ciOlRIuKFd4o7
	 IedjSfSJUrzFAuQGQhiNlCBRBzgWEICf9d1Ve8Sh4h7hVu1jqO0ULuCIPBkaTBpLH5Mie
	 4JOxTgdFWC4XanQQ/gOzBpSD/Ux7cgMnMDa22/ictFui/MfV3cq53EA2+6XDVvveK6aBz
	 toltBQ3HJXDPuZlnveupJxs5rthcs9snhsLtLLEOivMoI+IQ400AlN/ZeFdPaCkjbiMd2
	 YtNTzLDDyjzN7AJ8oQhysSKYI8nHG8lWp68DfuM+8ymvImal/WgDcrfCQ8V5zZXZ1bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1hAM2QnY9oGb7xKf4CocfEnSo7zmskRGnbqRO1dQvc0=;
	b=lC59TRG9oA1rkAggiY1wVWkJDbpMRks74tGY/5UTVXX+MSMuFpsJz5rv+PyTN9OeF1DG
	 2frEdeHSGm9vn/Xo7KZYGXin7o/19bgb30DlaGm1fB8nfoLxtGE/KuG08O19UhgRsIj13
	 Xw6RgVgwFvFMU8rJEHGLGCNKiymSpX5IDLh6LyTtbVjqe6aNvIkY3hWNMvazXZZDbSbqo
	 zZYNIxAat4paQTzE82HtZjJaprdHUGMKc6z68EkMhKsp9Nxw8RlKZRm4TrlKKlXt+teZy
	 U0nGup0omF2rjGnCRTuAfkyFDdFVjpKFzcRSqvWShRE8u6hOsPZLHyiZkcKsYw+6Iag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGyMaJsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557CB606A321;
	Mon, 14 Dec 2026 21:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGyMaJsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004DB1F00936;
	Mon, 14 Dec 2026 21:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285483;
	bh=1hAM2QnY9oGb7xKf4CocfEnSo7zmskRGnbqRO1dQvc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oGyMaJsSYeZQKiOZSegSVWXUdnoDTgaA08lKRkSzRVYbIJxd+pyqA9S4yFBUWLRB6
	 ur+G71i8XkyyoFouGLwPWdy1VFPQpxpzxFeb8tBonUm6BXI5NtB+C7wxFLvu0tLejU
	 E+h7hsGsRvJTeANX9mWtcitAlLIgaqeIPjvD6p+f3RJpPlNyfTtzKU/aJLhoghr6bM
	 2fiNYo2YAPBa/xqIQbREMWMK4TO2L6mrAQt7vVmgzcHLG+x4fmhfUJrVw/jQt/pP7n
	 1V8gop4ANZfz1b19Ie62QOMysNYvsSmsEcXn1KSI1dnh4LDEAWLDQD77R3sT9XXb0D
	 jJq2nIdEDk6XQ==
Message-ID: <sashiko-outbox-269516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: tempo,tscs454: Convert to dtschema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gagos" <michal.gagos.dev@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
References: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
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
Date: Mon, 14 Dec 2026 21:58:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: sound: MAINTAINERS missing entry for
  tempo,tscs454.yaml
- [Low] dt-bindings: sound: tempo,tscs454 missing clocks->clock-names
  dependency
--

commit e6b6fb3180a550ac341ef8d197eba6057871bbd8
Author: Michal Gagos <michal.gagos.dev@gmail.com>

ASoC: dt-bindings: tempo,tscs454: Convert to dtschema

This commit converts the Tempo TSCS454 audio codec devicetree binding from
plain text to DT schema YAML.

> diff --git a/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml b=
/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
> new file mode 100644
> index 0000000000000..a169e16bfd171
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/sound/tempo,tscs454.yaml#

[Severity: Low]
Should MAINTAINERS also be updated for the new tempo,tscs454.yaml filename?

The Tempo Semiconductor section only matches tscs*.txt, which covered both
tscs454.txt and tscs42xx.txt.  Without adding tempo,tscs454.yaml there,
scripts/get_maintainer.pl will no longer route patches for this binding to
the Tempo Semiconductor maintainer.

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description:
> +      Phandle of the clock that provides the codec sysclk. If not provid=
ed,
> +      the bit clock is assumed.
> +
> +  clock-names:
> +    enum:
> +      - xtal
> +      - mclk1
> +      - mclk2

[Severity: Low]
Does this schema need a dependencies or dependentRequired rule linking cloc=
ks
and clock-names?

In sound/soc/codecs/tscs454.c, tscs454_i2c_probe() looks up sysclk strictly
by name ("xtal", "mclk1", or "mclk2") to select the PLL input in R_PLLCTL.
If a node specifies clocks without clock-names, it will pass dtbs_check even
though the driver silently ignores the clock and falls back to the bit cloc=
k.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214214925.7876=
-1-michal.gagos.dev@gmail.com?part=3D1
