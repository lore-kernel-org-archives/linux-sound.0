Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578109;
	b=TgdR/rkEqlS2Hz7qR9qwJ57W9mfKlww85RqNxu9ECR5ZqIaKn3gu9bYCIMslzrbn6CfN
	 pLfnUiBHTJugPDEogWZSUn2e1kmmd9EuAqDV4p7bFAr55Mv79PFBV5DheV83GjrIC0hmY
	 EvVtGkLqyFulnJ4W6wBsWnk9LiSr01Y8EwxH/uOYqv5C2IUhwTLYW9a48EtavyvIuqlMG
	 kDjYMpsDD3fIQRMc8DqQfB0t36frHYFf5pTR6hNJe4fJrVTVkISi/eg9dL2MCyE1nfKpF
	 LmAXxMcRHvjUAGsnv2p1hoj0eN57dv5VLShBdDKtVID32nLxYC5LJ0Zq4wI7qpY1piw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IuDSbOCprwRbIQfPC6CGTdsbO/PrHfLCqNIEVl8a66w=;
	b=qq3nFru1Md0tNk05bBjrzDsDVhW/2FBNFynceudQMkjiCzP9pBL+RdRXAL8LJupjRZhP
	 Ill/0l8hAqFQu4LKmFBevy7sbYwuB+qxC7AZvsBCVCks7RfGTNvN2K8FQypti4n3xDj4t
	 3iRpbpWfK2ai8HX0lpZmVo3zTdleKTgtMuVyd7B+v8WW5MT58n4pJXPeyH1/NbP3F8t0C
	 pPZoK9M9DvnBLGU5AtqkwuhnY44yQYSQ10oekJcM5qo/O9Yl7J4GMFVzk463TJMVW8mEG
	 pOB7J2tyGevGHG/IlCPg+He6UwdyJ2vHjfEczwgnGPXvaOKZFk8mtcYIQXIEaePpH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEVYzO7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF81F606A334;
	Fri, 18 Dec 2026 07:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEVYzO7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4911F000DA;
	Fri, 18 Dec 2026 07:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578108;
	bh=IuDSbOCprwRbIQfPC6CGTdsbO/PrHfLCqNIEVl8a66w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BEVYzO7yGMkfUxETvO3neem0ggVHnCx8RjvKdnXS/tb7IQzgUmW4j1AEQNFsnvAgn
	 CvPYXjq2W+15pWBAcsFdn3n9wMieA1mTEPOXxIGAfCY43xDlupqHua/SxQzZX1v1E0
	 7UrjY1TwwhNlNaj3j752eifNiIB4ZTjNAH4nrnoGewjod9h0GrBrsoT88Cauptuskt
	 BXHeyoHFQR6xaQzM7M3tR+aP5VTo2VqwhLEockbWq80g4NHUTgB5upN6bwhCl8oRWh
	 3dGlkVUgI77/cYewQJQ/xP57suZsoRi31FNkUs2YY5uotZNEMDNw4rAcTNvfWlDx6j
	 PAIEUrmzDTCJw==
Date: Fri, 18 Dec 2026 08:15:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	Srinivas Kandagatla <srini@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Takashi Iwai <tiwai@suse.com>, Lee Jones <lee@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, patches@opensource.cirrus.com, 
	Liam Girdwood <lgirdwood@gmail.com>, Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Rob Herring <robh@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v2 3/7] ASoC: dt-bindings: cirrus,madera: Add the codec's
 SLIMbus device
Message-ID: <20261218-funky-bulky-cougar-8dd4d9@quoll>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-3-dab7c9fbcab1@gmail.com>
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
In-Reply-To: <20261210-madera-slimbus-v2-3-dab7c9fbcab1@gmail.com>


On Thu, 10 Dec 2026 13:32:10 -0300, Fabricio Akio wrote:
> Madera codecs other than the CS47L15 have a SLIMbus audio interface
> beside their control bus, and on SLIMbus the codec is a device of its
> own. Add a phandle from the codec's node to it, for boards that connect
> the interface, and refuse it on the CS47L15.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
> v2: the property is refused on the CS47L15, which has no SLIMbus
> interface.
> ---
>  Documentation/devicetree/bindings/mfd/cirrus,madera.yaml   | 3 +++
>  Documentation/devicetree/bindings/sound/cirrus,madera.yaml | 6 ++++++
>  2 files changed, 9 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




