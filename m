Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399610;
	b=AXKrU38IJMz86CjMkppkUy2m+1gJuRROROXXDl49xbuV526E7J0DSpgl62DAgwt0w9r6
	 sR3eglDIQlf6M3HVKNbcBuPZwaFetLOXDK8ori+kjNhmgPy1gUKptWvE1OsW/456lmj9z
	 llNP0Zg9HiOe/tHdkHLu091runBod9yKfilO/4BCnyeXEQXEllkIhwp+nczw1rVOo6mop
	 vTabxukcSkFQemnm8UJ87cgd4td7U5EovnL3Px9YFtm/EE27sNaiD1m5mxoXPxpwgSaS5
	 KzpXyn209m2YKMHylJSkVH5vYOwnAY7oMxZUBUkVNpAUKr+sf5Rtw5J/WLNYxuq+WGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
	b=W/REw/MJYbEFM8JTWWIb34QTfALOWnnXOT1zJm5P/0hazB9bsyyb3mzAaqOfgfrODmkF
	 S3hnU0tm2EumKjHa7FrzbROxbkNyO1PL4YeGg/wR8DH3j14JaHeHDCb3xKhqZrnEw2OFv
	 eH2jt5Nc00q/RdpAQY1p40hhVayP3hjvGmbMAQtGSo5WgD9gj9F300LJEaxULCb6WobHz
	 mDhTKKK6y6WtvbUMcbPD6DiiFpfHAPOdKIje2iip5lCs+REih2Uasr9ZAaROVM5k1ZZWt
	 AchlM/vw6Z9nSHtuRmh1KnF2C20wqG1FR077nuVj4SH+NkED75DiUqFVFn+Nck5bvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C5760A2619
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C5760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso917882f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399608; x=1797004408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=GmP8+HXXZ7AbK4JaE5rKaOjqC3eDoFk1+1r8KbtxjOJDGmaADt3LnJRD4k9jKMUo8l
         bUjro2KEzyCZekgU7nz/B3GnzT4qr7X8yLPojhC+8afPa3+aWVXK/MnQDqXmsUekbnGo
         8U6ejGk7wrgkQVktuUSEyB5fLvnhZACzzzff+jjQ3394SkO3EjzXshhqhACveqLkGoWI
         JKGIYviku0FssLF7REhKKHa2VsjM4UkFYgWQGf8egVvxwveP9Aw1G27c2Yrh8yqw121x
         OlwcVtVIvMLYQjDDTwltzeXJH8c29Fiy/jPGjmJktAm+j5GisL5JFf8kyepIK9qXmVlZ
         XdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399608; x=1797004408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=hiu0x/Be9Np9eMUGmCNE5W/jQ8u1o+bKAZCtoo0x2U7h5D6dhpsXV9A7jpiiWXFuzq
         hPL2r/spllzuv2Q3x8SNVU2ISsFWSqkwFC6KHVwTvhvoI8K3PhhWMei4nlHiHCGjaM9d
         PAQWqNw8AhGAYzmZq3JA2gJaYuGQr6Tan+D6gKr+pmzhxfVmQjJJYlANWxretkjAcYWU
         pBeYe6u0LKIpt7d+dxJHRWxLv6WpOZiE0JyWKGakh34KmyTKkJfWglxGj+2TwAXWmfe+
         hsR+jCJ9V0VyLU1/Xw+uhxFeRbMwiqR0gHniYRhmf+SbJlJZ0ASjHlMizxyhNnZ7Yomj
         q12A==
X-Gm-Message-State: AB4q+uGXQVr4oin+yIsYznVbCkqeenrp1TRKsYWCBR06mM6kOYN6SYXR
	bvNqHR538TTlYKTgBrXyVrvjz0K0cJVZtHT09Odsmm1F+fCIB63ysqK43mA/yy7f4Vo=
