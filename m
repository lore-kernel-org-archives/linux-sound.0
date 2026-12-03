Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302656;
	b=GveYZjLuiglxGVN3QRzmGWqallGFLZ6f8UKRLiAgaoWSzhXDYxc85ExEuwegOpbQBfz/
	 QaCxKos8AhZOzdvzBOdkzodhZWK8GAF/1cjegpP1x7o0KVqOKJG5hs6YYDMiHli56ESPH
	 yb1zwgdf/AbopIwE1NInk1/a0eleSk1M9vLfIWENCD0WZajsK2UtwSRRQn+2tgwW3L1iz
	 n3k4rtbZBRMpZt9P89wPkt1d3LMThxqlP0Ss75puHyKopfHZmiJgHTw4IKAAuvMgpse6M
	 pMm8pgOHTNoFKGGzDpr3A86BILPTcsm/bf/3Rko2o7efvgjMr7MxeQR4rwwfvM/GvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7AFdHrkCe9Qd2QzI9xwUsmkGrXep1mO/GoKa6bIzgaY=;
	b=PvkEJ7WU0RkUU63q9CEjDCTqj6HRdTQ2ilcdffGziJA9+CWZtS7kgKu1f/FMC4WuR0Lx
	 ogEWnsQRL+oeCwgakAc5SyuJrlIYh4xr30KXP6+UFf/eV9er7nve/PucyU0ZCs9OBgCA5
	 QXimi2murPpYmO8rm3n+6SVD2Og6I37JluCcrQ6IR3mJiuFaiFtBx+253+sMJgZh8GsGf
	 N73eTt0hEsFmup8oWcjXIn0RGb4ZLpIr3MsfHrSnV18mRDYG4hq041r1ehNnC4YxF1vb1
	 z+CBAeWHWTVZ31Mo/W1IenXbFOoNoeBPyM7Nd51I2tVLvHJjos7Vhmb02kC99kqFiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+lGwzWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECF0606A322;
	Thu,  3 Dec 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+lGwzWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2AC1F000C1;
	Thu,  3 Dec 2026 12:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302656;
	bh=7AFdHrkCe9Qd2QzI9xwUsmkGrXep1mO/GoKa6bIzgaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e+lGwzWL4CBYdDO3nrdv3IiuONfY8bMqE7Uc7EEtroHTlXN5bKRuD2Wupyv5TPrvG
	 5JAmQTCIOLVWnXJk8/YXlqmqBVxw+cUQYyW4cCZSxjBGQxgHLdagmQ4XQrRLvUcgdq
	 QydQiwjIJOa1ZDOkh8UFKdhG5+CLO/sHPjcS77pt9wbqnGUsHDwFikqtV7QU7gBZ9u
	 wocxZrxe1fuw3aSevgXJQPE92tY051rzX/WDemhPiDUQ8rldK5SCqDj8Zbuw+UVAEi
	 AXp7xCzIzMMLaY6GD8ZH2j2NoKbEi3I+Tqz9ZnZ5ziaCSuzjE++ZuQwrPPf1WwtE4G
	 FOgWbXEVzO/HQ==
Message-ID: <sashiko-outbox-247808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mehmet Fide" <mehmet.fide@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203124733.2101884-2-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
 <20261203124733.2101884-2-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:57:35 +0000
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
- [Low] dt-bindings: sound: nau8810 example lists #sound-dai-cells
  before compatible
--

commit bdcd7057136ec88d8022ec8581545b606b3ea3ac
Author: Mehmet Fide <mehmet.fide@screeningeagle.com>

ASoC: dt-bindings: nau8810: Add MCLK clock

This commit moves the nuvoton,nau8810, nuvoton,nau8812, and nuvoton,nau8814
compatibles out of trivial-codec.yaml into a dedicated nuvoton,nau8810.yaml
binding and adds the master clock properties.

> diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml=
 b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
> new file mode 100644
> index 0000000000000..285dc08ab2891
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml

[ ... ]

> +examples:
> +  - |
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        codec@1a {
> +            #sound-dai-cells =3D <0>;
> +            compatible =3D "nuvoton,nau8810";
> +            reg =3D <0x1a>;
> +        };
> +    };

[Severity: Low]
Should compatible and reg come before #sound-dai-cells in this example
node?  Documentation/devicetree/bindings/dts-coding-style.rst specifies
listing compatible and reg before standard properties like
#sound-dai-cells, which also matches the order used in this schema's
properties section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203124733.2101=
884-1-mehmet.fide@gmail.com?part=3D1
