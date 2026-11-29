Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945443;
	b=rOgKZaZF7r6dB0vz1ymyIORD5Bm4U5jvVUSVlqlEnpmw4nz3HdX+xsSCC8B96+RN+tGV
	 pcBFa5vcdGxud3fgxQbC3K5WqzQlttkKuVjjrQyiExQnBsb7SdL/Ro+pFDd1Pph0G9PDi
	 pEKSAiz33ZC2gRXlaEFxJT6vftWnR9RvPhpVmpmqOj+AzjOPhliolCQgEJODxZKXfUREs
	 iTs3qALepHb5Y85JkXt3HBsGAf0cMbG5QwCywe0pgddKDuuV1Kr2SxvOEVIhdR9iU39DP
	 VLbnez/P7n5taQya+KaSFUffluKBO5PWqWYEuxEq1ycQu1kk1KzUwSgQR2X9DZ9OHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945443;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EqBILl/1dJaEJrmG1bV4X6pSTjO7hmEiE34fir14ipg=;
	b=LosEDb20cIrr/wBcxEgicbG2h9hgis1gWEifrrYJeBcmyZdMxUfBSU+oSAB4xhevjXAh
	 aX+ffgmRt+4mu5WqltVal2//szWptJ2/450aFX3itvIfMt9fTCr3MbhMD7pFEUlflo1ej
	 QQ49Zdz88m5vhrhGI8XZaBdfQJwaK5dbDURd9i/1OnUGyps/NFEseMljCDQZ4EKEBrVKq
	 GrGrCHni9kQVrLn4ljLkPIuD2iKi2aUA4DwgcUB5Q0m628/ZOSgPF7CwE2OXIZ13kazVb
	 jOKoyxbWbVGqUEAk4qXA1wSbHzVNinzxeenlKIbEIZDrwShbv13I3PCVs+HU7CUd1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkoMs8qF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EE6606A327;
	Sun, 29 Nov 2026 09:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkoMs8qF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1DB1F00896;
	Sun, 29 Nov 2026 09:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945443;
	bh=EqBILl/1dJaEJrmG1bV4X6pSTjO7hmEiE34fir14ipg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RkoMs8qF4YLHPQmMdwd4Wk8q9SJxCopmmbHtKJCbVNQcXZC2W8BZCjNCRjVWidPgK
	 cqARaEPxOuOAIhtcQtUrw0k2DKf3tsTpk9g7VZ5Rr7OCDlepsVCrTr2PB9hB/JxkIs
	 0gIA9+W1x/mX0t/R9w2MQFu81JykDjuN9rv6ne7s2nW7MHA14RC9rJEZ0tW7HV6/ML
	 Gmmh7EjryVh7ZXgwB5KMb9dHd53Os/snHvvrQXPeldPcnLizRpXJJOwVukzq3P08o8
	 NVVZ/bas/jrXjHjKGVk8srot2oMeJWJvY1Q75OCDV/tIAvDhS7x2l9IRcKuILLxaHZ
	 YzQv9SqhcMjbw==
Date: Sun, 29 Nov 2026 10:43:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Michal Simek <michal.simek@amd.com>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, naveen.gaddipati@amd.com
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: xlnx,audio-formatter: add the
 AXI4-Stream clocks
Message-ID: <20261129-talented-basilisk-of-warranty-ab8fdf@quoll>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>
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
In-Reply-To: <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>

On Wed, Nov 25, 2026 at 05:18:36PM +0530, Dhanunjanrao Katta wrote:
> The formatter has four clock inputs. Besides the AXI4-Lite control

Here four, a bit later 3 or 4.

> clock and the audio master clock, each of the two data movers has its
> own AXI4-Stream clock. Only the first two are described, so a device
> tree that lists a stream clock fails validation.
> 
> The MM2S and S2MM movers are instantiated independently of each other
> and a design may have only one of them. Let the third name be either
> stream clock, so a capture only design does not have to leave a hole
> where the MM2S clock would go.
> 
> The descriptions of the two existing clocks are wrong as well.
> s_axi_lite_aclk is the control interface clock and not a clock for the
> data stream, and aud_mclk is the audio master clock.
> 
> While here, move allOf below required to match the layout used by the
> other bindings.
> 
> Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
> ---
>  .../bindings/sound/xlnx,audio-formatter.yaml  | 22 +++++++++++++------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> index 82fa448bd2e9..a9463f3bf864 100644
> --- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> +++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> @@ -13,9 +13,6 @@ description:
>  maintainers:
>    - Vincenzo Frascino <vincenzo.frascino@arm.com>
>  
> -allOf:
> -  - $ref: dai-common.yaml#
> -
>  properties:
>    compatible:
>      enum:
> @@ -38,15 +35,22 @@ properties:
>  
>    clock-names:
>      minItems: 1
> +    uniqueItems: true

This should not be needed.

>      items:
>        - const: s_axi_lite_aclk
>        - const: aud_mclk
> +      - enum: [m_axis_mm2s_aclk, s_axis_s2mm_aclk]
> +      - const: s_axis_s2mm_aclk

Looks like you use source clock names, instead of actual inputs.

>  
>    clocks:
>      minItems: 1
>      items:
> -      - description: clock for the axi data stream
> -      - description: clock for the MEMS microphone data stream
> +      - description: AXI4-Lite control interface clock
> +      - description: audio master clock
> +      - description:
> +          AXI4-Stream clock of the MM2S data mover, or of the S2MM data
> +          mover in a design that only has the S2MM one
> +      - description: AXI4-Stream clock of the S2MM data mover
>  
>  required:
>    - compatible
> @@ -56,6 +60,9 @@ required:
>    - clock-names
>    - clocks
>  
> +allOf:
> +  - $ref: dai-common.yaml#
> +

This change does not look relevant to the commit.

Best regards,
Krzysztof

