Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469532;
	b=pnkgx3zo1/yvgu6AdZVf+ptp8kZRXJaaAUk/Wur2nq6nQBvotVo+UQfY9tHj3IhZJFlF
	 t7Zy/sQVXzGwoYeUKgAORYYIwLWWo48TajKGbigE1o9E7AEU38ChBUVcWRX0el120nlv2
	 4UH3SqIYn5cqy60TuLlEwDUKPqDhGEZmhhZxG1ctedainIZB13b85gafIdIABFF1eJ3o4
	 5HjDgTSuISpY9Qte20nQTxIIDPAS3xmna9YAe51svZWlSNBiZO4aIHtfvZJ7aXmhFjO0T
	 am/p+TiOXCKb8ybwCNsiqaeVdi3M945jENLxiqS3gjkUFVXLarxJ0MCBoKJ2EJvlGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
	b=HI7uSqlLUOEIr7e/UDHc2sktMufUxpRq8M8YKytHbE1f/eD9ojUBbTR4uL5Cm4u/+XaL
	 1nNrI8ie16vcllu9X9jntr3N+h2TQ5pMnm99hQXOfFCUB8loFqiESwpk8gm4cgSqFg/xj
	 P8afBSiGWBEABVxU0+wNBF8IexyWASbsLD6IsJeOmf7EjBTJ7tSvYO28ADlhgdH129Up9
	 6MBbbPZzwo9Bzyjv/ooy17ggJSQguxTACW9/whRuosPckuHjuDiuttw40nweOogz8KR0n
	 q/1k4BRphsCReC7rtRg4S99TkvGdIQexSASPs2OSI51w5AVSuvGul6JdRoHoAQpJRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yL/pbCB6";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE691606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE691606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yL/pbCB6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so37585055e9.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469530; x=1799074330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=yL/pbCB6wR2WO2DXlukPNTjZxOiQzKT26IX6LBePZfGoTukAt3rzkRQr3xp6TP7fJq
         qZ9o8aemOItfyNYAKcRkAfPodoS1Nr8UU1MxXSNSANdjkWnWPcVFuo54ZM5PEmjJBKx0
         mpPRmrClZOwSa86B58up1Pi5y0miAsMgSfIE75kyZ9YWQtDdzDuAJWTrRBjG/JE3N2Jd
         DJaekO4gkWisQ5IczQjzHTwuqPgPpmg6ymuHem9UZnJNhF7XXAC+F+hcRMKzbdWI8MmE
         xAv3Du1PpYTOrqniysMqHyLVFNGAuR5XF+lz8UI8Q5iGQC5HFDGKDb3hvC/qw1wHescB
         VLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469530; x=1799074330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=nLPTeS+86JiEtuCFWJ/mtgsszevH0WU6HZIytGP/CnQ9gqK/Rq29KzUDO0RnEkupIt
         F6knA9Vo0eK0wTxRah3/Y2B9lRxV5XVWmwsWuLcReJXOrWuuVBX3eiJlPqDCoDlMZE80
         URJhdj8gQl5VMW/4W77HKpRMN/bznzLi/yFkUtaMHK9eOJxgiRE8F93Km7Fc2efQCwZ7
         DuHzJz/Mn2OZ/AyM7S91aoO2SCr09MQtOcF3+u8IgnuVXjqvNUCQxSjpNvO0IFXI9Se8
         cffLeXqszjZjby2QFjIUjcd0Z3MTFKICycQyL5a9tKJiDwOtgCqDO6hqG1nyi1LyoxCx
         R05A==
X-Forwarded-Encrypted: i=1; AL+hErGGDRQTJcRvZNsJ0oJH5epFI09GP6JebNCZZhEPEsF84i7w2Zr5+4w9zXpS1yQLOrJLT8cC1lwNdxvNmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHH5M8EY3BXYHs3xlsiYwLlCqSF3qWHqoBp8DB6E2IlzjNXCU0J
	ic2Pym+M3WuP7oW/biNE6+HB2qENYSQzc43pOZqcG9zgySzqsBY0kZbsqIm7DuapcSQ=
X-Gm-Gg: AZFdTZdaXS/G3k28MNc4JWwODRJ1Q6z5i/Col/xT9Hys42vigf7tqPhzxezyyB8CRGC
	sFMWiWQNd6P0DX8PR/u+PhPXRNA9EpjAOj+U4M3eknBMceE/tZxEQLo4PzBManEVRWQiEVJtQ2c
	XAoHiJd+VzfC5cLQuxelxJKQTsfxzmCsGvbK4dhZ+lkg2uGJPdiddVc5ycvLsanZyzQTSM0ZDAa
	dzdxIdK397Axd60/aOf0SITISjRtoNrkA8qib+SaEIkTiPG6KfYv3GEXc/DTQgCCWSeFQFJFZ4k
	VFGInv6H3DbZNxYbl1qGBAS3t62VnwZ6SPxpPL2qXSb6rEJFv0wSDDg3yJ4EmAMikvLXXAaxvLs
	ZnPeXnLyAN+QeiryTnxN9ZeFB3czZYalzd/D+P7or9ILj3PlKThrZKJ5bq1OmsmF6m7UIglx6+O
	i5j8Rrk8kKOIwW8ZJKz8CMlJcbDZTnid+1VMOCsAx8/nZCEUemgwjvNS2MT63LHDePej6fN9WWz
	ezXsBV6Vw9CtHLEe55E6YaLRA3Wy/Htink2hztproq9iLn5FLuffFnZe8XpiSrG3lZr7XJFwc1T
	VnZVOl7I+rbdLPJR1JD/toqrRH1JVbvekbSHVPQ/C441yYY+uKve85YyymUH
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr290149725e9.4.1798469530270;
        Mon, 28 Dec 2026 06:52:10 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:09 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:51 +0100
Subject: [PATCH 3/7] ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit
 clocks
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
Message-Id: <20261228-qdsp6-pcm-v1-3-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Register the internal and external bit clocks for the senary PCM
interface so consumers can request them through the common clock
framework, similar to the other five PCM interfaces.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6afe-clocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-clocks.c b/sound/soc/qcom/qdsp6/q6afe-clocks.c
index 84b9018c36ba..666b3a0d778d 100644
--- a/sound/soc/qcom/qdsp6/q6afe-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6afe-clocks.c
@@ -54,6 +54,8 @@ static const struct q6dsp_clk_init q6afe_clks[] = {
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUI_PCM_OSR),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_IBIT),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_SEC_TDM_IBIT),

-- 
2.56.1

