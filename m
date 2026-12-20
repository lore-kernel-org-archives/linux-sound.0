Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790131;
	b=WwjeFndJEIAvfKc6rYkJpAphmRInmnIxlKr/uSj68+F77heNCk3CfVrrWB0CUFFAw9Wa
	 zId0BJvOTl+G006d9q1U7Rjy7Dr2ca9uUZ49vq2SqC25atLkXY9M4UoQozVlnBn0ZsMhB
	 WtjHME67ah86lpHpvKa2PIsAe31j5UXrluEde0Yc+3eqcy0DhGXYQYrphWtF+71Y/0H2o
	 kfUQyYHEc2egBcVUF3MSSLwGAK+674n4O0MyS5n1uAsyRcKqDoAIWMHzNQWf9L7eIJEE+
	 srb2SpFAlihfnNdttwBzGf6Th6LvNpArv2udkg0zH9UEFMeHRIatQxOp3QI22/2iN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
	b=dnkSDvNySnUruoRs+4Al36RewpIf1kCkTd6npUnUKIP6dFC/4v72uzed42TiobWecF29
	 MY9MUHZ1BeDf64LVhaSJ5+kUuDkiSnZHrRRR7kpjVziqCgCt18cRoijHaZwUsnHPtYKj5
	 xnP10wQRJAnCykOB4oQOnZJ8cEISUo3NDfRyYDttuEjN9QABm5tTgmEsJJBkeRu02pwex
	 U7OiT4F1TTaLvncJqf6rMz+MCqU1cR/VZ3w3xqv+c2DYj1Ugd9pHFflIJDT8dWPpEoqG7
	 szy+L6bckrFuxZgiqhN7+vKfDNomjZeBRq5paAeR6cohCqSwz1+FnVQ1nqc7s3KFiwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268C3606A332
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 18:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268C3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so7330566eec.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 10:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790130; x=1798394930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=BnoLnE5ISXmK4tZ4L3StMQzG6bZaUwdcggxD3A/LhjZ3HvpBTpwnHF1hUao5dcZB0E
         rNpjPg0xSxjpfXt5C5Yq+tddbGk/IMawS1narvu3YWdnZ4YIhEetFmRFJsfhwsCoUJQg
         jOtYW/npcKPTgWT5K4h45vstQnTBwbt2+AxKA7ADb0dO/Jky9TMNjK4Zsj4jQBx6ogdP
         AKsxAzUfWPDvic7Nhm1J9IBPY/x+juI0hlpXDN5ABl1Zw8zgVm9tGXaF87C7joPIw4vP
         thZY+te3bL/qRlDR02mJSU4BXFbGthq7lZ7HKsWc9Anx1TIJgAUQPQA9kx1OWwrtsODj
         Uj6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790130; x=1798394930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=ndwI4GBIGFLp32fPGEQSNkqxP89lyX6W8b7Z7Jjy+nTZ8cHjoYn24iqG/2sZ0clxdm
         iL8b9ANm6iOOugQWmOg8+ITPzDAAM+OLbnU7tzY0Cp0QPODJppEU2SPDrssjurFIKBV1
         f0I4eTo7TTQ36SDHi2Pw4gSq/SXuEz9ryJvGgAp91ruYk2s2cFZtlQ+8eOK5R71WsAwL
         8m8g+JaA+4RAxXnqds/iZ29Nadh7zWoTSs7W5mjAKNEIebKNeIGQBg2pjb9tzRoIDHPy
         2Cax6k85lmbBpbZ8+AkHbj2mfJe/ZUkmOvaFotcGAIh5ZoMZsNFk7bJ62ENGA66ijwjw
         q8fg==
X-Forwarded-Encrypted: i=1; AL+hErEjPaCMDQg1bMuZM0RD7OLkTjtkUbzbQxPfuDJUolw1NytCvHMdO1Mu7Y4KdQkFKpaQprT7SqhL+0lL0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWLCAOzVsV7G2TtQsfT4OOJJyuZGul+LRFdg+CKGnrvSBc5waJ
	amxfVsOmKW1lhAsOr7kd2xiJP4SIr0MJwdCWcLkQGSIf3ZoRKQueDQqs
X-Gm-Gg: AZFdTZfk7deOopaZ7B8A731sDbXUdeQla1G61WSJc4QcZsTwQCtVO0PqUhndOi1qq7Q
	XI2wFYpfbkwNBGAHjZN9teY6c6OoCQHl+j64f4PJoxmocAxApxB361UOYhrm2eOhH7nGqlkLjy7
	Nq7OwhE9weU6BMs+W8dF0j8Z4t1x1lyfP1kLaKp8h6lO6FNXmg+cLuHN8BLpeZMSNMJBDLND4iO
	B0PcVE0JAmaZlsTp4hud42C0slHPs0fyRGijs191gI0WVzdPrOHSbDT6FRsPh9BCdj0NQjr5laU
	3QYbic2Xw13kiTupKiieVlzO++y+C7cxBJxLTk/1c3U9CDNjDf21TYkmPSCVKsvT5Y0N/BdAV+m
	BcWOIHqwI+iOgPFXIu88wrVYMe6YD0N0Phgyxga+m1CoJbHcUq7Yb/ZrV4SP4RFUWiUhB/tln/p
	gUySkpAPOJinOdf7h2wqXOV2B1vJe4xKXhfVK60GgwDj4IaxmrkCNomrR9gIoldyRPwY3cf4ns8
	C9wXh6LHVSD1pMnusViCaAM591ItqkI0AU2LQuOGHpSDHYQEqk+JD6kt8ctU2SXiJDeXOe/EyFI
	le7WcmN5P7Kc87+3ChLAh1pS1tTzmhAtP3SweOKdWkH72Hh73xjSwZ9HYHnq
X-Received: by 2002:a05:7300:1826:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a9a4c16f2mr7570663eec.27.1797790130185;
        Sun, 20 Dec 2026 10:08:50 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:49 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:39 -0300
Subject: [PATCH v2 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the
 SDM630's controller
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
Message-Id: <20261220-sdm630-slimbus-v2-1-66f04d7a98c5@gmail.com>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1123;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=SgOcXxSj1xesp6oz3Y2YQig0i1Tkqu+85CEnIgHiE7g=;
 b=ZqYKfGwOoQ3/hIDC7Au+S3pOFMpyb1sC0/8HUjtAh5o5UHt1JzUrvjxIkpQ7w7bCLoGO2g32b
 q7jMUpXKw2qANMZoHutW+DOlSJAiTbXeO/c/xTv4A5INXr89L30FUHd
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Add a compatible for the SLIMbus controller of the SDM630, with
qcom,slim-ngd-v1.5.0 as the fallback: the driver handles it as it does
that one.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
index 27a92b79c724..fdfd83792830 100644
--- a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
+++ b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
@@ -18,9 +18,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,slim-ngd-v1.5.0        # for MSM8996
-      - qcom,slim-ngd-v2.1.0        # for SDM845
+    oneOf:
+      - enum:
+          - qcom,slim-ngd-v1.5.0        # for MSM8996
+          - qcom,slim-ngd-v2.1.0        # for SDM845
+      - items:
+          - const: qcom,sdm630-slim-ngd
+          - const: qcom,slim-ngd-v1.5.0
 
   reg:
     maxItems: 1

-- 
2.56.1

