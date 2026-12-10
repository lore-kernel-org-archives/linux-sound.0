Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870050;
	b=RR+EjKG4Bg578V61jNK7Es6OM+Fs6Hhnrrww8nwDXuD5XSNpx+efS9zTKrwNw1bKiCWd
	 6vg6VatMkjaQxkxJl6rLyT0c8aND0C2YwddWVa0ClluMyTWXjtJdW7UxTYQLu2dF7wKjt
	 8pUWOYqjrT3slGMWf4cHGKQGgvvrc/yGnX9S5kqdyxwXFvZ55e0f/fSdFYdrWBEnmlNai
	 JMXm2akpxcRoEqQQGht3zM6hNfWdKywF7xpUolUTyFfAORT8foJikg+4rguxVsiYbh9ET
	 InNT8h9XrJxRUMQLBUveoTx/X46530a0Fu+WmcdFp+cJMW23lmjArjbeLa5DWO3ytlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TzffwMHFaRetwpKxa5pfh37nrG8AgSjraHYiMZ0AjoA=;
	b=fFZUU2rN96JQ+ZR3lKuK+tPgvrMm3gq5yPB3kDoPfOJLTMnEcWF56nVCnf4hKGy9r2kC
	 webK3BpP+hMSFoiJ9Cl/bxftB0IP7A63r4ImYU/pEO9YUKUVJ9cMYnR+uwVq2zQG5UWu+
	 CV7ALWPSiuesZkkscwdntNxODvSQloilNaqb34itHrHmceYw40Mkdbb4DRybPnyruXf/2
	 Mk0qjPKRwuG1EPLhp8BU9i8VlHxFpwG7kqSt0MQ8a3A2tL0724sp/QqDn6WGlJ0wphUUL
	 UG9Uv3T+mfTqisRmi2fb1yme/fqk7lMQxIWLkS9SOYYF5EZBsTPvgq2ka7DnWd9t4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDqjl4up;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA45E606A31A;
	Thu, 10 Dec 2026 02:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDqjl4up
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3FF1F00936;
	Thu, 10 Dec 2026 02:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870050;
	bh=TzffwMHFaRetwpKxa5pfh37nrG8AgSjraHYiMZ0AjoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDqjl4up/tfEtPNL1zW7ssl0QdqiTeCgHRAiavt+F9IVI3kWp0vhQ1thyCzbL99g0
	 PQmP4tz0twCV8GYq6pRRIO8nQROGckDu73BIk8zViNzXQchQwzqz3o8CCt+hTfYKDY
	 WkbX8hyR4rOvJJlj06EGb44ddAcOv0GzPxWMrsPwga+Sm7GfsVUhnfvAaz7es4cR6q
	 qpchhozg2tZQybg9WV+XLq5T+iwcURTRvlqmAk+r34u+C85Mcdo5OR2O6sZpL44gL8
	 sk20D+ziNdZMFRXN+BkeBC91Y4b4nuKOBWyEI0wb6JYchQWHMyk6QLUeaL7TSjVocS
	 5WVG78C0iIGOQ==
Message-ID: <sashiko-outbox-259995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: cirrus,cs35l35: Convert to
 dtschema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-cs35l35-yaml-bindings-v1-1-cbfa4f687c12@proton.me>
References: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
 <20261210-cs35l35-yaml-bindings-v1-1-cbfa4f687c12@proton.me>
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
Date: Thu, 10 Dec 2026 02:34:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ASoC: dt-bindings: cirrus,cs35l35: missing uint32 $ref on
  boost properties
- [Low] ASoC: dt-bindings: cirrus,cs35l35: monitor arrays lack per-entry
  items
- [Low] ASoC: dt-bindings: cirrus,cs35l35: non-canonical property order
--

commit b86973676d6e9b932ebf4ff4abff818191e37de8
Author: Devon Openheim <devopenm@proton.me>

ASoC: dt-bindings: cirrus,cs35l35: Convert to dtschema

