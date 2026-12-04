Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399605;
	b=LuDnl5HPHJcUzrlQObfFdVN/gni40Scyc/Xdg1pj18iD7hls029dfnmsUXbwNrT5SFYc
	 ejy6/v0AaWpfHXmOe6FczkPLBxEHg4BGXK0s1W499yywZ9SAJyyO/SUjwNOn9CvR8wyr2
	 MABK6XVYvNyTE2XQUzQZsoYYiux1iUSjgvpelWMrUlOtkAFVbmcuiTxuxLnoRtpkGV53u
	 I0GWzZaxKWzUGV8giU1nivDgl4enwF3Lj4Mjwwe2ShgXMAhEaDS61/psNRupTqesPnGu/
	 OvngTToxCxcxy0J+r5JPDWSdvYM13cda9YYvmIkZaY+1KMnj16x3pqyT3aFZPYfYgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
	b=HWO2icQ4QlBTzEZoFFmlxLzM2bNUZBPjmV36Ar0dqWjBJ9O0aJq9Z/HEtkrcluC8/Jyw
	 h8pUGVppevE7NQxDAoc1s6zsjRprFkdjpzI7rK7YnE0F6gOx4Shu6JutAQY52y6bveJLc
	 Y1PCTUDitP0lko0BwiEYBXMKlDzUfbG4GleHOoBq4kcReQqPw7u5Ca5gldoQgZRrjqDxK
	 Ddnb3OEhkNQ1qVR+wwnhvIK42DoqlLsJkL/DU00VrxztZHUDXafKxlpoM3fSkg2APzMjR
	 W6uvMG7pQ4FdhHAa/Uf+5dUgXDlPwEOf8o/if6ndjjresjIDY40NWrloUmAoGrd+Weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=igTLrYVQ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC35A606A32F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC35A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=igTLrYVQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so1024342f8f.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399603; x=1797004403; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
        b=igTLrYVQ04+Wze2brbdlmtgj9tK9BbHAP3RzDn6SmUzpc3l5DMxH7J7gWmq3+amLDM
         k6xCurxRJ0R7TszXrU4d/PMDYDXBZ1trpD+vqWKF0Jfg1RoQ5KwtY4EHF98+3xR68YUW
         dwwH3d1fbbJ+CrzBq51Z4cS7OXwzEVy51YQi9MvTq5XTlTwRMfUyzzH9N9x/F5vpDuYw
         QmkIlkVebQ6cp2m1z0PEa8blduwDBf1ZXO+4nlv+1HtZF4wt6znAglcrNa7I1X5fUcmT
         6dvWFniMfqo5RmHk1CtRRD+dVE/lwz1+9NmDT6aVR2fRElIG//C/oS20kKOYd/mYUwHj
         Rhlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399603; x=1797004403;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
        b=ZWPs7KD+zdlpXSunAfO36GX+c5qKXtMdq5MPzvXmoetwRI8BMDj5RqlCpBxqAETZiX
         DsGODA5lcoQqoZGGHLMILwcMtRBf8pRDUjlCE8XLMl5CWo141wkFPZFyJ5ZUmx3d6ikV
         R0agwLxUL3KjaDzXZJRoi88GX5z9BHXASOHPrzahiTSQaZTVeZoHiUpku7YbDPBP5gC0
         hkZA3fC48G9Rj8rx4Ff/dQWV2cBz/s6bA68PYuPVz8o1rPAfN9Bpju9UNCACi2mXunop
         v9GuwUFbm1nYq5JW2Kcq9hrUmjvFw6J328nKqU9TGTiQ7SwHQky2NRz2VvoMm1OiGcLK
         y2bw==
X-Gm-Message-State: AB4q+uHsVnhUV2zvsHms97qRNOkqwyJfDZynNhVCFByLE+b4v0iaVG+5
	RuAiG+I9DqzITea5aD1OGtyAU7+cFmjKoYDmhH6jF05QYOnzRyF9dXe9vNxKPIxgXtTh/HEoJeV
	YFdkS
