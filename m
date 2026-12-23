Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026124;
	b=jzfHnKtGWPUrTc5v4Gtrtl5xQ1D5V4FgSC+QiijptMB62MuGGV1oBYQgzyVhjejept/w
	 bX8LmrYp5YURgPwabOfCY0+cAmRWt3EVuhIm9KRT+5KQ0eJ9ri1sgL9Zxs2OG11FFAfyN
	 DQuj4l4WEfHX0ZMtu8Ak/4rLR7ZWE5Mo17GNab16hoslhdZKTit9AgWpwVRJwU/6VlDlQ
	 xOmlV27xkNjbeGzyOhbozo+5BgCIbeIdfp3EFehvoNlOSNJcNqyubup97avIfzeeHZqAJ
	 hQ18QtX7qR/AZYBlVAcUh1yAyDtGpuG9TE84BFayR6H7D8aEwhflGUaN/wHLNtZZn0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/ejHNMY+tVp/7GC8nW31XY/jh1Uvj/ehjyM5DH0ztG0=;
	b=KLmZPtrP61PIMmJZC5/ztQU9OEkCiMctGG3DeNRuNoPnQ3K7DR0GxqPKCAo28WsT+Ygi
	 tGQoxJSDmJJSLgpmUPqcOvsEDDSAksJFcIZ31OxoOJ5m3UTQZHMwuJTHFO/dbpAFDhJqd
	 4HedURH/+io/EN4mXcTCXAbMMp/lzkqDNk/Ilhc7stlIyYq5FgtaXls5JQTLV3E27uOdl
	 LPa4FVUowzvouZXBoL3nWVLT4tvhTwPICI3x8zrhz8oTqrKz0Iue7dPXN+VG4hyTqCgSz
	 1TA5TIteB+yqV4qY+u96o93fxzLpbeosMlBQ8LN8C7bfP4VtX9gYK7HATjt/SPsHAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGbyQbdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D240606A33A;
	Wed, 23 Dec 2026 11:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGbyQbdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CAC1F000D9;
	Wed, 23 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026124;
	bh=/ejHNMY+tVp/7GC8nW31XY/jh1Uvj/ehjyM5DH0ztG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oGbyQbdEYSCC29eoogua6WM4t6JMxcClIJCkOtwzXhN4m4WugWZikpKppZPnKO4MG
	 6RnNVl10BGDFUpZS3QbEN16NvMneC4rcfVxgxNbPu1X/4ZcfUm2ql55HIvRsetgbi9
	 5KgDvx4WFoIkLIL+CTZsV/g7Z3DgzNazx6z622xpbhq/oBA+YNOQYltYIoUgRh2A1e
	 aGl0nbv1IGGgXeFDMrxFB8wYO7JEstdCz4lUJPwM9mu2MOh5OjqYwpl4AVWU9wngAG
	 z/os3dH9NMjeMPrTuK6HUtY1azpD/RG4rcOVLmDweRV5cTDrYBgHGdPuTCID/z4rTb
	 D3ZmaKLqjqOoQ==
Date: Wed, 23 Dec 2026 12:42:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Mark Brown <broonie@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v2 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
Message-ID: <20261223-invisible-mosquito-of-election-fcfd7f@quoll>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
 <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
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
In-Reply-To: <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>


On Tue, 22 Dec 2026 18:05:04 +0100, Valerio Setti wrote:
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
> 
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
> ---
>  Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




