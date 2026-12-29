Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536406;
	b=umoeYDMf8/DedBWy39NypgOLal4hM9zTYFGiwFmT4aNmeeROaoE+vkyMaRL0yQw5CMtS
	 0eT0+clTY79pX+BNUvJadHoayU0sqpJJSlXWa/+ZCl1KBZAm1cRmS+sx7SkLtLNUKLdcJ
	 FCcKGTDUFJH6XcVfZQcfsgFEFVK7p5xtlfMWQrWg/DzbE+eUoxamRvCyNNKKndW5O0u7x
	 r4Sp+K8VEXjVx1iuAVAhJoafdLL+Ahp9LU42cHvmcgapGHJP69+wyv2PvKKePE5HurMft
	 Yw+CdN+YJco2bqVbOQnhLXQttjAPBLKp/zoXGLcnJCwYsvNhpJ/uGvFf9F+fFu4jYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qLeKnaNQuK80Imb38XcV9dP/AVRmL+z47gALJ973A9k=;
	b=jvFAOZb7eZtYyiesM36UsA6dAHlyXc5iz2xkB2asN4WOq8Jzl3rg/qsFDbc6jO68bAA+
	 TDPQbNgapU6YTy5x2J9WFwQOYyuxEVOATlxmPI/HIK2407LNW+LN5EjHYdiL+cJvy7mNb
	 26I3h1pMjS1IGi3iVCyHbhat4cnOQUDMPBMCO4PjQLpDHaG3EQ7RQyL5NazC41EgOIlPn
	 USRrHrPqZ6eGbFC26GGp8Sg0rnVNSXhkPJH9J1smPDhmnmrZRZuIkcHnDMX46OaoX4l9X
	 CPEUUPnvt3mpTKukaXtv/ffqjM8q2t72nqAkC/fbs+HjiWV0n8QNJ+vRFkfRl7U5ZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFHfZRSX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D40606A31F;
	Tue, 29 Dec 2026 09:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFHfZRSX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75891F000D9;
	Tue, 29 Dec 2026 09:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536405;
	bh=qLeKnaNQuK80Imb38XcV9dP/AVRmL+z47gALJ973A9k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jFHfZRSXZ28CyovjMGpS7qtDOKAApscOIKRV/GeHp19c6vO0/rHYYpU+MDdzJw2Ci
	 rtHmkmnm51x/FXmCS9WQPOBrdcLvHjjRV/LZuy0GQdkczD/k02J66MZ64g0vA5alGI
	 uwNU5qJwB6XGS/N/dvnGq07MFqcsyFerF9HN6ITMXM0Wg6yuiXC4OxlEePvkkjqyyR
	 QDWsR63HSZWCkoBCb+0USmJPBd66+12kydFXPsnz+BU1yYKe4nIcFFMhdkSqTmMnfz
	 0IJ9fFNyy/iJXfOyaPQ270X6/si9D+Cu6sFEq1iP+lWGdnDkLZTX8RAXDHV6AHwU3R
	 b8ahzTKspKVKA==
Date: Tue, 29 Dec 2026 10:26:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/7] ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add
 MDM9607
Message-ID: <20261229-daft-urban-potoo-b5efaf@quoll>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-6-27884c52e380@linaro.org>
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
In-Reply-To: <20261228-qdsp6-pcm-v1-6-27884c52e380@linaro.org>

On Mon, Dec 28, 2026 at 03:51:54PM +0100, Stephan Gerhold wrote:
>    reg:
> -    items:
> -      - description: Microphone I/O mux register address
> -      - description: Speaker I/O mux register address
> +    minItems: 1
> +    maxItems: 2
>  
>    reg-names:
> -    items:
> -      - const: mic-iomux
> -      - const: spkr-iomux
> +    minItems: 1
> +    maxItems: 2
>  
>    audio-routing:
>      $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> @@ -69,12 +68,24 @@ patternProperties:
>        cpu:
>          description: Holds subnode which indicates cpu dai.
>          type: object
> +        $ref: tdm-slot.yaml#

I think this warrants separate binding file - if your children reference
different schemas then they are quite different.

Best regards,
Krzysztof

