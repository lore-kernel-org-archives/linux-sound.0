Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936551;
	b=vhP4UWrOZEWN3vgDAVfEu7EZR86ubCNZaIJR9vSGRrBS/K94/PFVKvGxTSPXRt+bQoC9
	 e49/ZSCbQBo5IEfxERK+BJl/LZ/YaQogrYvmTcfVr3d0E16kAGH2oC6tN5UuhewgypusP
	 cjf7F0MNDrrnbIRDDQu3NqeBhYCxzEoKq+lY70ewKGJpQYg+7SDcI5sngr1mjHroulSZe
	 qtC4qbirzKgEdqzsfulYVc6MQcCUSRGauuInNRs0NcqPyzHdk/AOJy25YQLYWyXLnSLMb
	 0qH+ja6HE76e1pX7+8JuCx4j7RQYC8QXgsJW82/e2OC+qXV/V9KBioGg21B+RjKFy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936551;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8eM3DIw6gCDiTWGlK5tC35HKjJxSgEzqAkaFOqazgYc=;
	b=3OsosK/8i+Nd/2HIGMYdva//nt7X/vtwHQnRC7cUvkqy/nwfTjOuQtH2VY5mk0lmSkdT
	 0uGQwsDBrW34SZo2qvHz40da7zjThterzzYeC/UUbClGaomXU0lhJ/B7+v13AeMMttGo1
	 FV1o0zFx2L4bR42dN2nlq85aW5AqwAPF1fxQrcz/4s7+IOw9cBnNydbY3bJJR8f51z1ki
	 qrOsfMvIYa/7LyW5qeoSoUW13GU+VE+oMZviVofp1eyZ6IoSCp6th7B5Jia5yY4K6QM2v
	 5AHRHE84P1Cj07mQmCAO+yL4LQ0YaTXoPDG7HWbFkjoR7BiOGUN91g8L7gHzEJ+LcgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc8JVeAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F899606A684;
	Tue, 22 Dec 2026 10:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc8JVeAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3AF1F000D9;
	Tue, 22 Dec 2026 10:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936551;
	bh=8eM3DIw6gCDiTWGlK5tC35HKjJxSgEzqAkaFOqazgYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oc8JVeAhaAlvUpFrCH920sbaStQR48DomeFLJMeJex8NOc8fCwP34rPy0LIFipawu
	 m3x/VV1nj0BNFnEOabu9ZONV9AXAOcyFFoh08RvTeGgPnBLiuRgIWGJG8OxQ84RCRi
	 hzoM1/K/xlmVQPvspNrCjJbr69wxD59hbSv8Sk/mTI/wR7qbJzxUY4bWe6pSxMRErQ
	 GN4Ev4q9iwZJmU4H8mHMavWqG6mX9EHYs/qK1Fyc29P/BjGFvb0AaTyr/hyen5dYQx
	 JBxOFC36OqPXwLp+jNiol8gRRcrwDkv45bBdeEd3VQGe+Hk3Cteq9JKsYBDemfXkWA
	 jy9AbwnRWKM/g==
Date: Tue, 22 Dec 2026 11:49:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
Message-ID: <20261222-aggressive-deer-of-weather-d3297f@quoll>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
 <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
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
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>

On Thu, Dec 17, 2026 at 11:53:05AM +0100, Valerio Setti wrote:
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
> 
> Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")

Nothing to fix here. This is just an example, does not matter. Drop.

Best regards,
Krzysztof

