Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588388;
	b=CC0S5vxK2llkig5aImduaxO2Ari+Q36gP7iAMom8XhdFXcX5n8AJrUbtF9I8EBjiUnRR
	 CAt+p3DSZ3pMgR5uQunUtBho427wcuQtZRKoz+VB7iGRL50IQoNhNIdsf5crv8lBx6c9E
	 WTMWwORySFDV8bGvQgDYvo2h/waxWDQQAT3G7bLsJZjMG9dbz4h+v8cBJlhijWd6TK2yp
	 OZAUe/uGGQf2kudW8hXi0kcXHA1Z/IE0MtaDpfjmYBJJCqWzXE/+2h3StxxUpr9r0hDqS
	 4/Lscfznuq6pfG0wOCYMYWSVrWUvXPp40kphEmHzJ6F+64ZBRp5j10ENv/S2+uGbl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
	b=b3h4b1BEHhWVfxZIi+bEuxWkxyjqSB/cBntXBCnUqArzd9+ghmah3ABAILTGFdfDyS6s
	 VKQFBcQzoqP08k2zdwlOAJRzpMwL+BDprNZKzS9oQzgUkVHlwJOuPqD1c3yGhC9MoQ3zD
	 m4z8XR555baR6DEOEEbvIQE7z7Yg5Wa/MQu+pxHjdkCYRoW3BT2arFXIkoCixpezX74QT
	 RNapNGpsDlA/GH0Tz8UNkO5HACZoUngfiXg9cF1r3K1G1SIIr0vJGldsG9l77sLflvEXV
	 DuV9R+OHPxR/VqbaU4hRT/ZPnMmlEOHTNJc6WuJa9qXr36ITBjzvuFMelLeWRSGUN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E616A606A334
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 10:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E616A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso338498f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 02:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588386; x=1798193186; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=PHaPpzXnenhaEzjaWe5EcIcviNTCBJUrfmFeGd8WH8ANYuoJEl5bfxAGzGuHodJHzU
         zQjtZBPYur6My32LtSGfmCUKhfPrItpxpvhWBvIwdI2rvgMx2NqHjFp99t8uUNAupL27
         ruvGoxhFpZTPHtFKnXgAWMwKCj5bXCzreenWg2Mm7kU8o/NWDbRhMJ43IlMPTV/MrOIm
         HULqmgSsAVjodQf9I73JZahxhSmJzz3WbY+ViPIvAKyBKpNiKN1XpyYipzWUnclsQCL7
         n2v08c73KX50zC6NEul0hTUjqQhz6ymBIdYueFFvdeyJH22qyIDVTNo6ts/Y/LPOlr5O
         kZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588386; x=1798193186;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=lCr68tA1nSb1d1c1kzQex6R5dQfITy+LdPQ21NEGP2r9W+mzSSXU0sHM2jlAMnw2O/
         CJSmuUzNVDxm+fZyyKLgtrFPAV8gybdzkxUDtbQMJIuZaAZMJeKVGKQiTSSebndjMZ2/
         gEw3aEaUP29W4NnIhoZIBcZRMTLO5XwOramGI8G3gvlmci3bGOVGXeSkodWXluS6/OR4
         EegKSQwgzzd3VnL2cswq3O3yP6ruQheXmyc3gxD+b80O3KBwzTJ4IbkK4wqM9IJKcM7e
         IfWdkFCD1Ms0TLkldK4oSedngI7d5W533ck0RmyYDDUHvs8lo1T61BJAigDCKXiN6WfD
         Fjow==
X-Gm-Message-State: AB4q+uFyvcKg0aXvlXpkIjpU9vtJY34+dzluOG55D87JbDGV+tnwblHk
	A9Orfbcp024dJSmsJfS/E50imWD2OOzobjmp2aR9FjuIavnx/26N4X9icJ/0dcvPHP0=
