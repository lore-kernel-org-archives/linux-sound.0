Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758414;
	b=5tQmJLavNw3n9qQGxg80oH1WoYsAqGmHlGl0t8nYYTzOXgoObZZkaSvgp6OvETru8I8v
	 lWtGBwMLlq8NAdrwsa6xc2IbDPAP3J7DDpw3L/l04qah3KeWjwjyFFfLVS3S+JO/414Kf
	 3ZCuMxHNhvzTZN3DGm8uXsF9+L6ydXG/O8ghPoNVz1dE7KQbrvQPpFrUB0FthQfHE6crP
	 vbLusIx/Y/EO270VxF1cE2Kbtgjt29S2Syj+jvAkxFANtXS63KLvAenw7ElpWO0ZO+gyl
	 h6QNfxx34S0EwxAbG9SMMwEbQfQQ0M/CZrDSfgdrK2LebXeDlKNF1EnJT9O3j5OeMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OfoNlK3NP8h2P6sgT8+qkHvG4ZyK+DXm6m/piKjBjD4=;
	b=jjupXyNIJ5iXJ+Y9D05yytTpTBA0Gi8uh9itWuAJsoLUcz0AqbxnAq58nmJS+EdJMTY6
	 U6YF9Qqq7/95EKO0nbgoBk0uhMXqu9ivbOzgLcrQy3itq1o5dQhcZFUZzE2h4hCLzIHkU
	 26P7XtM9wj6cE2o8Oopz3QSze7IuC+11BTwGnGS9qt0hqiCCWdBtapnmhdAasWCQDH74M
	 PaSXBjuoTsZ91TQoNL+H+QobiP0FhreorP7rYKlEkXTA4mCE+zzs7JW3do+YgMh2A5Ohd
	 uDjPiXp0dFhD5+B3Eq9o7BP588j2O8adTJhxHjPnMyxSLgZqHnmsmFYOy9ehDsO3GGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqYxytyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B05606A31A;
	Sun, 20 Dec 2026 09:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqYxytyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC051F000D9;
	Sun, 20 Dec 2026 09:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758414;
	bh=OfoNlK3NP8h2P6sgT8+qkHvG4ZyK+DXm6m/piKjBjD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IqYxytywaXrSc6yIUKD/wP/MJTsDvklzNIwjN1Howd431GsywMkHmottqGSCfTajI
	 Gxfcy/jWSGc29FoaJRpVlIilcwIYOAhEQJG7KU9YrRHLnq/Mtu19BdDdAfLKM/JTdF
	 jxP37fvQyWdm8xd0VkokhcQLpygRD+EJi0Jt9KygoTjeZnRefj0su5F7Cv5EUsj7jA
	 0Sp+HwX+hBVMFQpLKnZ1UZdNHIHATN+JX79S7LCs/P5NJcIT0kQYf5l4+K6xwsJ/cU
	 MK0J9/QDWV5C5tRj4Aksv/0jtIy5NAkMtxDLEjyWTN4qX326mlN2LJ1yVeL7popSV3
	 VnK8pg775PVQA==
Message-ID: <sashiko-outbox-280219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
 speaker amplifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-asoc-max98505-v1-1-8ca5333fc93a@gmail.com>
References: <20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com>
 <20261220-asoc-max98505-v1-1-8ca5333fc93a@gmail.com>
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
Date: Sun, 20 Dec 2026 09:20:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: max98505 schema omits supplies and IRQ/GPIO
  properties
--

commit 40c7e44ed8fc915b9b00900c8247c3555ec8ac21
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier

This commit adds a Devicetree binding schema for the Maxim Integrated
MAX98505 Class-D mono speaker amplifier on I2C.

> diff --git a/Documentation/devicetree/bindings/sound/maxim,max98505.yaml =
b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
> new file mode 100644
> index 0000000000000..72afd700fc89b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
> @@ -0,0 +1,48 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: maxim,max98505
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#sound-dai-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#sound-dai-cells"
> +
> +unevaluatedProperties: false

[Severity: Low]
Should this binding also describe the MAX98505 power supplies, interrupt
line, reference clock, or reset/shutdown GPIOs?

Because unevaluatedProperties: false rejects unlisted properties, board
DTS nodes describing wired regulators or IRQ/GPIO pins will fail
dtbs_check, and power supplies cannot be made required later without
breaking DT ABI compatibility.

Commit "ASoC: codecs: Add Maxim MAX98505 speaker amplifier support"
references VBAT monitoring, interrupt clear registers, and a reference
clock input, and sibling bindings such as maxim,max98504.yaml document
interrupts and supply rails.

If the MAX98505 truly exposes no DT resources beyond compatible, reg,
#sound-dai-cells =3D <0>, and an optional reset-gpios, it could be added to
Documentation/devicetree/bindings/sound/trivial-codec.yaml instead of
introducing a new schema file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-asoc-max98=
505-v1-0-8ca5333fc93a@gmail.com?part=3D1
