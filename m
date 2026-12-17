Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499311;
	b=t+1puBoXvDjP2t4OSDZF3jcJI/xbBA6h1+YoaflpW1177P8WXsKFRK8u41KBPzvNfK0c
	 NzvoIuxqLHGd+UgYI2DpMWOYvE6tsbITScOnIfJcF/Naqb7fhTKR/xbK5mi/goc+m3FyP
	 fBvCCMFPkaRbtYAb2Knxmp3TIPG3mgaXCmD+8OuX19MzPaXvoA+YZJD7G/fMCgBqvSdZ+
	 SjinpW6pTkn6YK3ho0hTdVmI1UkN4BWr5I7JAbxg2iyAjtOtbrPN7QeqabTKReeT/ZLiT
	 +HiJz6yn91J+yYydNt15wp52Twvh+Y+0mIJOwSmOLORwQRd9z0qmoh1r1U6NJ+0Odsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
	b=yJAOM4F38vS35bsZ73IwPRdoe7mkWa5seP20RvH7yi2ruBSpL5C2uxt2QCcmna5UVXFw
	 W3NPgiBtV5fO7HhPuG7P0FpivFO+0Ft2rwmVtnjucKvHfiHYhp1amUwp+FB0XGtjKR/Qh
	 jQSHsRzKIuhujpe7fW5Z5qLofEgTDj6uxemAC1aGnVbCi/cwqqJu2MXOEEaVZHK33912d
	 RDJKWBrDqYb4hcvJo9XRmSUuoI4leuucL/c49jIwxsC9TM8DXYNzONlwTfp8JzFFGdbVN
	 j8NvJXEItNUgQF/sJMqa5FdelsU00AzFbxCIfVpAjsC0zgYxVn09Unh8Qf4CNsNPwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C09606A695
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C09606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso276306f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499310; x=1798104110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=dg5JSqfgu+mvZrcuBV3q+gw6nhKzbdgnksohkltPJWoC6nOK6hDTkBcZ36zXCqH7tq
         1dtcKgzyTRmM8MojecClcsa4wbZJFN+GXmM2dQShyVKpaaVbbOs99jPkGlMLqms7/E+J
         +glGSQOhDqa/VXiSMbxn38PBBrf/C3sL8nLXFSgIKCrfdz+09Om7JsFZR8xcXy76aNZW
         mJoPSKnS7gaWi1QHFz+9mz9iWsqXhyDxNQufYLtGPyXYMNCDl+wuptmSft2Rd8io4meU
         LC2h30FeM94tTtkAP5rJJytd24RhjcRU/fxN4s+NyNIAg8RhQf7MuMC8iCQKVsNkxu52
         P2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499310; x=1798104110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=Zwag8Yq9jKqTJ46/NqgJLjGY1LFedfrDmQyZuVWBwVlYzoXgfdccHsdqtVUneyRqnv
         9bwli0MDf1HOfRankySeM1Xk0DCnNE+OYKqYikkX6xKI+8L4cY+ln9NNd9lOXNqvWHry
         8YFkcVkdFrsJHRojAwbHeUetP5YNKEsLCNfcUSAfNCmLOKLXE8294uGVg5F4RJgZqZDC
         HroAjHbkM4Sh2ZSPNzXQOPRkBN83HFQlHRegmEx6/+l43wVzJBAjG6LlZMtijkqD589N
         WFObsaDK/kWPRxtj26qxfICwNOvB1HNTSWTYwBZetSuBZ0cFK3GpW6W5//9OIsxNp4LY
         Z4zQ==
X-Gm-Message-State: AB4q+uFNQ/6lcvXjddw6z9gzkAHKbwz3tplUwUoJdQ4ZYhL8QhO8uNqN
	PhUY3ht8b+FO04Hhl20d1I7JuhyoFb3rRPqdwgSiPPTvugY8JhzzWBGTNYyc4k3EnTI=
