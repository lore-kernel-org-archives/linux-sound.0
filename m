Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438848;
	b=Wh62PoMr2sWyw59qIVcPgDrfEaOWrIFpNFtg3Rd7gaiVRKKAx6ShWqy9q/BHICl38H3L
	 uvEhtIwnPooQxYds58d56jLcLuIXZMgEqVpgalry/521J0m1uebxAxGTnNKKREDXYBexV
	 5llRiS8a6L0C8DLEQOLgnLSWabPvY0VoM3nDk6DJxXRsKkmtAJRTD3JEJbUdFdIA/0VK1
	 TZr3PPTVQfyzmBDUp0l6RjKcGjBkcj07AKSUaYs5QNnyMkXssyOZBLbr9rfUxdvxxtqr/
	 DFI7SyHHMywSCUEh9eCHnfo0UCb/bn3CRGcMel8KfZALVfIc20SEzESv5FRpzpd4kgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rr9NalXg6Czj12NRc6KofL0mrRQKnTn52A4VU/rc/2U=;
	b=eN6rp60iJGrGbFgKoYytD2qECXrSQGMSq1hl5jyeSRnR+kU4wCYJJvlU+ggW4y9Zo+tw
	 sA02JGKDEzlaXFEg3DkBIeIojcDUIfugXKcoKxiEQSPwgKqtowGVOpWm2GnIfUFhPb8ah
	 vTrsaZgXphDGpa4kbUq7/vEFPmSQAFv2fS9dlDUvyKtgaXQXTKRL5Fe0FTFHZCGIKYSU6
	 0lKz5e4Xena7GV9QmvGu+o6VB2USfcJZWGRz6VQ91fQB/9nrX4BJT+zgPbWt7ds7CClGU
	 Z137/Pzqf3Q15GX872xvKoSDjnRdqP7cSQmJchjWrhwzIyEstCBY7ciggwpbstAfEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLA2T6D7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E177606A329;
	Wed, 16 Dec 2026 16:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLA2T6D7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451F91F01565;
	Wed, 16 Dec 2026 16:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438848;
	bh=Rr9NalXg6Czj12NRc6KofL0mrRQKnTn52A4VU/rc/2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLA2T6D7a4pY0zMeiQEqRkWRlGF+yzdfHQueEPngQCCMK80oldJ/GUn0CVcP7Sbrn
	 AJce9Lmy4KT5c7dBkIsIAcctXRzfa+5YWY9vjAwRlJxHBkxTpEAYjqy2ZQg6fUxwax
	 mUCjbmFIOkRV6Msi18KahrqLOBvxdAOFa9V7By/NAowrM/6PbrsxTHiP6TSH1mjVvQ
	 BipC/iHN7iltLvEd4/fXtW/ZQDjylQG2VIMUueU5S04LW07Wt+8zdikclewVZG5Qlh
	 aw8a5yEDyIFsrJaBTrjhjVVz+tg13lKhO/GIZV7N9TtnPwRFXneNa+srjV4EcCruHg
	 kxa9Vmn4kQZFw==
Message-ID: <sashiko-outbox-273484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/4] ASoC: dt-bindings: audio-iio-aux: Add
 gain-ranges property
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <c11466e185d4588b745ae9f1829472d494144ebb.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
 <c11466e185d4588b745ae9f1829472d494144ebb.1797436020.git.chleroy@kernel.org>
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
Date: Wed, 16 Dec 2026 16:34:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: audio-iio-aux: gain-ranges restriction not enforced
  in allOf
- [Low] dt-bindings: audio-iio-aux: contradictory gain-ranges overlap
  specification
--

commit 49239d7ccd25f2fc3beb4a2b86b1175caaf1b978
Author: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

ASoC: dt-bindings: audio-iio-aux: Add gain-ranges property

This commit adds an optional gain-ranges property and an example to the
audio-iio-aux devicetree binding to map signed IIO channel raw values to
gains in hundredths of a dB.

> diff --git a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml b=
/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> index d3cc1ea4a1752..91e6450565925 100644
> --- a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> +++ b/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
> @@ -46,6 +46,34 @@ properties:
>                 minimum (resp maximum) sound control value correspond to =
the
>                 minimum (resp maximum) IIO channel raw value.
> =20
> +  gain-ranges:
> +    $ref: /schemas/types.yaml#/definitions/int32-matrix
> +    description: |

[ ... ]

> +      Gain ranges must not overlap. The endpoints must be within every
> +      channel's raw limits. When reading a raw value covered by multiple
> +      ranges, the first range in increasing gain order is used.

[Severity: Low]
Should both the dB gain intervals and the IIO raw-value intervals be
non-overlapping here?

Stating that gain ranges must not overlap while defining a tie-breaker
for raw values covered by multiple ranges is ambiguous, and maps one
physical raw value to two different gains.

Because audio_iio_aux_get_volsw() reads raw values back from hardware
via iio_read_channel_raw(), writing a control value in a higher-gain
range that shares a raw value with a lower-gain range would read back in
the lower-gain range.

> +      The first raw value in this property is used as the initial value =
for
> +      each channel. When this property is present, snd-control-invert-ra=
nge
> +      must not enable inversion on any channel, since the gain mapping
> +      already specifies the direction.

[Severity: Low]
Should this restriction be enforced in the allOf schema rather than only
in the description?

Without an if/then rule under allOf, dtbs_check will accept devicetrees
that combine gain-ranges with channel inversion, even though probe
rejects them with -EINVAL.

Similar to gpio-audio-amp.yaml, an allOf conditional for gain-ranges
could constrain snd-control-invert-range items to const: 0 or forbid the
property with snd-control-invert-range: false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797436020.gi=
t.chleroy@kernel.org?part=3D3
