Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628369;
	b=csRGHbOAJaEYhNXbvHM0KW7AsCMmC0vcSHKES38NKuaLb9Ez0fGFQ4iUmbVo4fgvW56V
	 CljiVHD5GaZ3/XNINMtLs7D7gs3mvAa/c9/1J7iUjef+rHb9EQNP1Nctp+/BIB9lzsiNJ
	 espvqRMDGgUJZrywMOLr2Hecl5WK90z8efURdz7tbmPo0yP2/W/03DKHqhAkc3V6EaT5b
	 Muq3Ud7yf+V+EoJl52w5Cdp4uFv5V2FoQOcV9s9DXX6wRqBumYohObNCiV3hJ04bNZV6J
	 pc2zE65tkiDT518XmWNzcKTA6If1sz4I2qSzrxm80Mw2okWPPsV/Y+FyGFdbLbBQZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628369;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=VeCDSlWVofgVKg2r9deE5N2EqVrq00juynxvttR9VKU=;
	b=Gdl29KTg7dU5jKYToLmtyjV7GjpNXxTB++hQg25F+JoTWyIlyW8pys0sDDt87c16A2FZ
	 Mz20NPoDCpRCTGeGNRvj1vw7MwsvP178irkvcsbUgUQAku5FmzlT8tBUjIWgRTlloSRNn
	 1pQCX9V+x1OStVGrf+7gre0FkW6ufuWc0O9gU1BUmGE2ra4jyy4Bbl08ZOAjfryG0ZUmK
	 UDXGGsWVAq+tLj4DzSd0sIyhxI0HJm4nFpHvCtan9Micn56AEIBNfBedzK24bd6RWM0YT
	 H8Y7IaEuKmCJsNzzsfkuAxVKi2x4JCcR5GBglGlXKNp/nqKKdvaEk7bCGVeJ+Tsmhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMx9swWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E1C606A31F;
	Mon,  7 Dec 2026 07:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMx9swWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E81A1F00936;
	Mon,  7 Dec 2026 07:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628369;
	bh=VeCDSlWVofgVKg2r9deE5N2EqVrq00juynxvttR9VKU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jMx9swWPNvJZUczLTk8Pvoc/fkG9CHMkB4r25ZXQFjWCxNuyS+IyJyBedXU6PZNrA
	 t43Y1gLWzC/WEUXorcs8ZLIgyHElziL3mp2JPPg7toRs3mMisBlG3JEfIYyxF+HFPE
	 hU/kfkNX5hzZ6YXx3rpkUaEaujdhngKwz71U0V1h0k5qaVjAeqAsN+VUH3N6TdlvoR
	 /7Mi3guJSvju13qo5Hl1hZMDsvpu6bzYZvluJ3B4QuR5RWwFEh7HhX4HbuCCSDdWWm
	 fvH7NAX2U0K1DJ/v6z/+g9KiW9YM7m1Hod/kUM0JTq7n4yxeudD78ZPcG8U09MIk59
	 LN30wZsOUCp8Q==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the
 SDM630's controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
In-Reply-To: <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com>
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
 <20261203-sdm630-slimbus-v1-1-deea19192b3e@gmail.com>
Date: Mon, 07 Dec 2026 08:26:05 +0100
Message-Id: <179662836550.586375.6380650501100407104.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 23:01 -0300, Fabricio Akio wrote:
> The SLIMbus controller of the SDM630 reports version 2.0.0 in its
> version register. Add a compatible for it, with v2.1.0, the nearest
> version the binding has, as the fallback.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>  Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
> index 27a92b79c724..4dd479bd762d 100644
> --- a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
> +++ b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
> @@ -18,9 +18,13 @@ description:
>  
>  properties:
>    compatible:
> -    enum:
> -      - qcom,slim-ngd-v1.5.0        # for MSM8996
> -      - qcom,slim-ngd-v2.1.0        # for SDM845
> +    oneOf:
> +      - enum:
> +          - qcom,slim-ngd-v1.5.0        # for MSM8996
> +          - qcom,slim-ngd-v2.1.0        # for SDM845
> +      - items:
> +          - const: qcom,slim-ngd-v2.0.0 # for SDM630

Not really needed. We do not document each version. Optionally we could
switch to SoC based compatibles.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
