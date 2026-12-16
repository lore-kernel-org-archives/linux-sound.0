Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437432;
	b=xq1aKi5Ioi+RUvzZggc0T7olO7zyU938UoBKfifT5O3DLRA8dbhcKG44gqWZZFdUjveh
	 HV5x1BbsOQ5y7OL2CJJKmJL5KqAwssbFui66Bh7TojV+07HDGOdHzKji/YFYtZsujGohJ
	 4+cY/k5Umby7BhWVRL+8UYUR2uFcNayG0QbgPq1mom7j5yvKHMU9WtOi3F8Y6aO5FrOmi
	 LhVLD9WAuB5sHKkM5zDekUanZNubC+69txCZLCfmiqRgtnyMnI+TeYHBj3wzJ1NqQf3jH
	 YLqmjetOeIqYqVFHqnVJADPyH39a2KJebsSWqYgEc2+GFqOeQG7vgHd4Shdx/YUEhCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m12kJvQyMYMrFk9HBgSJtHJfC38muwP4oXqt8Gc/zaA=;
	b=2Hg8fqH9dgnAHVpRBJ4sXm0gqV3m7Ak3GATOQbMv23Q1NrHCfvs1MHbhsQ6iCIdO/gsC
	 hdsP+Kkb97XFWQDWP51LnG8L+IDo7opBkcocJ8vQvRLlzX1NNwM5gdcGeNabgJ/NafQvw
	 O05Ob8gYPfKAsf/s68XmuaDWbXvxobLhS1MG0mi3r1DI+r6Dmo+DELBP0B0k0Y1w0q59H
	 kO0bK5xSUHSSsM+olhVmzlN2YuudAYjYPvYvLuaa7+xTats3xLU5woPTDSAf38I3sbIxo
	 LHRt9ZVEmB85S9efqLqIufRNBYjXYUBBmy9jFAddTho9VOQRcfSC4IqY+Z1wjKvt0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxTYf0V1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED24606A322;
	Wed, 16 Dec 2026 16:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxTYf0V1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081E21F01562;
	Wed, 16 Dec 2026 16:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437432;
	bh=m12kJvQyMYMrFk9HBgSJtHJfC38muwP4oXqt8Gc/zaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxTYf0V1SA055oBI7lWkjWAu//z6dwDjnhrm57xxI1cQMG0PAO62WhGhk8+XPCfJI
	 lu3RMhZz+tSVDsNZvC0U+jGsaHTpC1cIXNAf6ZIUHX9sr1E0jMdFh4riX+Pmb5u6kf
	 VFDVzDbCYMnC9txV3tHq85gajfrGPNuf5GxSnkd11IZ/1/dJ/4rsxlWXRoRdB8eTZF
	 P3i6QFaWtYgssu5al0yzPxHPPUeHa5rYHcg1atPCSfAAY9gy1ws1PtdS04EoaL/dVg
	 T+NKh5xZIgOMeCX9qopx1aDl3YXuJZJwzIDFTKIr06cbAjeYvvRgMNuARg8tun+bt3
	 +qSTAmhX4bv2g==
Message-ID: <sashiko-outbox-273427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/14] ASoC: dt-bindings: Add MediaTek MT6983 AFE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-3-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-3-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:10:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: sound: mt6983: use standard sram property instead
  of iram
- [Low] dt-bindings: sound: mt6983: non-canonical property order in
  schema
--

commit 4902b56cef9ff37cd0171fbf9003e18bb0550b6e
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: dt-bindings: Add MediaTek MT6983 AFE

This commit adds the Device Tree binding schema for the MediaTek MT6983
AFE PCM controller, describing its clocks, interrupt, power domain,
syscon phandles, and audio SRAM pool.

> diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-audi=
o.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
> new file mode 100644
> index 0000000000000..dfc3bd16e1266
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
> @@ -0,0 +1,287 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: mediatek,mt6983-audio
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  memory-region:
> +    description: memory region for audio DMA buffers
> +    maxItems: 1
> +
> +  mediatek,apmixedsys:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: The phandle of the mediatek apmixedsys controller
> +
> +  mediatek,topckgen:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: The phandle of the mediatek topckgen controller
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  clocks:

[Severity: Low]
Should properties: and required: follow the canonical DT binding order?

Both list interrupts, mediatek,* phandles, and power-domains before
clocks and clock-names.  The canonical order is compatible, clocks,
clock-names, interrupts, power-domains, then remaining and vendor
properties, which the examples: node already follows.

[ ... ]

> +  iram:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle of the audio SRAM pool, used for the capture buffers.

[Severity: Low]
Should this binding use the standard sram property (with maxItems: 1)
instead of iram?

Documentation/devicetree/bindings/sram/sram-consumer.yaml defines sram
as the common property for referencing on-chip SRAM pools, whereas iram
is only kept by legacy bindings for backwards compatibility.

To avoid baking a legacy name into a new DT ABI, snd_dma_iram_alloc()
in sound/core/memalloc.c can look up sram and fall back to iram for
existing DTs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D3
