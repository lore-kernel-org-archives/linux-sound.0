Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399609;
	b=zGUYzS0wPURWk0YWBD54pGxH7mgqCimDk3oZ8FNISJsI8K3WFvJLNVmcdgmqSISGxs+x
	 83iDYLIkh6mtT3pSO0EcZ0XPvQQYBDMuf1r9tfIY3xLDfxbxOUd9kizPEOekSz8BWqxgf
	 dm63Y8OxWNRyGCThrueZcNMvh3MErK5/30Km+WlZiBvJ46R53nfKd05/1nQCmrl/JpLtH
	 bb0fCF0bs6a33S67AJ5H15bVkeJph7Bl/EmnX3dk6HHrSuS5VK5ejro8yyDHmBTZXKVrA
	 xI+Wk7FAqoK+0Xg/Q+r9lItRH+T5BBvRHnU/QWlg65ccmS6aFvkRbDN/Gb01h53LJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
	b=eU8hQ4anMH9HRoO07kjJ3dNdJDXuhx54QG1xYnHBGnw3yUwbkLohn0thSaSuqaUU/KCd
	 qQMl79ojSOL/H2uqkusMQlXZ6LZ4zmWm1NyAIGBXQh08K0SjTSwNLGc3W+2pIU8s83mhY
	 iVu2ld1WZXiEUgd1MCyoclP4ZUqnKnXT6iRsfqeb2orlAr4yzerhB/I/fIyFQbKSlHfSt
	 JtwV6z1fgOjcMc4n9TripJ+s+8gS3gozXVXjzc1qE5kgAEuMYJ5fcq6OZqgGa5PU/Ydfl
	 o9mZ4TH/dqWb2FJ2kQn/7wiBt7b8zznyteATsNx/ryJnsamLPRjJF9yOM2N+5NhYZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ePn7fCPz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA2A60A2601
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA2A60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ePn7fCPz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so674428f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399607; x=1797004407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
        b=ePn7fCPzX4V/myYaWg2IuIPX4XAU7VURXjIosfD2/cKJWbTD9kehzzr/WOVE/qEkml
         lQe0wys7xZC7Nenthg1/PBlnYASJ7XG3MTV4+KYIFDkSBSNEV2aWrd7H8sGtuQcFMdQq
         EPFS0R5nK3exX44GuqBagNZ2jNilHXdVd01JfKZEWw3QeaTNgEV51e+wehi52dD3WIOk
         D4oRz8bDtyPk+gRbvgzgOhfEw8PuVmwhP72Hn6WUU0sPB/FDwol3TJRqxq3YZm0Wgzr7
         TCG5RrbNM7SncN93MfRFb2xj4wZK9sgLQzFngIPpMyN94e1ulHEokwCNLCJIz8XdVqL1
         +SuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399607; x=1797004407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jntyle5OgRJ+hT8ZRNEXVS+S8cAzXixIAJUohDxAM3s=;
        b=1hPN8whsvSCavg0pEqxol2SNk5k1ceg7KDNSyBrZDInL7tl1zdw0djg5hfy1FrxQHa
         QfEDEnY+kHXZFuJ1UbE5XLtTLx1zeVOQnOHUyAvZR46eBEYwk5JfIbQuJGPFfuRPAUGi
         T9GOGzsFIKU13SOtcpsu4uB6RO3tjXYeZTNUCUbnB5CZsq+5ej+JBdyeZtAkpzIgWspB
         AAmm/v6Cw8KHniDgGoc+9v+U0jdNBlhDc4Rr+efb0LNZFKm+jYUw7Vs6WR0wJ+hWm19V
         n0mVWaCImC0tE+B0CifGi1LeurhMvj8wMOOdmHXo3da7y5JkVYcxr54bKDcRTgeUciX5
         WFlw==
X-Gm-Message-State: AB4q+uEwv0f1HJHmfiIRjjQEEjL+5JmIes/EI5HMdf8tbaBPVbYkxE9k
	FW/0b0BlG3a6mS7fIfzVu5woeYQZlWiVR9YAPVs2ibMMZTjdqiBLS6kMDG8B1Dvnv6Y=
X-Gm-Gg: AZFdTZe/MyYt3dCYAH2+h5Ds+jd9UjIUejwfxicDShjBS11zxC4+jPolznsLeSHKjcG
	G6WF7z3lDbITeaiO+3DDK0ZFqaLiztkvRFLTSPZU+ztHFIOs2p9W3gCRRDjgVRE4lRtOzSRMkg0
	uHnql+42sV2L+uLGo3FjwlIqSajjlYQ5q0hnl1EwjNwczsvpmAxWs8SYouNoNGTDJ827U49nmCi
	M6BzMt89niaYpI3QOB1tZ/gox8mHc5jedwVDYSL7pkBgxqEPiRLQHFM6SyO9itCl6y1jCoTkk+5
	CUerkMkBiPUPTZlOAzZd8b+UTNDzGKZnk/YMhaoWCe3cqH4uD4hhVYc8MDiH8ZRPTdKmOSZQmOP
	lUj5F4GzRUn31k8jZM17h4Kvdc5PtPwRCCEyOiLo1oDjs8wDoHPj9RRugSZNMlDYxprngo3vy8t
	cCMo3nB5N6YFu3b6t/Xb5AUq6BAse4phlDHhyFH+yIoU3+v0BTtjkLgA3dc4KxPirAwZvBup+dG
	H1kkvcRZRFzFm/hCBUjkQgiwZb4au2MYnWfvYKFO+d3Fh86Ghn7aGNQFQxGvs0RtekMJ4dUsJ1K
	ddBmXWoYQr/N+V4IssjAs80meFXbPsKZNKIQ4E+UymbWRJDBmg==
