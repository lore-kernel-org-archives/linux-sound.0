Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399605;
	b=5Ye4nkvpbiaYPw9MwDAa+IHrHbW7yYVJMoTjm1BDtk/aqwzUxOzePB5XtmqAUTPqcR+l
	 /mKZIlvmzmLIkh6CYz75iVcGtcBVxCH8aup4Ljb6vyGF9sb6K5E3ttmecmkqZ3vq9uBAk
	 VQ+orQCnobvK9qcO7s12wTnvMXmNBoyFcBqLF/z3KSctBwJAYjOvDscDZ57NmkgDaTYgC
	 b0oj9SkDyQ+NLmvaQQW1/mnq8aJPAIdXlnIxiOdKLPs5N+jDOq9CLcFpwiTzJWxJHXBB6
	 NP4eHExYol0JOSlxppiehmYCV/IoqenKIy3s2UBbhEAR0sJP3FBspKU3Y5e9gG5KnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
	b=sAvPiKOka8jEOL9XUU5hJT5fMWSCvzDkkLM2y8udhvsJ0tY/TF1RryNyuyD1/ZCfiW8o
	 RFS/tNSXfvYml+rH+1lzDt1fHuflEy7zmxp9iw78w2XA2YSFu8Z0RWs7hk+OAhUJai4Kn
	 i969vwL2ogTryOOf1TvbEKTs/aJoc3CAiwUMuXw9sz75MqXCRYtHPxwPsNKml+gckFyi+
	 LYcF2XbUi3gizDYLmG+S6VXtx+PaY1qVglZpJcK26Vf1DjOwg0N1vc4bVm8t6rvJapnqQ
	 Wq42I+stbxHqdsHT/kC4aSJB7RynOpnNOA96WfmDkCWNSNcbNrCojVp0JVrF1srEiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729DA606A336
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so8990505e9.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399604; x=1797004404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=E4F6DccsZhbQZecVfAKQ2yrG+WmmrMfkyFuVXNIrX4t+aH3GWrVv+133PIeePCn4ak
         HLcZNvR2QKo9wZVBgzHRw9Q8JzY3dF/q+2hJq/voReEsrUuE+9P+QMDWJsOilfsoZpSn
         TXhae9UNaut64lpOs61XXP8S/aPicu3pKMHJ9vWgu+9OXU19tr97BHAWoUDOSuJqbKE7
         eDkVB3X6V+/cW5Q1uNxsyyQl6eXHhKG4HaEkJoQLBezFhUubuZj5MszpSlG5wjX9805T
         71OIMnyQWJ760CeVLauIvxnjHD78QbI7I0I5RKeIX9eztWnpIGVfEgROKaNnLHAZdur4
         ketg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399604; x=1797004404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=lGOeeIzy0++H0lHtFJkXQlmaTeD9hVyArTOkFnjO4Y5Z3NOdIpfG0teXYNrPyOMfLk
         MmR1tn/LUftTp9fU4uhJvuqfZd2Z9fTWfCuZBz79TN1TO5Q3yTiPgqFbo58L8JlbZN54
         R6ahkSL7QLpxzfOGR/f1KssIwkB9MSs+sdQqND4ycjDrS6jzIiPnfsXJrHWsqc2NbOAd
         dwuWiRzcbM622JHICUXIJqFRKvco7gP9ZPHp34FKfrsq2YCH5aPKrskfyFPjaRuPYty/
         2zlf2umnuMlhLUOE2k9dEnjLJHZetZgNJ2PH1fHdkCW850ZnMwwsLNntnSpQ1joD88UQ
         dnDA==
X-Gm-Message-State: APuU4Z+NYi91rNsvQsZSb8nM8+bsId/Fbqk5D+315kuXf0G2SAwPqPRV
	qZ2H/t0PDYLFYcRb7Meox4F/sNh8yudbreiGNrtHhwA8jIHb0L9EBhNkCbzNr0XcljE=