X-Gm-Gg: AZFdTZftiNxetSMjLH9PrZ47u1e8HKm16JhPYckF4CPiMadebJcIheVdF0Lbylyl2W6
	ko+/FGoAk3477aqY95oln17AdJSgr5wRr8GKa8O++ECVCvzG2UC7eWz2Hlwnw0zhFV+FO723wLj
	w12KSroeqFMvTu/zm4dYe44D+BDATFi8xQTKU6APpk9cgga7Ex5cQ1WPFvqlqvbrTwfd5S4jjyr
	zuYNkj5zrSCXSQygKxHxf+FkJlwgUBq1iLHiscm+9FEsNDLo60+JDwmarnh/38LafQvlWylr8n6
	EmRryMqQdqGjDhJmWVBt1c9UjsGMVYpFBqJXeAUIWiGf4Hev/pjXmmFpRYNbrf4m0sMdmKNeTon
	cy9bXnMlyQu+8p3Sm8yRJDabZwFOsxVADcLmvr7MK8RoWj+3pJCzjl7YsEDHE/ZaOXCX+MGYXME
	DzgPyOHBEfvc+4ZC4a67HWq1kmk3BAPxDPIN/OPmgeDiK05NT6hcAuE4HGo5tAVDI7Fnib/EroN
	gUsVz3ZngvG72yDVttwu2Edl16RFcVuIPeC8MD9D1X7domq9kh5ELqk46TuTNtVKcvCyvzkAqma
	sChTd1GkVGSvObFjp0jUMJYNtBpbK2ozHkrb3rYv3fYpB1Ki1829TraQE1VS4VD4rkJ8ZRdVqXb
	soC396iLjCO/gQs7n
X-Received: by 2002:a05:6000:420d:b0:4a9:dcdb:2e23 with SMTP id ffacd0b85a97d-4ec1edd0482mr2389859f8f.56.1797499309640;
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:39 +0100
Subject: [PATCH v2 15/15] ASoC: qcom: lpass-cpu: register the platform
 before the cpu dais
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-15-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=XMi3cDgeT65dkZRUAP9ao8ctC+WiCpfm1bKEBEKcjLQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6meyrBXdJSzJ/2YIRwJFdqUFXk5FYqkYWOPMSzY
 n6aPFR+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpngAKCRB33NvayMhJ0aFCD/
 0ZCImbwb5B9RltyMyxD5S9nAIbjqq5d1Jg1W7qYpMOeUJYvwlvXyizeB1p9d6HtE518fP5MUyODwtF
 VMt2fISDAO/z5/UrnsVbaRQNeDB9Vzc4GrZAemml0VVoQt3WYdqM/PS1M4hpoe7LFumSPk4nedlTax
 WcFDC6dWUI0KoNBOwkA/ohjS6twcIgFP2BD84hBcjbnx/6/g7Qo7FhGv4UaHxFHb30OqamWkNx/Rag
 MtH+oJ+lXeFilPn0Lev6yQ4sv4mZ4K3shwt9IJKSbbWzrirAfdlyHwoa3LQvOBNKu25YBeIt1AWKnj
 1Jd9lEglGJMhwcY8sBZeEHPsaRSCWDspsL1Oe8ffTOqQX5AAC3Qm4DDTv+FNlcOQ2mGLwfBMHWzhwY
 yUSEXfw593+V7Hl//WSpBS/7lHafRrenW627aHmcWs8lZNhTXYUJ9Xz5tEG49UIXdFiRBvAW57uFPp
 4Onr3XZtE2HSgyUeFYEG5iu2AMyvwsk1+74p1vBLIjG9XaofMY40U9NciVjJxAucgUYHZqwJmpqIwM
 edU6WNlXlYeg3B+LBp1kJM+t1o+FlCRrT/92OCp5EoVQfboQzDa9xivneGtEqADDLed5hzcFcSwVIP
 cS/0mIpnbcHLiUAx43R9dfmELMoYd9ZXxifzua0Knp8DL5tCo361oFR5tjTg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPM buffers offsets used by the cpu dais ops to select the codec_mem
clock are allocated in asoc_qcom_lpass_platform_register(), but the cpu
dais component is registered before, so a card can bind and call the cpu
dais ops before the offsets are allocated.

Register the platform component first so the offsets are always valid
when the cpu dais become available.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 6d3e26b09dd4..0284f22f62f9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1529,6 +1529,13 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			return ret;
 		}
 	}
+
+	ret = asoc_qcom_lpass_platform_register(pdev);
+	if (ret) {
+		dev_err(dev, "error registering platform driver: %d\n", ret);
+		goto err;
+	}
+
 	ret = devm_snd_soc_register_component(dev,
 					      &lpass_cpu_comp_driver,
 					      variant->dai_driver,
@@ -1538,12 +1545,6 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	ret = asoc_qcom_lpass_platform_register(pdev);
-	if (ret) {
-		dev_err(dev, "error registering platform driver: %d\n", ret);
-		goto err;
-	}
-
 err:
 	return ret;
 }

-- 
2.34.1

