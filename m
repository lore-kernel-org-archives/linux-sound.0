Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399608;
	b=Q7tkhpApJwh1qEtBwzilIaversaYI3hk0WT9dmalPfy5EFPEPFMwC+87o+SE+c9dPGE/
	 jsC54G8umtW1brBV61o8zOYtydWHqc7BuESNrKoPFZpk5rkgSEwZEl/rR7mkFtgFrId29
	 MYLhc/JyAqD6Iu9TrO2j5amMfYxpO0oLSBfT3v1ek0p7OQhH/6z7+2di895lPD9YzEP/7
	 dyk/abOn27pchpOQ4OZURr6hOoxoHndfhJdKUdyXXtn6lO+534ub/fZWGbbOKJWtF8uvo
	 ivh9Vheo3hhzEHZMMws46ybtsePWUU4FvSiQ4/pg3/BAG8Jiw57IrI3hkxt1+DYJoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jEshvRp6EQwuEBaeT5Oajyx9wNgztr7Z8KLz4C48gAA=;
	b=AMveiJCHmi5nZjckYzeVZ4QVad03NtB+N5nGSEnCs29Xu1zbz4HElTL1R5qPQkRSFM+j
	 X2l72qzuRtLHi3U70D2n2MZcnpkRW44oZEyBj0IcOVUJ95xcIGKJ1ytt0AbMOj476gjbr
	 v3FsCxP5FiJ+6Hp4jYwnl/N+xk7s7Lk1NVViEYZWMx+ekQOW/ZCf8RrfCktdsKrOGHxyM
	 kEn+JmJ/tEzKe6JdMwE2YR/xvngYXJrqwsHYs/kFm/xaxuizq0gFZLaAZJ/nycfliaTti
	 l2cCBA4+jtnVlqf3htjOHYEA1a1ZVuTtpHGSZU6GmJkn+HX0XteDwfJ8jfI0sE8D1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ROm41zX8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFA6606A6AC
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFA6606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ROm41zX8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so7811015e9.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399606; x=1797004406; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEshvRp6EQwuEBaeT5Oajyx9wNgztr7Z8KLz4C48gAA=;
        b=ROm41zX8TZYuxnrsBo0JSNtcD764+/tynEmSIyp56aeDmbQqvePE/N+/CmP4vEv6YX
         OsG8x3Hy82ivTPC9Ov9FBEYczcoMHktEgoB7We6+pppTQx3V6YDUK8AFCicPbaHZB41t
         94XMzi8tjuV+kQaL1XgfV47/7/rh3YYjDIfuH2tKM8ZZ9w/HO8des/nNXZXf6DA8TaJ2
         Na29CkWAFcyPwCPVlnVeaAcohr/uKbG+VgznI2bzqBQcxdkKeKPWa2pwtu5Njg2I91ES
         AOpW3kWmE5QNqoQW5izoudjK5tRuprdfeZY6j2D6o2RCDgEYuQJLe0HJWIlBV8dRVbCc
         1chw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399606; x=1797004406;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEshvRp6EQwuEBaeT5Oajyx9wNgztr7Z8KLz4C48gAA=;
        b=ZMsrjuRTFZeuzCTFY2iRUUsI9VhxW/GWI/jfYGuxxpiv8BQ3+6Y+ouEWXKXhyHMrKr
         dw0jWgZMTPm2wIGtcl+dZMCSt35g43YbgV5/ytyr9zu/LkNREkjhTv2vJUqcGnaKj6yX
         Tv+51s1nKl726iW79I4DFZND5t3PEawXromrDxTsxrOS9JNI1uqTDK8PiXUmJNvEmrSx
         ZlXRmez1opvSLYQ/GGYECy7OCqjQ9tzrfprP0ovhkfserXDIooXSoDiJl0pvNlgjHWvC
         sysoxrnuq3+g5mcAOaZVTClIg2Nlpp+6dJyHVTpRhpqAcAbITWHwbUvM9X7Qgm3rUnAe
         iw/A==
X-Gm-Message-State: APuU4Z8U70MPcWZmyMnwx5LSUvXsetAQ+dqhvit48iGh/Y4oxTb7DD0p
	X8LoAeWP62Udr5CagZRH9r6XyYZBLPWW9EJCVeItsv/PPgNiJBwlYTHDHRVhpLU9j38=
