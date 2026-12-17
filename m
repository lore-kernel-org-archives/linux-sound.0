Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504796;
	b=kOOywEDvi6mCv0tDHlBT7tiuLJCyeXEMTX79xooadrgu6jh8tQDB1G9QHVPN3i2qzuBS
	 /TvNqL5snhtTPgvNu9A70Jime/+7OFjX4omVqF0K+JTXWhNZZlkQV/YIAQAW/+MRHmm7+
	 1h4fBevGjVu0nfMaufVPorfulK4cwygqcamLa3No52Mr6fJKDAuNZrZRD6bC4sySI8l5s
	 KOUeWz77/7x1gjxgB2zvM1aqXTlBQU4SGxaVBbOgKQjZZ6/fi3Vflzg1EylF4m9vGdgJq
	 mKbW5KyB3LLFZg1iQOK/j7iDXq6apNAuNty8EWniIhVUo87UHxg3gZJkABGBm6cyLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
	b=Ae9xMHXyejbC/Hq2w3//tsQ7/Td+NtARffWO7UH9KzU/qM7M20K4w0xV7zvjIE1oMDCL
	 wUUCgyf3+F1V/2DqkeHP5dsNghvBEfbAcxZLZuyLaluDPqTaCfZRwT8KN7/hstvgSUch1
	 UnXVAP2nNDIjOnzpm8CimmR02hk9Beewt8Z/MOx9kPxBiu00aoEJ5FC6naczzLsjbrGyJ
	 Y9q8FtW5UxmdhCDcqLWKSSY38pnY1rvv2TRPw7hagelJPuY488eAXANYmiHjQeGLuzFDA
	 Ewdl3weXu25X0qMNt4sTv7CqBhTO5yt80fw2zxgU7dSFLsedfobKwOa1YXioWmOnn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V8KKChqM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE41606A336
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE41606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=V8KKChqM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so460289f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=V8KKChqManCvTOPc+dytiCNSfHFQ3k2EKoiprGDp6XAcpCYyCjfZ+TTIpgtmCjQLRx
         RQLYOh7z6B3+mw++1SFxUH+aAD5SCF/5gdPIqrhP10vvMmqjTbu6La/leYHBxulIfp5z
         Rn6cbowAyw78npltwEr9DuiflTFF68EQLYacQDGQ4e3vLR5sCUcCuX+s28ktFCONAX1H
         bKvomWK9BqRCbsnk8jP4IfAWW57Sr6w26qxAgK5dv5iLbsDyWciyrkgCBKV+LH4J1b3U
         WmPU8xI9KWZBXG/6TqZLWmtZVkCAovPWFNkwTJZwkwRyARzfjcIR4J9u8E8tUvd+O8Xv
         2O/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=GdL8x8I8NjI4UrEjI9WPlfFZl23GWTDdvVi9M46d1GoEESDQkIfRXjrtHFjp4Uxqjx
         jAOHtdTDDbrqyyiuYA9Vj8j/QoS/zDy0D97/YzibQXDAD05KXZBhfPUulnx/jSg9Qj7x
         mfV6/9RZ+jEZANZMDUiPx7wdbHHdIeR1PfVOJjlvXu+elp5HxDiPkqQLGUFINpJi0JIh
         0J9/rZS03y69/AMaPU0pKbA2/2cPIOmFeoDMO7uy/IouXrMI9utruVHXVffgZ7F5IaE1
         FY/HThzmI7/F9/k9myCB1VFGFODOtNyCsbjMB0/lnR3fCpp7+cllwj6mAaejlXt+N0LZ
         tFbA==
X-Forwarded-Encrypted: i=1; AL+hErEYG3qGf2x2vEiZzcvMQI+TKPT4OY0DD5ZvsXeBHhH1wjOHSL7dWR2YCY0qFZ0UPHPwmqjgssRfQtWA+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBy4WX7sdqng+aivePq6Ck1OzfgpHPfHSah3LhWrw2lfWKFcJn
	taB2mD6D4tEIgKciFc+a4qY5hE41uPSWUmFzvUCm7eN8n0L+llse6MBOgyZUXbPtkPo=
X-Gm-Gg: AZFdTZfd4SOGxvvkGRcwLygTmJ+JYCbikRNV/Vqud3VgkDGxy+s5aevX8OOI4TsfZRh
	zJwlnoDF04P1K8eccoWg8vnOZrgoTCT9qJKBgyUw46bv14e5trKSnIJN+X+uKHKEK17mBJJVySs
	DEU6/omWb1+Qslg10FsAf4KEElstbtqkJ+MfQ4Gc0JllUQXQamIKFAFLZ/IiNdSftJLi4TYIGz3
	nuKNIJhwrYl6GAx+c5WZMUGrW1Dsvd4R3+phkZYgevKtPqEZBLU88e7m/fjzyNotNzfjbHVoYf1
	m0KvO0YqfU4auNRlaucHJOVRu89s1ITNPDunGm5PWT9BsfPVrwUkNtx8kICJ9Hqa51izpmpqOGo
	Bxp+LxGwpzRktZrc5fLta4CWmcoDAjCN5Cp0GYezB0yM6jNsb1xciAreQNOanrtyvGmM9R3mUKb
	YUf1dUWymE9cM7svUqazqfnz7byWGft1/OaQkz4LVV/cUJuguoy8OT7Mp4s+gbDKg8T7xjCYfGf
	VoB4cdTbZN9LoCGxKChCGePDDBGFJIg5+Qn1t/ORCgZxq9Hg3SOCkP2tmSnTynFWSCdKLE4LpcN
	gsIAJhABPBT+8Lo6tdI93S4PAgLAhYLceaIx+3VPbccGbNzghcMDClytyF9FUabfmjBS
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr2354407f8f.31.1797504794440;
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register
 range to 1KB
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
Message-Id: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=fUOxrEju68ZW5VzAyVZ5ApB+7GsiXErJ+OdAJC5VeWY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+yV8p71yttJbOmPm3N4Sy/KNNULtxuZRWts/u8vcW
 b5masemjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzkkjMjw+qvr3UzWWfIv/FY
 t129rK2EXVq+wY97JYeZ7sXWxICkNwz/1F5uDdm374Sj0prcNz3Ljjax9ggeSmJoevPkiK7ZzOP
 6XAA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3