X-Gm-Gg: AZFdTZezK74ul/AOj/wzrXRiR4jB+aBgGouxv79v5Qz+tfEX5gSakiYabU+jz8zdkSZ
	+4/FcnD/bUdpdo7Q9Z6yYuOspagFdPmfHKXpn9MRzzXguO3xZ43zqViOACbRUOuoKkOQflFK544
	3g68CiQualU5C1O3wqMUncjduR/RcsFpB0qsDJKoJzAPzWOJO/C/CvuioHhbDhGOZYDAZszaF+Z
	jQIzxNkNsGJ6CoOckYCqumDY//3XZkkqcs0abV/Lyts4/uJyV3dXq/3JoHLV6sm0dSw+uNntEjU
	TxKm8HcdoE4ZyERMi4AvJ308i9B1U0EUn2hcRcDDZB184D5+vs/Y4ezBPSIQuC/ZkGWLAwEbNy/
	mdsefcJVAvexEOaTKOuWO6cIrKBEnCpY2gxwZa4yPNdRLFG4oHxnqJGfOg7Irbht7MHmooE2C+A
	BahC+jB8aeGsDwW7kHUs6J+1Mh+iWJ7lpC8dUIlRSCHawAXY8bVyDiIPt6bWX39HpzVDmXo194H
	vMfFS8Tl7bs0N/7k5S0f5sezEiDmFmx9NBBjxdnbAhwB2Jm8VFI0oQ8GgSUAgCGsN8ZzP495Ath
	Hz5NNEDbNPLMAL+KQ31BoE/Z8rGnH+yP4C9pK9wepUtJbHUqv3pR10VYRBhkjhU2HVwmClk=
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr5226062f8f.19.1796399602925;
        Fri, 04 Dec 2026 07:53:22 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:22 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 00/19] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Fri, 04 Dec 2026 16:53:08 +0100
Message-Id: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAOThEmsC/33NQQ6CMBCF4auQrq3pFCjgynsYF6VOoQYpabHRE
 O5uixtNjMs/efPNQjw6g54csoU4DMYbO8bIdxlRvRw7pOYSm3DGBQDkdLaTUdTfalEyigOnSii
 pC55XSlYknk0OtXls5On8bn9vr6jm5KRFb/xs3XP7GSDt/vABKKMl1LkWUraNVsfBjNLZvXUdS
 X7gHwIvfgg8ClAVCGWjmRbNl7Cu6wsNPtGGBQEAAA==
X-Change-ID: 20261113-topic-sm8650-el2-c6caf4237ca7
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
 Sashiko <sashiko-bot@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5998;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/FKT5hhaaC+3XaWzY/25oBU6atD2b8qojSId8teLC6E=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHpClUvYDENY1vQwQ+wtzeB96BsqpHJl3G2JZhf
 nEOXYeqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6QAKCRB33NvayMhJ0edoD/
 4lSQtW4adf/y0m5ywY9xnvikC/MXy6n0/SlsA//7pkVbRWNhKBjmCuut/w7ZvJRK1sJjoR/XRiXBqa
 U5UPqDhgg1DvAVKzytQ2DP/WQT14RPOAz0byabjwIfLG3fORggBldiq6SpOq0qrrRjW74pDr5lk9XM
 GuPYa8upxBf6bBZCbeSRD2CLspE5zftHJTnwJeHPwhYsoeTc2GvFI4tAzDsVKarm2C9yuHycrPI2O5
 7YCncuO9ZeKqAzlhl0sokoHsyE5krezzISeeV3OYOczpBLe5PtvNLkPJJ1c6s0AC/e3nEz/jeJZnFa
 FnKEUN6HzA56Jwfw2awocOnpmhhGONbDJqrtuzbMcvv3ej6OjAgotj96vT2mWJ0UlFp/74rzFAr7sj
 zQFErryyVjcU52JjTNT/Z4V792wErGWcFM027TZTEpxg8RRdwLCAb4bo1mtVySMPy7tKA3hkRkqna8
 X+xuKjhC9MHW4A80+CtbiEOVQeyz7SSpNklHxjwY5i9gyTJCWpUloq9SLBD7V+SCLP6qavBNJ190yR
 SHIystLHn2p1RhTDnJ4t0pJO46V1sRnH9RTPGcQycK7f+87DDVE6Nb9dH4LTKhs+hPvlveURae3GA6
 21FbjoVy8wokmOpVpOE7YxP9VgbZ2vLNzxULbB4tNAfeuJZ0Vr2FlJUC7DGA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

Without the ADSP firmware, the LPASS clocks, memory zones and audio
controlers must be controlled by Linux

To support this, the series introduces the following changes:
- ASoC LPASS core: Prepares the lpass and lpass-cdc-dma drivers to
  handle multiple LPAIFs for I2S ports, allocates and maps LPM buffer
  memory for DAIs, and adds support for the optional WSA interface
  and Senary/Septenary MI2S ports.
