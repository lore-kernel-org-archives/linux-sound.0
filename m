Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499303;
	b=flPuIsdc9kK80cBMMqKvsGjX79aurpFOI5D7sgFySIemyjkML7VG3LjINq+wd9waHw8u
	 7Fc9PE8k5s1lHF2fci/FmOXrbvEnx1C7qFPmkqNxGMU+igBX8CE2STsiD+9AhBiWAMzzu
	 NJeLU3sn5cw5QenqLKH30gXfSrt0w+xGpGFCs69P+ItFRu6l+wJ5LegZXcDSbpGe0sKgh
	 IncZi4IMf64n6ohrNz42Rgpi8682SK2Arj294Z2swKYJq9b8IroQmBpReeXNp0qlr82Tu
	 k1tf8DOt31E4Af+WiDT1VIaW6Q+zqaTdaDWC+ed3ouVlAfah5JvZky57Up4xsugLq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
	b=kd56ubc3rQYWIMZ1XE3UANU8tPqFuZTUOMl2d/WSXbNLzaqxphJFkiCfS/5SWXRlF6Gf
	 g3SzJEZsCENdztaP8jGZf3Q0hAlCDVWCj/216hV7bRrtZ34RiRoaCSOJJIS18BJv8bL7i
	 lGF4kOSoRzr+39hhwAHaSzKq6mHFRHZxG410v8V4jy4QrtDnPz8UaC5vkW5R9iFUANX1q
	 gJay7QDjGFnyCvxhQdroUCwV4U7wDJTfE8qFHjJD9c4Ee05KkvxNHIp5jtbFnCFwKFqwO
	 S48+RFaHRjcaH/u+aQ9XzsVZg4wBU/BgP0fFCtdTxdwHxzTNGj8h+6JLOglXYvhy6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="TBLhJ/kS";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E3606A33B
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172E3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TBLhJ/kS
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55abbe80d3so89857166b.3
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499301; x=1798104101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=TBLhJ/kS/fVFWkVL9EuGyULvq395D7QcQubtCS/PoIUbL4Yt45Lr6fGDsFbfG0xg6p
         GWtwP7LbaTjBcqIRMtnnCVUqbL2yL0FwomKKyHmpGxS+xrhqjSpm1RXpOs27a558VJEt
         z37vsPyIL9SUCF9fAMrLFXVOIKE4M4r2YmCxoqSCjlq+aAcCH4W2pCwflUMh735eJQ+U
         nj6E4qkBLyK4QT42sud7QEiNL7VKDFfwJI+xKJ6oylwb9H1AKxpd/QfI2p64K2br7F9f
         b7tAc4aTD7kPD1gsp9S8U2CmX2T0fth+kIaJ9PKGmIoLev6wmT73uUSDJSJJFuPpfPNS
         heFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499301; x=1798104101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=l2PNu1eo4kHZifHRsCgBdOKugyaiHIg7b3K6mWHK4UYKp3RrGn4WRnBm9AbTu7J3L2
         4deKFfLg2RQypZz8PXXhKrGn29Js0TJdZvsYblTQz6cSn89zWTqw6mTBgZNmx5OXhZ/M
         bMLFeK4qz48PIwZGAiL3kI5Gk1WjPWlHNXeNlm/PCPWqZdttNIby7Vyp9UDKL6Y/81P9
         tCna+XQOi/P1NEdQlDKUavJX7eRoXfKLuGQXJmb0UL1rQAiGfedAYxidl1RY8XchWmnl
         OPqTmK6pLSGybJsBMa0OOnHbxkjYRrnHHLfEdUxteMAN+bKvpzOXbJCA5WLfipr6ntt9
         ueYA==
X-Gm-Message-State: AB4q+uEo0OnZrQcJZtQC74qW4hdvWAi/vSvxB+5AkOEpehY8200baFt6
	9wT7d1hNDpvE56fjEB39W2CZslPCyPBibdSs/pE0sm+56HfO70WKelABcrRzTYq69U4=