X-Gm-Gg: AZFdTZcMB0tIsmkc9ugjl9wwHpRzYggh7L3jAc6J0HMMRRwZ3jWWs8E481PRL/UA9Ic
	+fIsPcd2k17PzGY4CVxoyLrO+fyB5lIVjh5YlbcZAfMQCM7KwglyA7Jw7675+XFabnAKlq93KhD
	9fdEyex45IC3Xm8aMhBIlJ5IYz45SSx8c/ou8+sbhRmh5bcaYm6sW5uuh8r/2nSKrVUJYtcE1if
	rPivJ2/Gx039zWOFEJ4Fbl1HiqkczwenmqZVsIeZeOVIn/ERsBAV8ip0FRnBhwD8Jd7zKMPeveG
	cSW6Q4xWewXJ+NyyfpFr5BK00EJVSSgzYDbtu/CUAz2cvYCiD3jcL4OpZyWXeRPU3Cnu/tEq6Vh
	+r0DFG9gYH2Ie4zKmZ1fLpeInikRlseLDsL9rUJtX3E0wMdOY7n/XZAuYVZVr7tL4rSWWpIVNY6
	NRxb2GpmabgIPgNW9kAI+Tme57dIKTctgiqhCGglzagfmekIysAG49EMe26T0Ltb+wGbpb011cV
	uukxKpfDfeUDXsnrTpY+xbijQe4Z/nKsSbJ5wfCunwvUwqr+taOfSnFtflwU0f+BVhcdZjD/4DI
	hmbnuJll8HiZgNi0m6IZSMdafcjVW1jYVjMQyBmGulH0JApIWA==
X-Received: by 2002:a05:600c:8b67:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bbeb8dc36emr45735555e9.16.1796399606287;
        Fri, 04 Dec 2026 07:53:26 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:12 +0100
Subject: [PATCH v3 04/19] ASoC: dt-bindings: qcom,lpass: add WSA RX and TX
 channels ids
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
Message-Id: <20261204-topic-sm8650-el2-v3-4-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1351;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=U0xnVaTD+NxJ/4onIkygCXvd04rvm56pAq7Ug8esB6I=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHrvqyplBRB/paNq4eteCMOSFetBigSDWvDCjPs
 7Ufo32iJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6wAKCRB33NvayMhJ0cyZD/
 4zBbmOvyPHXKAlNfDo6Cx2PYvNMSVQm/+A/yyOrAAzcjY9PRCXxKehe+byWRFv+VScTNZ824JnvCLn
 qODtcaEXFomBI51Rq2TvBaTrgKQjG+CfpHv65yFOCQbCnayN4R+v6J0ddZPTUYzMNedpc3JijzkdXr
 0Rku1ArinlYWwf+USV96iFREG6AsnVeA84tkc0iicA8fMKDmArSf1SF75tQDrGIYVhjnNWMIdyTZKN
 gTHX1ia+PGF8z7qREZExvD7TwD1+CPBhwCC9iJfJUu03Msf5uAKdKJmmWrTfx0CDBMK7KumSJ/CTaN
 0kyt7tlwa/+TmArJrzCw0jQjvcYxpCIOvNPzYabkNerLv9TVsnisF0IxyQY2AgSTTGoFsxCseu0GdI
 OgbpORFFMzFlMG2R9liyGAa7hA20zrjNQQNfJjgZu9RulnwP+1JoBe/YisZj+3Gu76awywLHM0FSZG
 ZBASkyrisZ6o9fIHgeDLh0sVmjQyEN+ajji4Yi3vwGB13QYZty+OIDjb2c2IwnNmpVs0I5eDID8eLK
 IF2yBSNhromA4zGf8yfZ29LHF5x1CAgveE5OLM+HLkwTCAraRen88PuUIoXnqwrdj9yapfRbRgM7qA
 7kPBZqMVlZfHwHcdpsd1B7voFLgjAGEzLOb6024esK/Zb2xbGm0AKA3BcKQA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the bindings to connect to the Qualcomm WSA interfaces.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/dt-bindings/sound/qcom,lpass.h | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,lpass.h b/include/dt-bindings/sound/qcom,lpass.h
index 22f5e1fcc8a6..5d8db5195dad 100644
--- a/include/dt-bindings/sound/qcom,lpass.h
+++ b/include/dt-bindings/sound/qcom,lpass.h
@@ -44,6 +44,27 @@
 #define MI2S_SENARY	34
 #define MI2S_SEPTENARY	35
 
+#define LPASS_CDC_DMA_WSA_RX0 36
+#define LPASS_CDC_DMA_WSA_RX1 37
+#define LPASS_CDC_DMA_WSA_RX2 38
+#define LPASS_CDC_DMA_WSA_RX3 39
+#define LPASS_CDC_DMA_WSA_RX4 40
+#define LPASS_CDC_DMA_WSA_RX5 41
+#define LPASS_CDC_DMA_WSA_RX6 42
+#define LPASS_CDC_DMA_WSA_RX7 43
+#define LPASS_CDC_DMA_WSA_RX8 44
+#define LPASS_CDC_DMA_WSA_RX9 45
+
+#define LPASS_CDC_DMA_WSA_TX0 46
+#define LPASS_CDC_DMA_WSA_TX1 47
+#define LPASS_CDC_DMA_WSA_TX2 48
+#define LPASS_CDC_DMA_WSA_TX3 49
+#define LPASS_CDC_DMA_WSA_TX4 50
+#define LPASS_CDC_DMA_WSA_TX5 51
+#define LPASS_CDC_DMA_WSA_TX6 52
+#define LPASS_CDC_DMA_WSA_TX7 53
+#define LPASS_CDC_DMA_WSA_TX8 54
+
 #define LPASS_MCLK0	0
 
 #endif /* __DT_QCOM_LPASS_H */

-- 
2.34.1

