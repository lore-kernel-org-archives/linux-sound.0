Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419798;
	b=kywA6IGOu6H1fKxScfn2EKQC6Jy1hRwQhe51/IIdVCzXHOjzU8jRLfZ3LSOVK9VBPiFx
	 oGxFfu7SlTsv+aMe7CZ9AcvgvSWGB4yOGp4oZNqzYwTFYW1je4GJeHhbvFpRDdmOuKDQ2
	 5rAfLhNlm3xK8EyvclnhBToIX8STsmQLMqcTbabAtLZqcseX/9l8K28dev2LDYWQ54LK6
	 bnIZhb30uc66GKK6XLEl97I/lxoyUjBN7foLMNtR78MM26e4tsvVt5STLZMpkHqrqJyXP
	 oilCSKLm6zP7w8b5tVRB7De4q8iaxIhfNWh1KQWSE0PxawN4z8z4kHpxd+OMUAcJSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
	b=Frn5AYVfdVzJqsEPxGRpI6FfzjhG4u4SpsddZrbJfxVFL5i9OjsPbeHtO1XCHp16yzrR
	 3iuL0oeLVMSX7DCvCOoNJIyhoPKGfFwvmA+LghcNhG4Z5fKzpF0rzzZKDwXQqBPKHB3a3
	 /zVmshPu02pF5ozXVi6D+lNlpf337+l0syEV9qVrY80nDpojDJ+3+bRQNYPf4crwVXyNs
	 QTFn5NNqZ8CyCILYIXguIZnAzn6J9QE0xmRS7z03P7KyT8rwxPyZxecgBRG9XLdCf7l5c
	 Cp17O7qxoZTE0PsKSNg5Ep7K3nX8qu3i2bjY10/KR5qVcBYKKXYqS/UfGW3WjQx+26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="jmXFHJ/1";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A982D606A68E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A982D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmXFHJ/1
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5588e01920so384564366b.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419796; x=1798024596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=jmXFHJ/1YHmygjOOE8+GHSUCvEy6+YYDAuCen6a/J8mpY/mPJfEAvEP1BnxgqeOYcL
         kw3RSoTh37pGe9VXObm8/e7hFG3OEPVeVuY9deGuvZUzR2+JOr1+7ZR1jIr+t8fq3S0+
         4WRApnAMRCVoXNH9TVKhUb9Pew99RRSKplcF59NVHuS1FKz4r/+XDTvoOM+JC8RsrRfz
         Y7leMKBsAFEfeUnMJKKmvJvpsmvn+cwZL65k+WwMaPAgJoVHfL4tq22quQ3U8g9Q3pyI
         wun/+8GDX42W+8piR/UFdbizOItj/NAcOYeFYwtXWUnHrDMeDrA+TmCm384W7GVMWddk
         wlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419796; x=1798024596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=Xu8MJ5RlS1QcNKOqaTZYzoGNU9FF8V9ULa26UfOiRUfIQemgh2KTEUUosbGXuooYuA
         DDvMfwJLX/oGdFEexQXzPcIJ90JTTRpG2ZOI94X+9wpnDsqp9Qdzr4HAWCb1DHd/KhlR
         J8/8Ej9gQfoRHAHATowqIkZpj84AFLLzR8mjiKKrhjXq7wTQIrx6Id4vG6pr6QyvuvIq
         piUCDRzDTJveo+DeYcmJvYXHasiHboSfSIZsUGnOb9Ys6ZxE5adYE5P+peWxBMQadUNV
         wXXW9KCKWBE0IqJ1tCvfEluyVRBVJb6s1gJEIYfXtigwaTrcqcFiDnBS59rtljPVJWdk
         W/eg==
X-Gm-Message-State: AB4q+uHKkBtlG/vPMT/+ynO7p7Q1YUHbLwdgG3OKPnr0hfn5j0mYvgNi
	5q6wFvVskv8rSJ0h9IwyM8t5Pcifa5R0cSUvXSZ38/s+uJ/ECaT4/RHiqAC5jJCO2vA=
X-Gm-Gg: AZFdTZeupw1j17RdbzgePSt/jwl0eWSjtc5Ha/8dwIzU7M68w9mRlFzBtyhYX2ucSBP
	fjVUH1KrcJTjm+g5CM1BT7AtPb81Q6sy1pfoa42NO/S8A4zvPxsJuJtyZ6pM4at/g+4Pvu7867+
	hJFRYibTr28l4ao/Oya366O8NDfpkgQWPwmu+6rf+zclVwY3mLbCkQKsllYWg/05ESNVNCmSqRX
	uQ5xgOOqHE6CF44NovgqaLZP1Hcq7KFt17Cz0lNwEbT6lU4OboDfzfw/u9+RurptBwyMkzu1AOh
	kZQbofPxzQUA4dY7oAj/2j987iquXtdPIl3U+w9Q7W7p7CFx5r0gnSgkG5ApFCqmjaBTaby+Fai
	+wCmGPECuAPuHQVTazi1xQ9xklAyRjiS9PDu5q2rj/6EDbJb1qi9WFS+BAJk+zzcb34nEEM5dfW
	yeT9WtSKtdr4QKg1BF2PHuCG+nLbE7cJJ37jxmG2UFdcu1WD0cAb3syKD+NuqXJgpl0e4NoaSMB
	+CatRogiO6xc4J95Ubwdjte1mSnaLcDSx32DDd+GKFrSK42phxEFG6tIV3FD5FXjhVcl6XaZJgz
	3li4I+YJROZ4Cy7j12bfwpdPX2YNXF5cpUgHo5lC8djRzASsLv24UMGmvuLSQ+wDaUEg
X-Received: by 2002:a17:907:1907:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5674bb5c22mr151459966b.11.1797419796108;
        Wed, 16 Dec 2026 03:16:36 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:35 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
Subject: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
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
Message-Id: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=KsaDhybMkLGTxWiiF5S/+IFh0Ltf4+5Cw0KRez9dhy4=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdxclw7dKjzCsEh+us2tyF31NvmHWVIX2edmt/l8P
 ejuOP9uRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayx5GR4Z93XaL29Wu36yqU
 vJq6H93+o3baOm1LvOH8y2ueBt85/YLhr8iy1ov9j2Z+vqW3dKa/0EvZlZ3Pc6zetIWJSR68sGD
 TWxYA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Add capture stream to CPU_I2S_ENCODER making it able to handle both
playback and capture streams. Captured data is formatted from
"audin-formatter-i2s" widget, buffered from "audin-fifo" into an internal
FIFO and then bulk transmitted into RAM when the FIFO is full.

As for the naming of the stream "I2S Encoder" is kept as base following
the same pattern used for the playback stream and with the goal to minimize
changes.

Supported format for capture is currently limited to S16_LE because it's
the only one that has been tested. According to the manual also S24_LE
should be supported, but this is kept as follow-up.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/aiu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index cc890579487a..7be288cbdec6 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] = {
 			.rates = SNDRV_PCM_RATE_8000_192000,
 			.formats = AIU_FORMATS,
 		},
+		.capture = {
+			.stream_name = "I2S Encoder Capture",
+			.channels_min = 2,
+			.channels_max = 2,
+			.rates = SNDRV_PCM_RATE_8000_192000,
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,
+		},
 		.ops = &aiu_encoder_i2s_dai_ops,
 		.symmetric_rate = 1,
 	},

-- 
2.47.3

