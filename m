Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616846;
	b=ZSJ9X/hpR4Za9ow7oy08dl55wedVCGCjaXXI18dnjuOwC8efhM3D2B7orOSBdead/ZCu
	 jpWJKpwskNuf/hbezBBGDIjyaPlGH7VlXXlYu+WwNO0EGiKBKtNIsUmtV2ZOMBWyRHNvz
	 +kQTO5SiL5mZBjZUlmXw8bG0vVkNujuRoMOCXDT5ctdY5X8Ogt0TCwjEvoF+9mtcYKmX7
	 ZSRXpUcFITHd1VSSeD48141M9XSH7aatJMHzBjkpM9Zk6NXnwDVVk4d+1Nq77S4EZMe0l
	 ldXmokXDjiRwbXq37kTa3gN6UyTULp5A6K/IwHMm0xiR8cYQlU4kpY7ZQvmzYbZqK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=saoBIN9bP0S7onw3IaWMtIn+sOu/JrdE8EVuUQpah+M=;
	b=YXn35qECBKs37OFZlDtCvIB9zESW66bmsBMft8jgAGimBk5ycJIogs24PAk6gXhWssnn
	 O6iNjGzEJijCe5nOytIWKYwvXaWckQ2I7TE6hTRtlX/xLazEgihs1L382DmbYyY5TQOzn
	 j8polGWu3fjoj+f6JRDAJc0f4NWmISOrCCbaRsEGr4uonNpf3D2RcXZZBPaX1LvD6k2Wy
	 zo5p/1sumxsFd2R5rAud+A6MHmzEI0OiCpcMyFDv0JD3Q/ZapYCueRqi0esXKGzOIzqWw
	 Wkb70piq+DqfY2MZ7gKegdRYQ+o+evnboiy2hPQHnys7LuxK9SDf4eKlxxcWAFW8jgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbG7VcHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4314F606A31D;
	Mon,  7 Dec 2026 04:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbG7VcHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671301F00936;
	Mon,  7 Dec 2026 04:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616846;
	bh=saoBIN9bP0S7onw3IaWMtIn+sOu/JrdE8EVuUQpah+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CbG7VcHvPY55+zaUdLiT0893sQXe0zW6y67cBkG9hxhHLRZRuBUqqBLZG/LuB6RVT
	 ELGZiEaJB3Q1/eumitP3VIqXw2h045EsIq5lZZu34oPhAUb9taSfOEEDcnfJfS1Cdp
	 xzlJankJqKZyvpCJMA8Zht70NqJv68ZTibPsLRSfqbY49H1F8W809e0hbkrd1VjeHp
	 EwLUaZbB091HcaFIZqApt9jWwg1XKA3acsEN7wOOfIP4E7eg50Z+0MrSc/h/6faY0r
	 /vfDbOuoeMd1CtZvfjpuRarrawhzY1s7Gfsn05UHAd68b5a2AuhpdcvtRyCiWn8IJY
	 QspjpgLgejhUw==
Date: Mon, 7 Dec 2026 05:14:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, alsa-devel@alsa-project.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one
 sound DAI cell
Message-ID: <20261207-humongous-devout-caracara-aca7bd@quoll>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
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
In-Reply-To: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>

On Fri, Dec 04, 2026 at 11:30:41AM +0000, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> The codec now has a VI sense capture DAI next to the playback DAI, so
> boards which wire up speaker protection need to address them separately.
> Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
> boards which only use playback.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