X-Gm-Gg: AZFdTZckp2Hd+pbRxiFfN/PHfl5RthPefqJyaubUNDAs/zYufErmd12GUz+zq2r8C88
	0x3k+IbqYUGwJbl4rMVaFU97vm+rSkSyH9wll1CKHpxocreYPWEZbyGNpUTq0JL5CUS8rgOLwPZ
	j5QunJpjoO9bpzvdbny3KeNGCjYUo4Vpr9PxtQTyZtGU/jYNx1T7dQEuOhkHVxH04VbX6CA4O7V
	xKKnHdmyY9jw1QRFoyf09pQcjfxZth5coIzy23OxqEw3w9xgT9FSiL7SbMLT4PSdMNZI2lEozsJ
	aw7A2/yUimoK206IGZfHLkKzX03iSbcj6OXH46J/7MOJzYXzSZbNS14PCdmR41jPzuoBZEKsBqa
	8/Hc7zEMv/VvClU1abrYbez9hjzvNlPrHCpfW5gIDTtjDAAX8gvbgJmWr48TXc01pkPLDkxQAdW
	sLt0EJd6zOvY7sqs/V5G5cE6mh2402RRb1VzhQMzTlOfyHs7gacvvIOuhS9MzAh9SdMN5wYQylO
	MLeHQDODapd5YH9mVGy+9gShAv1hPsBsULfCCTCo+vGk8DUGaaho0eKemaYpujXYrcNCPwxG+Wd
	WsJaVxPNqE7l7PvfkibnxiSFvXy55fSYbtdPiYyn2Gw9I6+zPDhj9X4B7WdN4cBjOLpLUWk=
X-Received: by 2002:a17:906:c102:b0:c55:6817:dd2f with SMTP id a640c23a62f3a-c56a359fa7dmr81898766b.17.1797499301308;
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:30 +0100
Subject: [PATCH v2 06/15] ASoC: dt-bindings: qcom,lpass-tx-macro: restore
 the sc7280 clocks constraint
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-6-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1314;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=HtYtDg7TTIL2VicHu6/eMH0F1AuBMuY3yfH91FZFL/k=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6maMYxRFjlEryehrNrdwqV1sPcROiUuW6y17HSE
 5hf33MqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmgAKCRB33NvayMhJ0Vh9D/
 4x+MOR3Jv9KjQvtJkoRTkQfCcZN2f04K5z/JS742SBwydRbjMCkI4iyqoMr90hJOX/aLzL4vTvl9Sp
 LDwOnPsSltKkDJ3j2eSu3C33qXZFvm5Q8y+b8esHQO49g329U9AaCbdwuzY6c1k+rfc90dZ/TRq5Y2
 4hjS5sD16MYC0g/9ead55FRnySjr6Pmnyag2n/OaAiddLbex/b0wzlWbrs8o1n5y+IKCfhsLzC6K9b
 iP0x3gf458IiYrZdjdFw6Mun8+k46tH12yKMMhhP5+l6ZSc1lJLBY+tHd+lc4QHw9feQ4bPY7nn4gB
 X9FMyx0CZ3CGCLIqClFXdRNtNLlJynYHuVMihBGT3DSpNaIv5rT/oKry45/nL7D5U2epRv1ABxTDcU
 G8gPfJHF5Z4OBTYywcs6d0kXEI/9RWsf0t5scU7Smscnasj+Mo9W8GpCDorHIPfoaAROg8NkkLnTHm
 yRPI3rfD6kgeVI84zau2ZpgsyLioGSzcYrnpInOosI6sSC4yEPLaUogvkWXPn61dy39+WCnYxJTU87
 3KHm1DWOrCaTN7k6oEZU/xCngYBldgNnSkTKEySd287I+8FbXEyQGp/uOpS0IqxHCLi7uQjmVBMvq8
 ZAZpcd/oBwuKfDwfpeZ3EggzSiCouQS11yQzpvFky4W8FT4RVxFWRS4RZ30g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The top-level clocks minItems was lowered to 2 for the ADSP bypass
platforms, but the qcom,sc7280-lpass-tx-macro branch has no clocks
constraint and inherits the relaxed top-level one, while it requires at
least the mclk, npl and fsgen clocks.

Restore the previous 3 to 5 clocks constraint for sc7280.

Fixes: b0f98a56506f ("ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250176@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 666741e5869e..f399173f4164 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -83,6 +83,9 @@ allOf:
             - qcom,sc7280-lpass-tx-macro
     then:
       properties:
+        clocks:
+          minItems: 3
+          maxItems: 5
         clock-names:
           oneOf:
             - items:   # for ADSP based platforms

-- 
2.34.1