X-Received: by 2002:a05:6000:2608:b0:4aa:f018:e063 with SMTP id ffacd0b85a97d-4d1e909a750mr4125514f8f.24.1796399607142;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:26 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:13 +0100
Subject: [PATCH v3 05/19] ASoC: dt-bindings: qcom,lpass-*-macro: document
 less clock when ADSP is not used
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
Message-Id: <20261204-topic-sm8650-el2-v3-5-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5435;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=8mrtUqFKUzfZOV1fU+rwzVsNqmnbPbH2N59Ci1ppssQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHrrWbD+xqWrXYnE2cI5/23P81x9FNLJTI5Q1/y
 FsLgaXKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6wAKCRB33NvayMhJ0fxoD/
 9oTxx7FGOuI525vr7Pu3EqokIUbT3AkOygX4MUK46+sgFy33cnZqu3kv0a3LGUoqdG3meWHbT3G6Nj
 FPxdGbTOmXV5tto5M1Uc6mouJzEqNKjZh1qGZ3w+0VJ20Gzi8T/RVwduWRbj+HMTGGqcEUwslWOmBJ
 ln/Ljbs+2dxojvsxu9r4CwEa3c3w4y5ZpEHHr4kAZKXO3qpt1AkMeBo4kLVmoq6l9I0x4Bv7YY1Z84
 1BmEGsOhKMeekdS+TrhiQr6Shzi/Zfe1kmnC5nq3mMoYLNWrUgttSGQ0hcu0j32BhcGhXwkNN+qIbz
 YsBt+9p1r/mVAL6Oizrq/K8udGKfNDHLalhfPNzmVFs+TLq12vJW9fHh7xuvB/vBdxFfEZMzaoN7p3
 bvgVOXuLC8C+vSaM65b5NHspv+uo5RuWqXSlMVfN6d5Hw7TdY/driWIxO/kWcl4K4doWHIXTAwcVP2
 pOE+PagVaUpmm/L5h3+QUaY+5CCSX5tjJB+sTFEpxexdxY4/i0h0eA8sZCcnjaVMIddarU0aFdZ/AE
 YfeRxyJ6nysYiHQHfeVl2/MEyNrT+ax+EYv5PLxcJrZuLuPjblO9hY+MkPpabiVYiy7Uq/LOQlyo/+
 gRIYT717TO4Q1Ykn4W5dglkN+gJ5SYKuJ1dU1VQvch+0S/Im/1H7tDbcZ+UA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the RX/TX/VA/WSA macros
are entirely handled by the OS, the macros blocks requires a different
set of clocks and power-domains to replace the clocks exposed by the
ADSP firmware interface.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml        | 17 ++++++++-----
 .../bindings/sound/qcom,lpass-tx-macro.yaml        | 20 +++++++++------
 .../bindings/sound/qcom,lpass-va-macro.yaml        | 13 ++++++----
 .../bindings/sound/qcom,lpass-wsa-macro.yaml       | 29 ++++++++++++++++------
 4 files changed, 52 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..fc00ce1e739f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -134,14 +134,19 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 3
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: macro
+                - const: fsgen
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..093343f96f67 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -42,11 +42,11 @@ properties:
     const: 0
 
   clocks:
-    minItems: 3
+    minItems: 2
     maxItems: 5
 
   clock-names:
-    minItems: 3
+    minItems: 2
     maxItems: 5
 
   clock-output-names:
@@ -138,14 +138,18 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 2
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: fsgen
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..3f8d0b4cbde2 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -163,13 +163,16 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 3
+          minItems: 1
           maxItems: 3
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
index 9fedd80532e2..432839f05c58 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-wsa-macro.yaml
@@ -38,16 +38,24 @@ properties:
     const: 0
 
   clocks:
-    minItems: 4
+    minItems: 3
     maxItems: 6
 
   clock-names:
-    minItems: 4
+    minItems: 3
     maxItems: 6
 
   clock-output-names:
     maxItems: 1
 
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: macro
+      - const: dcodec
+
   qcom,dmic-sample-rate:
     description: dmic sample rate
     $ref: /schemas/types.yaml#/definitions/uint32
@@ -93,14 +101,19 @@ allOf:
     then:
       properties:
         clocks:
-          minItems: 4
+          minItems: 3
           maxItems: 4
         clock-names:
-          items:
-            - const: mclk
-            - const: macro
-            - const: dcodec
-            - const: fsgen
+          oneOf:
+            - items:   # for ADSP based platforms
+                - const: mclk
+                - const: macro
+                - const: dcodec
+                - const: fsgen
+            - items:   # for ADSP bypass based platforms
+                - const: mclk
+                - const: macro
+                - const: fsgen
 
 unevaluatedProperties: false
 

-- 
2.34.1