This commit converts the Cirrus Logic CS35L35 speaker amplifier
devicetree binding from txt to YAML dtschema format and aligns several
property names and the example with sound/soc/codecs/cs35l35.c.

> diff --git a/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml =
b/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml
> new file mode 100644
> index 0000000000000..4d879e3653fe2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml
> @@ -0,0 +1,320 @@

[ ... ]

> +  cirrus,boost-ind-nanohenry:
> +    description:
> +      Inductor value for boost converter, in nH. Valid values are
> +      1000, 1200, 1500 and 2200.
> +    enum: [1000, 1200, 1500, 2200]
> +
> +  cirrus,boost-ctl-millivolt:
> +    description:
> +      Boost voltage value in mV. Configures the boost converter
> +      output voltage, in increments of 100mV. Defaults to VP.
> +    minimum: 2600
> +    maximum: 9000
> +    multipleOf: 100
> +
> +  cirrus,boost-peak-milliamp:
> +    description:
> +      Boost-converter peak current limit in mA. Configures the
> +      peak current by monitoring the current through the boost FET.
> +    minimum: 1680
> +    maximum: 4480
> +    default: 2460

[Severity: Medium]
Do these three boost properties need an explicit
$ref: /schemas/types.yaml#/definitions/uint32?

None of -nanohenry, -millivolt, or -milliamp is a standard unit suffix
in dtschema property-units.yaml, so make dt_binding_check will fail on
them and cannot validate the integer constraints on devicetree values.
Sibling bindings such as
Documentation/devicetree/bindings/sound/cirrus,cs35l36.yaml add the
uint32 $ref on these properties.

[ ... ]

> +  monitor-config:
> +    description:
> +      Sub-node for the monitor signal formatting on the I2S port.
> +      Each value contains settings for depth, location and frame.
> +      If not used, the defaults for the 6 monitor signals are used.
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      cirrus,imon:
> +        description:
> +          4 8-bit values to set depth, location, frame and ADC
> +          scale of the IMON monitor signal.
> +        $ref: /schemas/types.yaml#/definitions/uint8-array
> +        minItems: 4
> +        maxItems: 4
> +
> +      cirrus,vmon:
> +        description:
> +          3 8-bit values to set depth, location and frame of the
> +          VMON monitor signal.
> +        $ref: /schemas/types.yaml#/definitions/uint8-array
> +        minItems: 3
> +        maxItems: 3

[Severity: Low]
Should the fixed-length arrays under monitor-config (cirrus,imon,
cirrus,vmon, cirrus,vpmon, cirrus,vbstmon, cirrus,vpbrstat, and
cirrus,zerofill) use an items list with per-entry descriptions instead
of minItems/maxItems and free-form prose?

Fixed-entry properties should describe each positional element in items
rather than restating counts and fields in description text.  Similarly,
cirrus,boost-ind-nanohenry and cirrus,boost-ctl-millivolt restate their
enum and multipleOf constraints in their descriptions.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - VA-supply
> +  - VP-supply
> +  - interrupts
> +  - cirrus,boost-ind-nanohenry

[ ... ]

> +        audio-codec@40 {
> +            compatible =3D "cirrus,cs35l35";
> +            reg =3D <0x40>;
> +            #sound-dai-cells =3D <0>;
> +            VA-supply =3D <&dummy_vreg>;
> +            VP-supply =3D <&dummy_vreg>;
> +            reset-gpios =3D <&gpio0 54 GPIO_ACTIVE_HIGH>;
> +            interrupts =3D <3 IRQ_TYPE_LEVEL_LOW>;

[Severity: Low]
Should interrupts be moved immediately after reg in both required and
the example node?

The properties block already places interrupts right after reg, matching
the canonical devicetree property order (compatible, reg, interrupts,
...), while required and examples put supplies, #sound-dai-cells, and
reset-gpios ahead of it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-cs35l35-ya=
ml-bindings-v1-0-cbfa4f687c12@proton.me?part=3D1