X-Gm-Gg: AZFdTZcdu6Kzy85APBQXHaDYCkfHMnJR7VSt+WJqetxdkzFBdfLJS6Y5NG6fuOgeUwe
	WXYOjFPqvHJZWybab8oqaKXyItIETSba3SYQszpd/AqjP5M73IJRZFAtLWi2MM60Ls6nx0HmwFC
	4cIshPgT9qc0n+/8PRfPpIT7aGvHYGHamFzOgLT25L8DSstWJPPiG9eVvfwRM+zX97fQrrG22wi
	csNKbObZmmBy0YoVqXlQqapTB6WlZGutWvOD2TjF47xlSsgz8IRRaMzMqR9eYTz6sYiCL/c0MRu
	+SDU/OzY99+aTjv6SvytbXlwF6oyTPWgEw00hjtGpUHfQN1qGmG2MF/61s8bx+Gi9tAiVH6hRwK
	x3KYKqJGuiF+6oqviGmk7excOF+/Te5SIVJe//cimwVjBFqXhQja8QFoK6kguC4lVLmMlLCiMWP
	zOpv+Gs4ybndPDRagDncttXjfl0jDpthk8D0UXSd0QQ9Vg0cUuOZwXsULq+PeL0XMalhtcI2N8l
	fa4H0lLG/xoOiOj2OBo/xL0JtG2UNBmaoT7i9p0oer26pLSgZ62GIiOVnOHJfDs5gz7VjFZgmYl
	/3vCTHz9sqq/6gFWU/sd7xdp2SGjEER0B9ay/6CfytKE9BR4ew==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr50197975e9.19.1796399603732;
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:09 +0100
Subject: [PATCH v3 01/19] ASoC: qcom: lpass-cpu: fix RXTX WRDMA current
 address register readability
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
Message-Id: <20261204-topic-sm8650-el2-v3-1-8384ef0ac751@linaro.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1433;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ZWtXXIAu1ROHouXHoyzPIX41ZECCUibcP81WQj1ZjMA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHpobOFBH4KpY/Sgq0uunTFa1XhEW8M6dcK80Tw
 18G0ynyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6QAKCRB33NvayMhJ0RPeD/
 9kwQnH99iWTwLwBUH6nYbs8cqSaKMe5Zpm2RLiLWcaXxTwuslO2NGMrvwEWmaGQnfYjw9pipsbbZU5
 m3q7PPMB9C/sMox1ovfOr4ufHZ2QJrsnwDj+K6oPHTtmfJk05zKQK89ASYUSjfkQxTK12uO0nbtVvv
 NLSZC1N/zFHfpReNp1ZLT1Q8dDkK1srIS67IFMyw0oOQ9shwOdfBNqkzaYkNuCbp+6ZL1pWgul7rN8
 Vb2XsDvpHOA6P3q7ZUb/vIxgQoIbracBKLmpDVDMUXZCv6058cISFRKDnwG+gm3aJWsZuKJI2nq20W
 pup5SIGLKEEpAiPj7W6djBd2Mruk6awrab3qCf9cKGdWPV5U5qh12QLG4N7G0P4ZDZLFEH5d8npRYG
 GsVKSAmEDGp2BLXMao20oXoCLB1n2a6j3yPbJgy2LvMU3bxZMNk3xtH8TA1XaIaLOYbeoQE3Ht+C9n
 MlmxKDZMO22wkb5K8IdqyEkkk6NTtxeFk9w0wOJuc0vxlPyg71hSutkUOxM3KNwMprOnRW51CzTExM
 EujPa98cJeXdlb4Bgp5+AdSvVqRpLHjqEmLdsS3rJBi4oX2k9VlSgeTxPurZn49nMvhYQP9lbmo3tO
 C5YKn5SNfVO1eJtpieg+Aoln9kJ+EiYgRbtFy7rF/jw+Ci/8SL7sspckGtHA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

__lpass_rxtx_regmap_accessible() checks the RXTX WRDMA current address
register without adding rxtx_wrdma_channel_start to the channel index
while all the other RXTX WRDMA registers do, so the current address
register of the last WRDMA channels is not readable and
lpass_platform_pcmops_pointer() fails with -EIO on those capture
channels.

Add rxtx_wrdma_channel_start like for the other RXTX WRDMA registers.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-213518@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 81eebfabcc9f..5fb20e284afe 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -843,7 +843,8 @@ static bool __lpass_rxtx_regmap_accessible(struct device *dev, unsigned int reg,
 							LPASS_CDC_DMA_TX3))
 			return true;
 		if (rw == LPASS_REG_READ) {
-			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i, LPASS_CDC_DMA_RX0))
+			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i + v->rxtx_wrdma_channel_start,
+								LPASS_CDC_DMA_TX3))
 				return true;
 		}
 		if (reg == LPAIF_CDC_RXTX_WRDMAPER_REG(v, i + v->rxtx_wrdma_channel_start,

-- 
2.34.1