X-Gm-Gg: AZFdTZe5P9+0O/vNhO5mKBg3sc5jAcAMPu4nnLSpriK5Y9JQaZqs7yC3D9ODoYzL6Z7
	SWCDwNzOcUJufHpWkot4w+MaxvXj7mSuNFHdg+OUkfeJB+HHsTKa3lVY4OEwr4NiKdmFZY/aX6F
	SwyZB/n4NR68iZehaX4RrfncBLss9uDqEdmcVEKIwoshgYremD5SpDhCV61stbsh1872k3UX1t7
	DmoR8rORk/FQVYZBRFYIRH1Nz7UZavy1BRzPbM9QEfSztzAzlJB/AK86XbwFNkvJOZWsK01Uy01
	rJanHnVeHT45AMWsntDuCTTzNh1mXuCBjwFwXIwy0aaHEXSLXNh1HFQoNUwhL1A2pFB0C7oRJ2y
	7aArKu8abqA64rAo6nI1ESHKj2b9cIe4cAAdiOGXca0B1dHDSw4g8ZKhrZuAmmpOEDUWv2aKNQJ
	TqHKRnOW0/41hPWkGofyCgL2bvTvSHkaczFNlMjsZQFopIu4tVodWsRKQi2ZZhfomGGrJDaQmXO
	iMAGV7g5dt8SXrJZ56/OHSLhYLUpm7AU1eYX/vbIKeqh/hMfdeCDaT5twPPGBoq1FF/xbIKcHSm
	cu6G5Q0hBJc4tF5ql6KC1JgKfct+3gjwH+Kaj9RZrZnZXj/FtwoBG2Jxxbn8eJ6vcHWzEY0odew
	K1f0uhj+L11we72/ihQ==
X-Received: by 2002:a05:6000:4313:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4ec1dc6d941mr8975904f8f.17.1797588386157;
        Fri, 18 Dec 2026 02:06:26 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm18448156f8f.52.2026.12.18.02.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:06:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:06:24 +0100
Subject: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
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
Message-Id: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
X-B4-Tracking: v=1; b=H4sIAJ8FJWsC/yXNywrCMBCF4Vcps3agiSRUX0VcJOlYR8yFTCtC6
 bub1uV3Fv9ZQagyCVy7FSp9WDinBnXqIDxdmgh5bAbda6u0GnDOhQNKHKzp8V2cCHpOI6dJkHO
 MCz74i85ejHVn8s5oaK1Sqc3Hz+3+tyz+RWHe47BtP/tgMt+JAAAA
X-Change-ID: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=YM7Rn0PW+ZSp3eJwS3VBHSCloBSwnIvR0p6Pa8IRbuA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQWhFEPtPTBkgw662ZYZEjrsuQXRb7Pn2ANZwhzz
 C5LaoJCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUFoQAKCRB33NvayMhJ0TBGD/
 4nxgY/YTDt11F5n9/eSkC1HrJodHd8U0UhEjUHQ+7Alj7qkHiJBCcWAnb/1orvBFOZJsk+uawhXvYO
 T+JjncL+DSqwHesNfVRPQnZecF7Z9bKiij5wIV6DtsPhGbgsOKTZiM7HtqNDGUYEKxAJhTD+9+NVSK
 R15t0CJRqKmcT79MNXQF7HYAXrOAOB+KYxgf8WGT+wIdPmowvfROLKYqgkBWMm1uGxFjkcTY84MNb9
 Sg87oXYNf7+o8bD6mzOA8iKeUIHHx6IuB1pC8wL9t7oKR37FxAyF68B8OCNAJYYGrKBEB6ifMYGf/B
 A9AEsCPqaKKaK9n/0hnH25JFmBI+lCE5nLLkyt+ABdsKRyrF3uVOXQXGQd160GLAFhzIqSF5oshXd/
 9puMrJ9qTh380P38C1OBXoRB7DRPrfyfmtHFLbJNm2ZG5r/ehTjNjrafzKphjURpE4GCAPu7dgtG9G
 hR8njnEhjYRz3+xAryETJAkxv8zQT2uGTWo6TSJHmn/9BBT4ARI8dw8a6q5kC0uUyeN/V3KShzx1x2
 DH1SOZI6D4ZRONIvl7xHxxbrXUyaXo11oZEmYzWKuB5wvuBiwu5L1p3wECdgVmctVz/VpGOBWM18QK
 EzPxBwi71bLaDFS6CHXkLDuENaeBRVJeuI4w8gKSjnmXvNvqotE+6Qno6cIw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
up to 4 entries to allow the HDMI SID to be declared.

Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index f431173a0e88..eee805b96f12 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -57,7 +57,7 @@ properties:
 
   iommus:
     minItems: 2
-    maxItems: 3
+    maxItems: 4
     description: Phandle to apps_smmu node with sid mask
 
   dma-coherent: true

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

