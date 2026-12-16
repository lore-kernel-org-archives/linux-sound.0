Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420066;
	b=3JH2FtgLcqp3Taw7p6oN2oQfuGfdVLHyBSbbJADLfO3gc2DSuR4EhbjVA4GKafk1KfvK
	 MfrzIGi3LlNQFndknEpRSR6dEryP0jS+mDd/iRuXgFnWZFV6/dC2ECzrehHoZtI0DAmVU
	 wLLak207HPdt9y6WxtA64Yx3xFRWTzcwnmUjnH/36xP+n9IrWUZ2HphoLmr/2Zo1Cbdgc
	 kKRxwb/oAAgnuQ6wE4BuzWYjeR8lAASDpE8euz+C2aAxmaDQqaHoTf0KwnxN2Rc40GG9c
	 vr25re84dEqu3kcJ60+nA2B6iXzLcT0FZTy4MOVZiZrj6QZ8V6+tCJ5bpekFBv8Pl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nzU8UrMgbuAeTlWm1lCYN5/uhonOy7/np4576oEgLDM=;
	b=yIEV9zMN53Xw6TtFO5y33y1WmMlOCZTR1b1Dz/Vsrv+SnRToaKNbJcrTRxcCfL+6xYMz
	 qeUHHMQOOCrT94IsOlgsb1TiId3il6z+5TqaZByeIK0wj6qgFRzlpIbENb6LlK1PEx4y7
	 tMw/vUx2+uH8iSsvj+DtIO4JKvyWcqW+F2rbXEI/NtfNvlkG++ze2Yf08/ZvSVTE0nzQC
	 xLD/peCae3SeKBfyoZqxLY8R9H8zG/49lnrpEnFq8/Mx6sDgW1dY6XANXNnE6wdtFR6qc
	 1rhz7fYHAA14yQ3J+FMu7ybrOu1xjLS22Cob1vcQrqCBUNTCAMD3dH7qvQqVVp3RqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyKNJxCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B54606A31D;
	Wed, 16 Dec 2026 11:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyKNJxCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734001F00936;
	Wed, 16 Dec 2026 11:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420065;
	bh=nzU8UrMgbuAeTlWm1lCYN5/uhonOy7/np4576oEgLDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OyKNJxCD+RDaOVGlBkkb25EV2pC4IUHQa4+ODYTTN4aerfarcW7z3c5+xmawoY9T4
	 DA0i+Ldk7osDznGyNCfH7LYnqSDIoDt8cObBj2SgRYHCNdStwb4qwVTz3Iwcd5X0fF
	 DeJ/sn/DvRubm9ZygnXE8Mc1nfyrSq3kn7sptL+oOJYo2ITgPWSY3XKcO6hoYCkDLU
	 6zvfkon8BzPEvLVnulcnXTWTbwl0hqLhLk4MTeS2n7KfkByLPJejKqflOA3EqQ38Uk
	 4E14OMHNx20WeliHIO44DERJVjAgQzhGaaK4vy2sjiAwA6Gn36K6t6s0lafaDRHvWH
	 9qS9Ijj9T5tGA==
Message-ID: <sashiko-outbox-272878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-1-8589dad916ff@baylibre.com>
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
Date: Wed, 16 Dec 2026 11:21:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sound: order clocks before interrupts in
  amlogic,gxbb-audin
--

commit f205619e30658a8049a7cc056de36cc25ff3caa3
Author: Valerio Setti <vsetti@baylibre.com>

ASoC: dt-bindings: add amlogic,gxbb-audin

This commit adds the Device Tree binding schema for the Amlogic GXBB/GXL
AUDIN audio input controller along with a header defining its DAI indexes.

> diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.y=
aml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
> new file mode 100644
> index 0000000000000..19f40ffcda4a6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
> @@ -0,0 +1,69 @@

[ ... ]

> +  reg:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: AUDIN peripheral clock
> +
> +  "#sound-dai-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - resets
> +  - interrupts
> +  - clocks
> +  - "#sound-dai-cells"

[ ... ]

> +    audio-controller@a000 {
> +      compatible =3D "amlogic,gxbb-audin";
> +      reg =3D <0xa000 0x400>;
> +      resets =3D <&reset RESET_AUDIN>;
> +      interrupts =3D <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
> +      sound-name-prefix =3D "AUDIN";
> +      #sound-dai-cells =3D <1>;
> +      clocks =3D <&clkc CLKID_I2S_SPDIF>;
> +    };

[Severity: Low]
Should clocks be listed before interrupts here?

Device Tree binding schemas and example nodes follow the canonical
property order (compatible, reg, clocks, interrupts), placing clocks
after reg and before interrupts.  Here properties, required, and the
audio-controller@a000 example node all list interrupts before clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-audin-v6-0=
-8589dad916ff@baylibre.com?part=3D1
