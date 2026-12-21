Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847860;
	b=2Bg79wjlAcgxC9gzfEbC5ErFyzUELtgnno4EE6HtVB1p5PosrCN4JhTMdsI84PqCbG5t
	 zVWeB6ryV0KwMsTbclTbLQ1Gu5v1AA24KWGbyQrgpQH+dH71pxRTfaR+gz31pyaGzUFyg
	 f9Y0M8380m0gXbKGWESMAyTeP+psYLT3nd0vDL2YwVmKcvM68JGELR3SWhexq6g/y3se1
	 bd1qDVZvwxRqJ+UH7jr3KLk31QPVarbN23mi5MKYIZLKX5LM/1RlyOxAQUrolUCD6LMTt
	 Nojv7giINdZqxSFX1EB/8003DFUFh9N9A461T0Rn82qU9+zWSZjDY/M19YBBX6B7WWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sP/0C+3AJukwI8X18L5q8a+E2iOa91K25dZMi1zCBPg=;
	b=aKn0repEDrkk/V7Zg0e7vEiswkIJpBtp3Inqqogs22HKHtqmUVEfvn9xEOxFeHZTNpdO
	 L/qKWUmFSiktPKRZBrL4uffUE+eiHz+BQIirYFmt1jEoAI50LU8IK5ewTcLOleD0Lz9p8
	 O38b0owox9FIDwtLH4XWSqyuyGb5E+HiNn2fUMxEsIPeA4nSEC1gZjJHS0kXh6ZfOqQ16
	 VM7owPU38xltrceN3iXNxoqW2VjOrW4TSYgjDbe3yHGXxH6JCurGQBFGTkY+99Ywzf8UF
	 aRYG1x+ZwXgTTBoJe3gqhhcG6Z6WM1FSybzp9dQl1E5sjLufj5KX8EGUlh6afETfdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPThVjhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEE0606A31A;
	Mon, 21 Dec 2026 10:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPThVjhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4C51F000D9;
	Mon, 21 Dec 2026 10:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847860;
	bh=sP/0C+3AJukwI8X18L5q8a+E2iOa91K25dZMi1zCBPg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aPThVjhUIZCkGc7fSmCgoSpTTzq/l48kmuMs8Y9JG/lXGlLzWK8PqkhMwt7AY7w3Q
	 RJZXMCA/Yy0QS61eTHvX9OYeqvsY2PAaYQev2CPzOT+xUMrC0ONX7Fb6D5NmAYVG3m
	 ISJf8UpacDzJj1s3Ia8uaAkzOTCtEMEpiW1ReHDmt6QkILPb32EHGUdkDzMv31b6Ts
	 lVUM+lo9eh30R3JqyqmShfMC7S4MZdhBWYqxG3leaEOaX5NypRCjX1TipZ4Z8LU8Qf
	 DWaM+vpynhNDxCuG2xjT29blNt1a0mLRHnAI4fnJSXl1gmESMNSAc+hwi9M0OQPMW7
	 ZP1tXKzwhD/Hg==
Date: Mon, 21 Dec 2026 11:10:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Martin Botka <martin.botka@somainline.org>, 
	Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
Message-ID: <20261221-invincible-musical-phoenix-ff41df@quoll>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
 <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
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
In-Reply-To: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>


On Sun, 20 Dec 2026 15:08:40 -0300, Fabricio Akio wrote:
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sdm630.dtsi | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




