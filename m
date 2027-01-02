Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878407;
	b=wuMfhT5q0/J3mp8BUyZIbiB7U//KUE+D2sKd/w5wY7E0hQ+oZs+AoDD1LX+bkE46kesX
	 QAa9e4YXdi1FeRjTSEWPxVz9rPytFwxK3A3YP3Q558gJxqi5FIEkKZQHC+jBa+s/lkp3/
	 /5FZBxwkdEV4QvVFTIcgKpX9Yhfa2rDqpTw4qCBJy3vmgvjINl1Ih/IADnbzqNFtUM3Wc
	 QDXzo9Utk28MTfamtZqH6n6q/3aFdfxjd1TlLrArVQp3ot9Ou1DvJbIhMpHpoz0EfKUNY
	 cnyMDDsKII67EgRZFpc1q9/H4rCgkiI1JQu4OCTElH98C4uWiSjI+r0lVRXlR/kpSHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VGHyw8UcSEiS2JncHpeurdE1Ktiu9MvowR8WrW5bKNY=;
	b=H2uyE+Dn232YGPD+fq2eNuM1FhRnG76e2UqjgpYbs1CVGFGT81bPbY8QkqmQFXyTOq27
	 nD9+coDmAIP3HEOeTLLP71UMy8Ox0jmKE8mxG4a6/mN+cbJ7blNfpXI20TUOvP0j6FYcM
	 8UqjOXbV5NbSAix2ZzE9z2u9+zNpV7PnZaPRXFsgV/vYDZwC86gzLBxyC1AKVs4U6DU5H
	 z8UPvHGFAo960Vby3v9HjRn6+HUliKQ6AtTowMzOFsv1dwBiH1alOl8Di0wv/6BKrSuKc
	 UG8pdDS66pQjQmpqxdoXAWBMqLwEiUqfnglIw0eUusEvZOD6LYldafYp7tW+tBHCkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9N9m69k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9D6606A31F;
	Sat,  2 Jan 2027 08:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9N9m69k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CBE1F000C4;
	Sat,  2 Jan 2027 08:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878407;
	bh=VGHyw8UcSEiS2JncHpeurdE1Ktiu9MvowR8WrW5bKNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9N9m69kxydBMtMuFN2DSTfX1uV5SP2FI+HfESYPFve0KI5TRfsd/qObBcI+JHs47
	 kJm5qnCIFvw/2sVq5mmhQtSS4PUh8MN82qNVkkamT5o2clqskpTqKQ0AqPJGJlz8As
	 mU6TUKjfxVSwO1bISDe0OAHHmCJ7y2KyRAFHCSrWHMmzbOJiCszsJ1bfhxfUXlvSni
	 y4Y4gsC2wah8qUmctNLP5f46t9YMnSA7G5mhqW7RM1OLsgAN2zhQgEG22CQz9x7HdI
	 63fBB6ax2KjsypUBkzm9fE2MtDvtr/hPobFDzPjfjOXd9YtDRMDZNE85/NuGCJR36Z
	 O/btM05r3FkaQ==
Message-ID: <sashiko-outbox-295257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: nxp,uda1334: convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Morse" <still_@mailum.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102-dt-yaml-uda1334-v1-1-95de11ec182c@mailum.com>
References: <20270102-dt-yaml-uda1334-v1-1-95de11ec182c@mailum.com>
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
Date: Sat, 02 Jan 2027 08:26:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: nxp,uda1334: additionalProperties blocks
  sound-name-prefix
--

commit 8c7541a33916761a7aac4340750bbb7fb210ace0
Author: Joseph Morse <still_@mailum.com>

ASoC: dt-bindings: nxp,uda1334: convert to DT schema

This commit converts the NXP UDA1334 audio CODEC devicetree binding from
plain text to a YAML DT schema.

> diff --git a/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml b/D=
ocumentation/devicetree/bindings/sound/nxp,uda1334.yaml
> new file mode 100644
> index 0000000000000..25daa8ca6124b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml
> @@ -0,0 +1,49 @@

[ ... ]

> +allOf:
> +  - $ref: dai-common.yaml#
> +
> +additionalProperties: false

[Severity: Low]
Should this be unevaluatedProperties: false instead of
additionalProperties: false?

dai-common.yaml transitively references component-common.yaml, which
defines sound-name-prefix.  With additionalProperties: false, properties
inherited through allOf are rejected during dtbs_check, so any
nxp,uda1334 node setting sound-name-prefix will fail schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-dt-yaml-ud=
a1334-v1-1-95de11ec182c@mailum.com?part=3D1
