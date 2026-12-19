Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712355;
	b=Jvc7fvEedxc8e3gQBdYqUq83VW1S5yuubrmbTelnyx+6/haTFp3HlTJiV42LpY9akX85
	 MPRqh8v+WBKw+tnay88U/WrFPILeaqf0iGWTv6PrTyQ4tULty0fhhXP4CMQ+oqFhCoGLk
	 uzkxTm4I8+6P7pjCVo4bTNg+FEMPB/8ztn61O/KPrlR35eEPlUjL+VMPo2cvOBNV9qUO2
	 u73LqkEXfCa9O3MH6F4tDVO8mEllBUrV55Ugob9N0Q5QwL2GTDLMi0a8SpQNycWIOwbhJ
	 UwLyrJG/ySq7baeG3toeW6pSNn6KVCLuENd8i3xU1O6QxOW4j6usgdyNfLRRowFgF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
	b=hdRb9NGqFNjot5vRIEhSur5xWa2fGAKHkY8n3onBKF29MsnQ+y7FXguw75ZcFkj/pjHX
	 5OFXci0c4XpR7/8eVghMv4CbaL6pGwkHKNLptOWivS+/WNNXewmrc82WlOm2r4/YhSA+T
	 Dw3z275zmt3RsMExfPCt539DGM7LdL2qUQiiFbCWXonG5TTA2SBDPP/VneLPOxtmFU0Pz
	 kit17tYx78me8WEZCjHIMQXuZjt237tOm+w4tMwz0ikPBw3yYCBzefBcdWcIV+MT8AXxN
	 AZhWSYKFpcEvZpzWt64hbZhKiw6XjcMo74Up8yqjgZvSdQRnaB08WDjVLOEJNFaBh/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3B6606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 20:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so26102345e9.3
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=MTNqBWh1MLQGnN6iZFoWYKmcFuhoKgCPYVMidxid6TQuzleqJKEwQtLdXL2ClVL6bD
         rAGbwnPBmMFDE15vVKMfrk0toyXsoModLnYR5RwsOlCkeAZgI0UtPgcF3gbkcr77AxB/
         bvbr73UrZiNgwawZMKj1cCwyj1Szd8wanCyPQ+el5u0ZEPTFdCe1LfGfLt7S0l8d6YB0
         fvZelPsDcnJ/PJg+omgpunQyvyKltUdf6OPhUhCOJp9mxVcy1Lu67kTI9AhiUbHYL2eQ
         9u9UWeZEKJ+1VKC2gqy5XNrgwe8DBsupSbixES/qzWrYCN7HjRFcsWdATvzc/9ZW9Coo
         ewbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=VKPuSsAn+W+RxnPC7MhVNPGVQ5LiwkiiFDd0OXT77nou0Nk6C/d5kBRx73ZvRZ0188
         vNH3lj+lnw9XIujrMLzBRK0O6Vlm8sZR9q+JW0rFneRWgw5kV/bzLBezrrd51cNP85u9
         PPUuy3AH+Lw6m9apM/+lInaX0tqZxIYqf8l9+k1v8JeWemZ9qDSTgRszwbrfcOPcEf0g
         flMdLISJ9lb0gfc/yy7+mcqd7G/iINtz+2HjnVcRCdgI3V15BmjSYmGWyIyoRPO/w23T
         4+0dqa2kBp5nxH+Kikh70/ZloQ2NlbbkdK8nzX1ld6FO76tbTRSC9IqoAQ6iiqNbP0WY
         emZw==
X-Forwarded-Encrypted: i=1; AL+hErFSfj6ocdwQwYDkI6RvWwfJPTTWtyDRbMobIoKcpBmyiMtersMoHIhIxOoXbTvun4NnvYecwMHPumsjnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESYLWggHg6Bumb1iUd9U6XkZeyW9HeC+zhEC3ZgtJLqI/FWY9u
	Q5qXZjjZdRp2SIw58Mv+wlhmOBJ2fB+H1DQ4WBqq8q//KBkqdR5lrk12
X-Gm-Gg: AZFdTZfoeMn7NWA7VPsPNsm4ldHRyYS0bpQQODjL61vI97tuIkxtTA8B9r3dova3uSz
	UKJvuLP0GZvo1z/uBHBbArBFH07lEa1GsOpoE16rJc9McFzMmRpURi/Rjl2d71H0XpMJX+cn38G
	UySQ8vidr6xeKkoYCW6EKMaiMnWZN7dHH493GBOZh0GxekBwPNTXcxSdcYCPO05jmDcutswjr8y
	DZdRKBxKqn6QtyN3IMz8+sDig3EAtbYgNxjvUc5Nw9SE6r9cOdZdz6HVAK8SVoltuXseh57XctY
	rLnE7jeXaZTh5s4uvQxdWwVW9O3YieVFAmwiYLWKUHE1X927OCZxuFTAJqMhe/H8P9cKL3GEnUB
	JWouoSK3HnHGuMJjZ/L+QN4BGSfM3KBvccPfqht1pdXFhjxl0TmAub3UYKNv/CoZ96nigcf2uk7
	bn27RI89Wvnv0dNCc7a4tehq8VT3Obz3RKygTa0JBufTXJGAebjqKiIm/vcTi/0WikPfXBnLdV2
	OSOITDjRJc/WximS9kfw3M5j/0WKouLsTrH/BOjJFPhK4zpWZAsbznAlxpXVpr9TkV3Trt+gIWU
	R/DhD0g3saqkjyP1c04YSHBxV3rkmbG622buUhNIxjr80OJw3hdvkiL5lx0Hbawe2jb2bVGMbxM
	dk5UWZKrWsV6FBkpdT75gV/E041sEjnTivHJEs0nFc/8=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1

