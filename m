Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469538;
	b=NYaZpmr/Elvd5Y5Knt8iyC9gF6++vOJOWF6QgsRKrTi04hr4Iwart1DZSqzl7jWXrEOQ
	 +R8ZwtDLe04jQCBBsLYTBZZ4nFIAAjsN71rjgWBuwPN/wd6YwO0ILQ09n6aOWi9ePo/Vk
	 QMM5kwJv2aXzRNQkrt8qprWWG04hz6RhYAJQYA8ZxeQdGBNz4m1DvtGm6lFKMfMJled3e
	 QA8c44cPlQcj5oAm6SFYx7mjDpNJqdhervMa9s4F3YkdFeACp8VegXjN88FInbSYsyNcC
	 i70qM8PKlzfLG8uWlpBIVMRWsbGm/sbeexcFRvAovEa3HX9g1UvLE5BJM40t1KSxk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
	b=2u2od3T+76r0aSt8hz+wcK7Lf3NjJBXwcaSImug4jsg5ORzhmnEpi8Mmd7T4mGMZX2YX
	 3HqKbnUjHrgwHWkJwZ84gspkk7lu0dR1dTF7VF4wlj8iK7zBUTiBW+Obx1i8E7qOQ6npz
	 bMQ2KAmtZB+zuxBw1Ne4g+RV0BqdihCSTEbtad1Xnwuffp3nbWkUdOG5MlujC8V+9opWY
	 1CbGYhvLm3y15ntPiFjBi1qvjFbRKllKV82L8BjW2WkF93gZP9xnTL1Dk9YncLnrpvhKr
	 ajvdLETkONHuaxRbLSdzPdx1cmlLzWtt9kKGPUBzpijXP9hBEUtGrk2/XAmNsjIbExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1CB606A6A0
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1CB606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so37585825e9.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469536; x=1799074336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=RRva5gi7rNDwIpOGRdK+M3L3MdS6N1OA8DEtqsfCSOsewuLgcI9LZcI8ihKk1CVY6/
         i5vFr0gJ8zDzOxSqoGtJA1D7kKSj8gnuH59PkMkWNvbyrhrUDI8taVghDKdl5GbZwC+L
         NRf0SAHT+kVMlH7r+VUe/5wrs7Y9QMHdTong5YgFUZrTk4oyvX/F3bBcgyPcbokUEoGB
         kO9NU7eiySN5caSV49U0kezS+OxCvO868EI8/JOyvE922st1vqrco9Ox/AS5+va3e7sJ
         TISQV6etv9z8BRkeBEGU9tCs93AbsfmDfTuZMA0irMP8S9r1wIXo4U3Dke9EtMvfKnDc
         yIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469536; x=1799074336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=YbpL7tPrDJ/oWgnzv0LuQYIHeU2Rqk/Ys1NxBl+Fq4U81ANOB4C4cG6HO0bLS+4+Jp
         fdoC705hLIwBTX8YmqmmQXHVRCS4xxu8Y0uWRTnFk177IuXtAd8sTAVcU9JOHZ7en36A
         W0o+ji67a2A5HxYF8zj7/dL3hQVEmVqekRlPG6wvq3LD4GNAFv5HPQ2K9Yk64oWCBjZb
         iS5II2R0RvMZlegJkSFF/aPyTuE+BOsGTtG82n0fG493df2Miju4tBSDN4rCESyl3+My
         ze08RInGHmRgUiR8hW68XNziiJlIhDiMZHdNo6cYXXULWgURbXwCGK3JgZGastKLRnYP
         Eb3g==
X-Forwarded-Encrypted: i=1; AL+hErGGSUOjgmbtyhwsCz6aiG5B9FGS3YVsk2Lt4SMYVrSpyK40itWpvvv7qlhD6j1+m0FbMT+KAcwSQD0GYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJVD5pwq+P316i9nnNnc0lHM4aeEM8etnM2h89rxRgrHS4X1Nz
	7y/ZGxn5UHqAL1WgqZrlXNdkS3JHzOi67SoWJpzmI5teJ/ANWURLw5zrH86KAq3fdGQ=
X-Gm-Gg: AZFdTZdPbT7TRsP/2/Gvjqjqid9g8Z35kUt8KOOrDKOrP8veJHq2rgzlgiLCx6TWPtB
	EqZ77NNYi09uBudCjYZPvRpxK3hdHD/8AOph8KnxPP5c5TQvjLR6Rd9UDeWHGfYdQVV5IZoEzSa
	jjjIBWElIDCQ/giRMpRL9Qr193B6IdRWF2fg7LHic/5t56r3MQ7BX8nGGcjaeQtXv4sFEqK4m5E
	FriXG915uw5jmQBZ8LnNbVEPMF8dN/di07WgFbNS+xFQHbeRZVHBoSrRpXht+Jn98vLJhkg6uns
	LoHYKr/EwarAKEsGoD1wzCZBpm06/0dWeuA1R4DkeI2ybu5SMbGuEnFRHBCqVQSUXrg1sp/I69g
	DNnzD0MyZzAAts2zt69+H2p2lR14GlZw7PrFEvFXUe32L1AujuPNX7cKKa+mO2B2BYIBQXJRDNt
	neTEJ7hQ9RRKl2Yw/PM9N/0QyOo9nqCqOUOWmbrRJMBeJwxO5HDQWSB6dzBsc3uT04l1jOO4Dk0
	WCQlxhphiPzphOrf43k/Ws4Ybc5ODx+QGBazwhZlGWP2Prmd8EFdOnavcp1gJKpF+nD6oPsCM+3
	JQwx2N3GQSxEBnIZ6zC1wBHZs3FPTIUrkPwsOIAPlrSklQRbhZ06L9KUYjiK
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr294832675e9.31.1798469536436;
        Mon, 28 Dec 2026 06:52:16 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:15 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:54 +0100