X-Gm-Gg: AZFdTZf3qGHNCsW/ANNk3Fn1Pb28BjGTf+Bn74zcT/cClAzpdqZliyStZXyhyDxpAqi
	giq8AabldxMO5t22To23uQ0EMQDl615Ce6OX1ClHgOSYKN1pNvkM+wWCTIGvO0Mby18G3YmEo4w
	Zy4LMKGjrf8aBLEGe5i/gF08R69XvzzQYaONkVeUMnLiGdYljQyu6hd5l3snGvwKEOp0AbxeN7I
	4YeIh31bm56r8MIPuDHO5MqfZW31Y1fs7ShY4s5NR6OrUwM0HdkrJIattYWLH3LQRA+S8TJzyuP
	CYe3Y+ZM57xnPUVdDR+thuf4qldspqh35XzWqVvCPSyLB8GrjRTjxu+FPQXqky/yYfPBF93lvzg
	BNgKQyBslm2zzXNMUUfZhXoXzlRfwGzzVLSdsuSMeboZ2b3o247cdX1FDFhzWBO9Mb14ip1G+oM
	augs5iUDc/yMj1sDlcDlxhY0K0xIRIl5wB5zaSvgtCF3vDIQnX1J7TJzpFKA6EbjQKPFMcW0Vmj
	zjSPHUdHsfXPVvMstBiy80Num/mVQVs4dpFYXiya2pzl4zR+ZBvJC4HxkihrUAAUTzsVSz8HwZT
	zK4o5fzFFFO1269bE6Vl/PzPDrgsYmXnXIyn9pvdIyYoUPQVwA==
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr4350055f8f.44.1796399607977;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:14 +0100
Subject: [PATCH v3 06/19] ASoC: dt-bindings: qcom,lpass-cpu: document the
 SM8650 LPASS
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
Message-Id: <20261204-topic-sm8650-el2-v3-6-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3708;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=bULZy5kNz8tOJ5AClQBv9Ib8hoAuvrQ3kPpn1OA6mWk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsEbDo57KpPoUnyRGsv2nJJEiJbw86dDTPyisE
 oI7hgT2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0VdOD/
 9COtBM3I4hbW761mfvgQplKHdXlUcKlS+PZ+gb27+DfXQW8XCPmjN+VnnSR50w5yTdtYkyD9IBJSRZ
 YVIPhK1oSRJpNxRElYmhUhpZ4hwTFjs0xCTOnO36k8WK+KcuC5QRAHui1QfUHCEqZqyn3/7r3Nstao
 dRP4/3e8Ssgkoz9X0gWqjV+gpHZdUY995zZjaef2czCGQYMclHHQdN/3EN0TofJj/fon63nJ8copdh
 I35bwAOsqg7QvLTJdRFINdunl/eHpjin64MV7mwrnFPZ9wfHs4yvkkEuICID9ImE7jWk6OXk8qM93k
 wfdrvKbZ7L1OUjj0F8cBfHJhBmimuG9P4EHfzbmt7MPrO8mOTLNNt05plcgHOoFWwPH/G3AIFqke7X
 7iMiRWP/KKTdO/M0ZSTPuIbflC/xa8nUPI8XV+eZp0uNwb7VpMrxXf6YmG906d+YhGOAL0d+1OC51g
 9hO1zNgEVTbZ2lWxMpKeNuuHwWyrm+/tS1/5sejqOhEOdSyFGdqmtc3cSmrsrH+82Es0SorEt4eQO1
 xF54fay1pCaLU463Ag1dvxUUVvUAFqgY87IoTylRkk7LFolQfqILjs8/yog1/mxh6/VkpQr4lS2ke6
 pPYr405C1lcmIpVRWCgTRrBd9xm2jhlcSRJa8xCWstjjDi/GoEpc2fQ5evDw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS can be driven by Linux through lpass-cpu, with extra LPAIF
instances, LPMs and clocks compared to the other SoCs.

Document the SM8650 LPASS CPU registers, clocks and interrupts.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  | 74 ++++++++++++++++++++--
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index 3a559bd07a79..f431173a0e88 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -23,32 +23,33 @@ properties:
       - qcom,apq8016-lpass-cpu
       - qcom,sc7180-lpass-cpu
       - qcom,sc7280-lpass-cpu
+      - qcom,sm8650-lpass-cpu
 
   reg:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
     description: LPAIF core registers
 
   reg-names:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
 
   clocks:
     minItems: 3
-    maxItems: 10
+    maxItems: 16
 
   clock-names:
     minItems: 1
-    maxItems: 10
+    maxItems: 16
 
   interrupts:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
     description: LPAIF DMA buffer interrupt
 
   interrupt-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   qcom,adsp:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -59,6 +60,8 @@ properties:
     maxItems: 3
     description: Phandle to apps_smmu node with sid mask
 
+  dma-coherent: true
+
   power-domains:
     maxItems: 1
 
@@ -241,6 +244,65 @@ allOf:
         - iommus
         - power-domains
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpass-cpu
+
+    then:
+      properties:
+        clocks:
+          minItems: 16
+          maxItems: 16
+        clock-names:
+          items:
+            - const: aon_cc_audio_hm_h
+            - const: core_cc_sysnoc_mport_core
+            - const: core_cc_ext_mclk0
+            - const: core_cc_ext_if0_ibit
+            - const: core_cc_ext_if1_ibit
+            - const: aon_cc_ext_if1_ibit
+            - const: audio_cc_ext_if1_ibit
+            - const: audio_cc_ext_if2_ibit
+            - const: audio_cc_ext_if4_ibit
+            - const: audio_cc_ext_if5_ibit
+            - const: audio_cc_codec_mem
+            - const: audio_cc_codec_mem0
+            - const: audio_cc_codec_mem1
+            - const: audio_cc_codec_mem2
+            - const: audio_cc_codec_mem3
+            - const: aon_cc_va_mem0
+        reg:
+          minItems: 8
+          maxItems: 8
+        reg-names:
+          items:
+            - const: lpass-hdmiif
+            - const: lpass-lpaif
+            - const: lpass-rxtx-cdc-dma-lpm
+            - const: lpass-rxtx-lpaif
+            - const: lpass-va-lpaif
+            - const: lpass-va-cdc-dma-lpm
+            - const: lpass-wsa-lpaif
+            - const: lpass-aud-lpaif
+        interrupts:
+          minItems: 6
+          maxItems: 6
+        interrupt-names:
+          items:
+            - const: lpass-irq-lpaif
+            - const: lpass-irq-hdmi
+            - const: lpass-irq-vaif
+            - const: lpass-irq-rxtxif
+            - const: lpass-irq-wsaif
+            - const: lpass-irq-audif
+        power-domain-names: false
+
+      required:
+        - iommus
+        - power-domains
+
 examples:
   - |
     #include <dt-bindings/sound/sc7180-lpass.h>

-- 
2.34.1

