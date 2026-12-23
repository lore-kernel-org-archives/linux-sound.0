Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020509;
	b=cptX3NtOlnNK0fpObieQhtYJqI1A2zKTHwZWN6NI14MlV7tmH5IWNyFvYn6qSJNaQ6nL
	 xftUuELyaJ1q5xuoD+dPnEPvLDlfzlofClWQnyCAc93/XpyJK/JvWyQNIr4EHcGt+RXqX
	 aha30p1u43Bo1/9X1Q13Hl89vsSxSHNgNEr1TcMPfoRP66LK9yP4fxb/x886YwLy6rD1Z
	 r6ApVz+PioYYM4UelTuBekTmj+KzfXjnb2TDettvTzsL8q8Cd5lMoDGMQ6UE87yLeD/t1
	 Nq6AmQX4hL4UZHC8zq2yBsJp9hkbIJD30ULTUMA+0J0lMDa/jNJ7IB2ge5Xvy6bcbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020509;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hpzs1KVYqmGDc7SumWmP6vnt3+k/Ul2+pgLsVNgKzbU=;
	b=4Tu5tdMT8Lai1h2XAPNHu8ikOmsdF9G729mo+d+JIFK0NcHG8j/W/a4spzrUpaToIPVC
	 /ex1FMa1t3YjuCsGOna+crXns6abkHX+d4sJO0YhEB8bSPHKp6FHemZLZ3Op/1uwgbb1N
	 QgG+5UBHw4/n/tjLbTKr0wRwlFjbEog4d3lYd7Y0c8oYh+gQ8BrHuXdPD+5TAJlm4wrde
	 MyLx9u0yxzkxwN15G9UCAnO4rqPnRUhVxczdBC9T5ghh/Kvb7LrQBVVOY+xAxarlhc3gN
	 DIIYTlS3IrTtluNdr6xEuBnJdG5lOeHPyrDwe5IqtlQwY9ndMD5cDXj9zf+x3tGa5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1Pfeuwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84EB606A31A;
	Wed, 23 Dec 2026 10:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1Pfeuwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1301F000D9;
	Wed, 23 Dec 2026 10:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020509;
	bh=Hpzs1KVYqmGDc7SumWmP6vnt3+k/Ul2+pgLsVNgKzbU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P1PfeuwohhHxRtt4KOvmLhqs6KJNMjo8/mfOlD+trWctNW4ArfIXKlcrhpkf7lQTR
	 KsCKSWU2XQYrBOaEr+tksM/r51GpPSQB23SNw47jTDXxFXxVB6hBlvbvzYTTAkMSEx
	 SMyQMnhhvD5iRPksdHXmQW7llaAE9MPhLk2hZqiNt7kxRf7udUsV0i+WTiU4N4nkJJ
	 B9s0eeQjbXWoNiciYV+1Z0VAvD5uIQzTMya7JyiYWx3vZEAEy9BqHc3ig+V6L+og9h
	 GijshleTqG+Jx8uLw8JUAXb0/MdwS/W1k+tBMbL0D2AsIiFpp27nGdpvMW3LPVKXEw
	 GidLHz7i23/RA==
Date: Wed, 23 Dec 2026 11:08:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Abel Vesa <abelvesa@kernel.org>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] ASoC: dt-bindings: qcom,sm8250: Add
 shikra-iqs-lt9611uxd-evk sound card
Message-ID: <20261223-imposing-uakari-of-pleasure-ea4eca@quoll>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
 <20261222122256.2708126-2-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261222122256.2708126-2-karthik.s@oss.qualcomm.com>

On Tue, Dec 22, 2026 at 05:52:52PM +0530, Karthik S wrote:
> Add the shikra-iqs-lt9611uxd-evk sound card compatible so DT can
> describe board-specific audio topology. This Shikra EVK variant does
> not use the MAX98091 codec as the base shikra-iqs does; instead it uses
> the LT9611UXD HDMI bridge as an I2S audio codec. Describing these
> variants explicitly in DT allows the machine driver to select the
> correct DAPM routes, controls, and clocking behavior for each board.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> index 26a7292c87fb..7a6f3a1a75f4 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> @@ -58,6 +58,7 @@ properties:
>            - qcom,sdm845-sndcard
>            - qcom,shikra-cqm-sndcard
>            - qcom,shikra-cqs-sndcard
> +          - qcom,shikra-iqs-lt9611uxd-sndcard

Your commit msg said EVK, not IQS? I miss the difference against
standard iqs.

>            - qcom,shikra-iqs-sndcard

Best regards,
Krzysztof

