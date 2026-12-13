Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151719;
	b=Dc56xnwTflHljv0gOpxQuukF3vrC9LBWVfYCrfD3euufHocoESvuOPX/Rj0G2sBhg/RX
	 rL8k+qb/yuQxIlJAflY37H8CB8AAuITWCKm5gLX3p9b+AzaCf4lPIvtfjeOv6Z7FSO0YK
	 Ske5jREuXQqVlfJoW++r491gyXrbNUEdt4E38Gs/ZAlm3TRPClwK8S+p/LWpHRK+b3kqB
	 lIKmz4S1HWdvVSMhA4G0YrWENhaxOipb/gMPQ1CpeWJcdM4vIy9tnXXXeKenVixSl4/+a
	 dcXArTsFlQGzNYdMfkQsQS/NCAs9z3ua0fCcWQEbyqj/8Ui0LOkHxjP7XogAaxAf15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ehm92vWnrt5yX7kqcc1Hp7tpLTDnbdv5uqiie3RRiVU=;
	b=g7s9CxBekoiQAHLiFaR0CN6FYoK/xpd+YewJJtp97+sItj7h7wv5vMp7SPeTS4ycEaoR
	 F4ulltxc7O61CKS6cEc9ZY9ylu7ZrkerIZ+HrY+K23V+mnWs75O8svLAgMrJkBL+jIjlQ
	 ZEjEVx4Tn8dJIvEGwxQFW3Eh97qLTphYFt6IKJpLWPv6NZQns3GX5g1PkqMW1m9n0SNfq
	 1EX8hUVBnMshmyzqcVgphGCI2GICtM2id1XmP4R3mTHhq41eJ3OfCQVhlrMDC0AJW9fIe
	 bF4TVgDgtjSOhvDhWd0tkoYY1TBCw5o3MALKg5gEXi8s2FZEMEsmw5STt6EtK+i+Zdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGg9PakA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C883606A32C;
	Sun, 13 Dec 2026 08:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGg9PakA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373D51F01565;
	Sun, 13 Dec 2026 08:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151718;
	bh=Ehm92vWnrt5yX7kqcc1Hp7tpLTDnbdv5uqiie3RRiVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGg9PakADAFd+JIcCbPQSdO+ejBgudWK0waM3+hNAhg3KWh5JmOEAQbqGjnXsd2lN
	 CrTTSmCMzbsqlXIwrA2GLLSNfqAPE8Q8MjCI+dujOBWNNcdR5GBvE/e2l9MkWZVIVu
	 z101uARld2IcUL3W+XtoCBe1PV+2BKBLbtwDDsX67ZCKYBmdrdV6tcWkpMBKP3PdGr
	 9HDi0Zno5a6VKUMAs+z61TQNix8IBxvzX39X9gLH0jqJM84da/fMAVG4a545SjqzeL
	 vgSD2EIDNZylyGFfftJKlJUyJxURNipG7S1SSBTK3bTs2PzhgrljS0Gg8gmekb/k7E
	 2ruXI5TaTiGjg==
Message-ID: <sashiko-outbox-266477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: sound: mt8192-afe-pcm: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:48:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: sound: mt8192-afe-pcm adds non-standard iram
  instead of sram
- [Low] dt-bindings: sound: mt8192-afe-pcm allOf omits per-SoC property
  bans
- [Low] dt-bindings: sound: mt8192-afe-pcm duplicates clocks instead of
  splitting
--

commit 06320f27a3956b37384e14b89ed2ae96f623cc8c
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: sound: mt8192-afe-pcm: Add MT6983

This commit adds the mediatek,mt6983-audio compatible to the MT8192 AFE PCM
binding, moves the clock lists into per-compatible allOf conditionals, and
adds an iram property for the MT6983 audio SRAM.

> diff --git a/Documentation/devicetree/bindings/sound/mt8192-afe-pcm.yaml =
b/Documentation/devicetree/bindings/sound/mt8192-afe-pcm.yaml
> index 16ae3328f70dd..bf6d90970ea1e 100644
> --- a/Documentation/devicetree/bindings/sound/mt8192-afe-pcm.yaml
> +++ b/Documentation/devicetree/bindings/sound/mt8192-afe-pcm.yaml

[ ... ]

> @@ -43,135 +45,275 @@ properties:

[ ... ]

> +  iram:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle of the audio SRAM, used for the capture buffers on MT6983.

[Severity: Medium]
Should this use the standard sram consumer property instead of adding a new
unprefixed iram property?

Documentation/devicetree/bindings/sram/sram-consumer.yaml already defines
the generic sram property for on-chip SRAM regions, so adding iram locks a
non-standard property into the DT ABI.

Even though snd_dma_iram_alloc() in sound/core/memalloc.c looks up "iram",
the binding can use sram with maxItems: 1 and the ALSA helper can look up
sram before falling back to iram.

>  required:
>    - compatible
>    - interrupts
> -  - resets
> -  - reset-names
>    - mediatek,apmixedsys
> -  - mediatek,infracfg
>    - mediatek,topckgen
>    - power-domains
>    - clocks
>    - clock-names
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6983-audio
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: AFE clock

[Severity: Low]
Would MT6983 be cleaner as its own binding schema instead of extending
mt8192-afe-pcm.yaml?

Because MT6983 omits two clocks in the middle of the positional list and
diverges on resets, mediatek,infracfg, and the SRAM phandle, combining both
SoCs duplicates 54 clock descriptions and 54 clock-names entries verbatim
across a large allOf block and leaves the document title MT8192-specific.

Splitting MT6983 into a separate schema document avoids the duplication and
matches the other per-SoC MediaTek AFE bindings.

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt8192-audio
> +    then:
> +      properties:
> +        clocks:

[ ... ]

> +      required:
> +        - resets
> +        - reset-names
> +        - mediatek,infracfg

[Severity: Low]
If both compatibles stay in one schema, shouldn't each allOf branch disallow
the properties that only apply to the other SoC?

The mediatek,mt6983-audio branch does not set resets, reset-names, and
mediatek,infracfg to false, and the mediatek,mt8192-audio branch does not
set iram (or sram) to false.  Because they remain in top-level properties,
dtbs_check will silently accept non-existent resources on each SoC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-audi=
o-v1-0-686258d9d0d8@yahoo.com?part=3D1