- ASoC SM8650: Introduces the SM8650 lpass-cpu variant and allows the
  sc8280xp machine driver to be used with lpass-cpu to keep sound card
  bindings working.

The patchset starts with 2 fixes reported on the v1 patchset by Sashiko.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Rebased on next-20261203
- Return error when fetching wsa irq instead of -ENODEV
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-v2-0-174e159f0f69@linaro.org

Changes in v2:
- Added 2 fixes reported by Sashiko
- Add WSA regmaps callbacks instead of reusing the RXTX ones
- Fix irq disable for WSA like it was fixed for RXTX & VA
- Check IRQSTAT regmap read return
- Add missing LPASS_CDC_DMA_WSA_TX4 case in lpass-cdc-dma
- Only enable mem1 at first for initial WSA support
- Fail initializing lpass-cpu daiops when no I2S dai is registered in DT
- Add va_enable along wsa_enable to check if VA dai is registered in DT
- Move MI2S lpm prealloc in a separate function and handle VA clock
- Use proper offset for LPASS_CDC_DMA_RX0 and LPASS_CDC_DMA_TX0
- Only allocate VA memory if VA is enabled
- Use correct size for remain LPM memory check
- Use VA mem clock if MI2S uses VA LPAIF
- Check mem clock set_rate and enable return values
- Add missing set_bit(chan) for rxtx and wsa channels in sm8650 lpass
- Use LPASS_RXTX_CDC_LPM for lpass-rxtx-lpaif
- Correct rxtx/wsa dma channels count
- Fix reusing the sc8280xp card with lpass-cpu by detecting non-dynamic DAIs
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>
To: Venkata Prasad Potturu <quic_potturu@quicinc.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (19):
      ASoC: qcom: lpass-cpu: fix RXTX WRDMA current address register readability
      ASoC: qcom: lpass-platform: disable the RXTX & VA DMA interrupts on stop
      ASoC: dt-bindings: qcom,lpass: add Senary & Septenary MI2S ids
      ASoC: dt-bindings: qcom,lpass: add WSA RX and TX channels ids
      ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used
      ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS
      ASoC: codecs: lpass-wsa-macro: handle the macro & dcodec power domains
      ASoC: qcom: lpass-cpu: get the optional codec_mem3 clock
      ASoC: qcom: lpass: add support for optional WSA interface
      ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
      ASoC: qcom: lpass: prepare to handle multiple lpaifs for i2s
      ASoC: qcom: lpass: add support for MI2S_SENARY & MI2S_SEPTENARY
      ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
      ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
      ASoC: qcom: lpass: allocate LPM buffer memory to DAIs
      ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory
      ASoC: qcom: add SM8650 LPASS CPU driver
      ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai
      ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu

 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  |  74 ++-
 .../bindings/sound/qcom,lpass-rx-macro.yaml        |  17 +-
 .../bindings/sound/qcom,lpass-tx-macro.yaml        |  20 +-
 .../bindings/sound/qcom,lpass-va-macro.yaml        |  13 +-
 .../bindings/sound/qcom,lpass-wsa-macro.yaml       |  29 +-
 include/dt-bindings/sound/qcom,lpass.h             |  24 +
 sound/soc/codecs/lpass-wsa-macro.c                 |   9 +
 sound/soc/qcom/Kconfig                             |  12 +
 sound/soc/qcom/Makefile                            |   2 +
 sound/soc/qcom/common.c                            |  45 +-
 sound/soc/qcom/common.h                            |   9 +
 sound/soc/qcom/lpass-apq8016.c                     |   9 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  48 +-
 sound/soc/qcom/lpass-cpu.c                         | 463 ++++++++++++---
 sound/soc/qcom/lpass-lpaif-reg.h                   |  51 +-
 sound/soc/qcom/lpass-platform.c                    | 501 ++++++++++++++--
 sound/soc/qcom/lpass-sc7180.c                      |  10 +-
 sound/soc/qcom/lpass-sc7280.c                      |  10 +-
 sound/soc/qcom/lpass-sm8650.c                      | 653 +++++++++++++++++++++
 sound/soc/qcom/lpass.h                             | 199 ++++++-
 sound/soc/qcom/sc8280xp.c                          |  88 +++
 sound/soc/qcom/sdw.c                               |  42 +-
 22 files changed, 2071 insertions(+), 257 deletions(-)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