Subject: [PATCH 6/7] ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add
 MDM9607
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
Message-Id: <20261228-qdsp6-pcm-v1-6-27884c52e380@linaro.org>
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

The audio subsystem on MDM9607 is similar to MSM8916 with QDSP6, but
requires additional registers to select the interface mode. Describe the
I/O mux registers as a single register region.

Add a compatible for MDM9607 boards, such as the Waveshare SIM7600G-H 4G
HAT. The NAU8810 codec on this board uses the PCM bit clock as its master
clock and needs at least 256 clocks per frame. Describe the frame and
the active slots on each PCM link using the standard TDM slot properties.
The CPU transmits on the AFE RX port and receives on the AFE TX port.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 .../bindings/sound/qcom,apq8016-sbc-sndcard.yaml   | 95 ++++++++++++++++++++--
 1 file changed, 89 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
index 6ad451549036..4dcdd4cd38bf 100644
--- a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
@@ -14,17 +14,16 @@ properties:
   compatible:
     enum:
       - qcom,apq8016-sbc-sndcard
+      - qcom,mdm9607-sndcard
       - qcom,msm8916-qdsp6-sndcard
 
   reg:
-    items:
-      - description: Microphone I/O mux register address
-      - description: Speaker I/O mux register address
+    minItems: 1
+    maxItems: 2
 
   reg-names:
-    items:
-      - const: mic-iomux
-      - const: spkr-iomux
+    minItems: 1
+    maxItems: 2
 
   audio-routing:
     $ref: /schemas/types.yaml#/definitions/non-unique-string-array
@@ -69,12 +68,24 @@ patternProperties:
       cpu:
         description: Holds subnode which indicates cpu dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
           sound-dai:
             maxItems: 1
 
+          dai-tdm-slot-num:
+            enum: [1, 2, 4, 8, 16]
+
+          dai-tdm-slot-width:
+            const: 16
+
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
       platform:
         description: Holds subnode which indicates platform dai.
         type: object
@@ -87,6 +98,7 @@ patternProperties:
       codec:
         description: Holds subnode which indicates codec dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
@@ -94,6 +106,11 @@ patternProperties:
             minItems: 1
             maxItems: 8
 
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
     required:
       - link-name
       - cpu
@@ -106,6 +123,36 @@ required:
   - reg-names
   - model
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,mdm9607-sndcard
+    then:
+      properties:
+        reg:
+          items:
+            - description: I/O mux registers
+        reg-names:
+          items:
+            - const: iomux
+    else:
+      patternProperties:
+        ".*-dai-link$":
+          patternProperties:
+            '^(cpu|codec)$':
+              patternProperties:
+                '^dai-tdm-slot-': false
+      properties:
+        reg:
+          items:
+            - description: Microphone I/O mux register address
+            - description: Speaker I/O mux register address
+        reg-names:
+          items:
+            - const: mic-iomux
+            - const: spkr-iomux
+
 additionalProperties: false
 
 examples:
@@ -203,3 +250,39 @@ examples:
             };
         };
     };
+
+  - |
+    #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+    #include <dt-bindings/sound/qcom,q6asm.h>
+    sound@7702000 {
+        compatible = "qcom,mdm9607-sndcard";
+        reg = <0x07702000 0x18>;
+        reg-names = "iomux";
+
+        model = "SIM7600-NAU8810";
+
+        multimedia1-dai-link {
+            link-name = "MultiMedia1";
+            cpu {
+                sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA1>;
+            };
+        };
+
+        primary-dai-link {
+            link-name = "Primary PCM RX";
+            cpu {
+                sound-dai = <&q6afedai PRIMARY_PCM_RX>;
+                dai-tdm-slot-num = <16>;
+                dai-tdm-slot-width = <16>;
+                dai-tdm-slot-tx-mask = <1>;
+            };
+            platform {
+                sound-dai = <&q6routing>;
+            };
+            codec {
+                sound-dai = <&nau8810>;
+                dai-tdm-slot-tx-mask = <1>;
+                dai-tdm-slot-rx-mask = <1>;
+            };
+        };
+    };

-- 
2.56.1

