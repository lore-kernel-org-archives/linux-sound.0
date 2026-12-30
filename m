Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627066;
	b=rusW0AYzZadhczxv0yuNjS+SLJ4oR3E0vsxvMIb2bW7Xa2/jNZx8O5ZQ2/ZiqwiKKAl/
	 sNd2LUS5knbQUu/jIdKUVqZyaQSz0h5G+iZKUwnWgsCU1I2hiRrD94Fio/AWZI7VcFr3X
	 Ki2kTNYQtm+R/SWagO3M6t7SAHO8vxWB/0SN2J1rd/dzdZiCCMElqOKmfyEReov18YSn3
	 UQaOK/1H41ocG1mDnUuHc2fHTAgAL6fS3csnrKsyefW83uQB3Sqzacf26xeubCIUElWBK
	 RUYJIV3XWwQiulQC3ZStoPlwGGdSjfqhf6/BXrYsccZgoHaOZkuXe4ekEv7JPNPQqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627066;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bOjnC9ph1oauyxQ39UnbOOsibSEAjmHBQsgZOa1iR9A=;
	b=JAxba3+t2sVWr+oelaRkb8CW3OEFdKUG5MgHkHrAL0qJdiWz32Vo3FZLr+mBuIaapTLw
	 RHRaqz6ilO80CYHMBTnmxyF3MOQkLXToeWtW+STINmkEK8Ups22f6mFBijhkRLuKTxqoc
	 hrGkLIlAzr04YpAYSoV+sxiPryJO0SbCbvtGqY4eC1vgiIPzylPJ/9y7BvwIAWNFBnRFW
	 1/ss5sK1D2ODIOyMzH6vN+YpplHD1w9nztaG3VhljPVYZ50q7D9fXH0e+VfhkhDNofcW7
	 gD/syDNcQYRg3HbmwdO9zk4TRiABFeou9M+T+g3jW8x2OYAQCaBoFzw5+sJSs5LcGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPmOSN81;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319B0606A31F;
	Wed, 30 Dec 2026 10:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPmOSN81
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3DC1F000D9;
	Wed, 30 Dec 2026 10:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627065;
	bh=bOjnC9ph1oauyxQ39UnbOOsibSEAjmHBQsgZOa1iR9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KPmOSN81xVb+3Xf13M/4YblNMI+lTu0XFFIksJkUN00twX/G95FMCrKaHIBINJwQb
	 EArPRFSm1GhQznrz0tyGHlnggJlq3V8MSpq+kjAUhLkisEABB4vCq6LrgeFMuIyZ+v
	 LrHDgHufjwGW6rt+vExWUONtjcdZ/1i3N7McoOZkY8Nr1rgI4H41IMY01/kSu5FVh9
	 DHJ3WvWuv7edohWDI2Fyc3I9kEzENTN63zKSfS8RdJBmrjNDNEiuIUokcLzfsZo/T/
	 tEu1gRJKrEliVu8yLLmEdY8C40Aqjc5pTst9uI7BIOqGPWYHQFfy4VHhFj3tGhTN6L
	 ud+68GFY4Px+Q==
Date: Wed, 30 Dec 2026 11:37:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
	Kevin Hilman <khilman@baylibre.com>, Mark Brown <broonie@kernel.org>, 
	Jiebing Chen <jiebing.chen@amlogic.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7
 SPDIF output
Message-ID: <20261230-nocturnal-adder-of-shopping-fcd969@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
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
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>


On Tue, 29 Dec 2026 12:46:51 +0100, Carlo Caione wrote:
> The S7 SPDIF output enables its channels in a different field than the
> AXG one. With the AXG settings it outputs silence, so it can't use the
> AXG compatible, not even as a fallback.
> 
> Add a compatible for it. Like on G12A and SM1, it takes a reset.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>  Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




