Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311437;
	b=EYm7yQ2IX/zc4g8aF9tijKn/O70psa//unKQj4fcgWChNV7fN+YV8yHb7AinPv0l/xrc
	 BHD5b7EKd/C90hoJzLX8mM2P5c9ZO23xATv5sMXsXL1VAebJgOg7zou+nfh4YXEk5DojG
	 IRTYW4VLYriN3L5ykiH6nSMdv+6tiUaCnfc08rBuRgKS8URN5FMCRpL4uqmv9bhS8jib6
	 q87BPyFI+MSgWelEf+9NEUwIZHiY9TcsYwmubFcechViMrGyXbTu5BKdeVeJITOdsasCJ
	 sfv57zVzMZpII0nX5lPtukTKPezTfjzjP2tZeeyHaK5Q3A+++UEGsvikfxISD3bAGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311437;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RrnZUH0ei0GcFwPoghZ08rmj5c87nfsK4PTAWJWRDRM=;
	b=ZkhI+RtEhoxRF9j4GR5cIPqbbTZQ3Y8vrMbC3oybXXjJCwCiRtIj5H5QxEt3ApbYunXE
	 A+NepGmy55We2DPXtlJheMQnEJWWy+OfTwyRDgDNVO6gQrKUGH03uS30oB9lQ9FtjFnlD
	 rHQtOvxViw12H6Y4Hl4dD0qTZ4mN2tdqa8Xd6tVZMDAc+sXkLYpaNle5yOwlx5/oFPZWW
	 Xre1V03GXhR2o01fgpmUsVOKrBNEenubfzffHKbCL2kg4Ct8HqL214FR3SmWX2OmGwZ01
	 dWEUqgThf4j63TXcJc/NpEphJX3GvJwWe5lcMzIbISFaeWPwc5gCx0fPCf7Rtqea4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ony4+Rn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4615A606A31D;
	Tue, 15 Dec 2026 05:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ony4+Rn2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EBA91F01564;
	Tue, 15 Dec 2026 05:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311437;
	bh=RrnZUH0ei0GcFwPoghZ08rmj5c87nfsK4PTAWJWRDRM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ony4+Rn2hAHy5YzKlvfD/fV0rMGHtPXW6sdP3PT6yWAbhsR3bIdd9My2zu7MBxc5Q
	 3dvU32GyCfOWDHTd4wEEPH1+IMmyZyOUYVB3GcDropjOJwtERjBLeuG1tDa8HkBXPp
	 Akj/PbYri6KYNJ84hIeF0DyWhxXWNKS3mt1xiwPxWXGhb47TiuZ9p9Pel7RrTqOC6a
	 vcijAE8JyhCgIQi1UHlg7v8DlDid8kkhlkz3/1yz10W/psVFDJ5pZ54ZFq4UDD10F4
	 bdVYfj9zx9Se1o/7Va9OIgxec6qXUS8etqPrvO9WhD0q1pXvbz69xvz/dwvurhjiXE
	 m1KXl08o5bWvA==
Date: Tue, 15 Dec 2026 06:10:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, patches@opensource.cirrus.com, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daniel.baluta@nxp.com
Subject: Re: [PATCH v3] ASoC: dt-bindings: wm8741: Convert to DT schema
Message-ID: <20261215-convivial-phoenix-of-relaxation-ae2b2a@quoll>
References: <20261210152620.11885-1-tanaselorena3@gmail.com>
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
In-Reply-To: <20261210152620.11885-1-tanaselorena3@gmail.com>

On Thu, Dec 10, 2026 at 05:26:20PM +0200, Lorena Tanase wrote:
> Convert the Wolfson WM8741 audio DAC bindings from txt to DT schema.

You need to explain here changes done to the binding, beside straight
conversion (supplies) with reason.

> 
> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
> ---
> Changes since v1:
> * There was no public v1 so numbering starts at v2 (sorry for that)
> Changes since v2:
> * Fix .yaml indentation
> * Add AVDD-supply and DVDD-supply, used by the driver
> * Add #sound-dai-cells and SPI peripheral properties
> * Drop the now unused sound/wm* entry from MAINTAINERS
> * Fix errors reported by dt_binding_check and checkpatch.pl
> 
> Link to v2: https://lore.kernel.org/all/20261109165522.6663-1-tanaselorena3@gmail.com/
>  .../devicetree/bindings/sound/wlf,wm8741.yaml | 77 +++++++++++++++++++
>  .../devicetree/bindings/sound/wm8741.txt      | 29 -------
>  MAINTAINERS                                   |  1 -
>  3 files changed, 77 insertions(+), 30 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
>  delete mode 100644 Documentation/devicetree/bindings/sound/wm8741.txt
> 
> diff --git a/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
> new file mode 100644
> index 000000000000..299d1f1ee668
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
> @@ -0,0 +1,77 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/sound/wlf,wm8741.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: WM8741 audio codec
> +
> +description: |
> +  Wolfson Microelectronics WM8741 audio CODEC
> +
> +maintainers:
> +  - patches@opensource.cirrus.com

Please put here person(s) instead.

Best regards,
Krzysztof

