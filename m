Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=KW2hcCVZ+xmQunVRNlKe2cne//uPDxINb8ToSFgmrcFH/9ixrEEqemGC/uzx3M/6/Ihk
	 1clOg9ISAkKTMRiBXujaK1GERoOfVVgQu2UozzITgJDLYdGPJsL+tufjRlqynUD/moo/Q
	 S58JVQciMDJBZoD4fOk0LRRdKyLKAYjbie+sZrllSA8rMPGARlX7uYGYDdOLxKAwirrn1
	 IxJXiDZ9FtODZRxotKSVON1Cg/cH2eQnFHxH7khLnhSAjVrHsfRGBjv3Uq/tUwc+iicjz
	 41tHuTFGhzQTzF1AzK1NEzUDJHO7paXo6c35r2gGQvJB5LiVRik8IGIRcxRpSf4rSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
	b=Fv9PS/t67t32UITS4AkrXJRb/pnw5W5RFY4YO991fdzlWe/BPMrJjbhtBD8FNI9L+eXP
	 ejPi86ZHF1jXBKbx65KBgDjmPfbeLGpwRadugzCbOFZCboL3oPK+g1sw2nNWao2noGMMD
	 ahA6YnsmKmo+uI3KikidSmsTAK9Y+Pa+Wk0XCireI/QH84FsehIh0TpMO4JOOPCk1aioy
	 d1RBQKBkNq1DkN9D5eOPUteE4L3EGcFHijuCs+RwOf+RiC8AZOq72cux6NhRbjxkqvom3
	 zPoBN79EiX67HD2CQiYeWucvAADCXVmCCUjFXmfZmhu13GsvoNvDZgZZkOI5PIK3gaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pD3Ggw00;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C88D606A683
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 14:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C88D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pD3Ggw00
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so28408355e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 06:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469527; x=1799074327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
        b=pD3Ggw00zVW+j7rHEkYcOb3rPSnZXOy6tgf/xMR+I3d0wnqV8eegpf5xlD2XK4emRd
         sN5Qhfkgowd6vCEZS0rW/+tVM/yaPfK0jt/kaWf3pbkahXYgPK6f/99z5m048exaSBHr
         5ZjiWJ4L38rJSGyF8ymZq7B9Ix4QWCroxwsg95iLCOJAmFzEMX127t6Qc+geEJM+pRhE
         9PBIDiq2/JXO/KAbv8oq++sAr8TWeXpUBklNIHdYz97n1ySemN3pv35M8AGiLST5X0yL
         ZnlstkI9YbqzDGQujx4pQKOA7409o4z1hItAqJrIEZraSdcDkwZ8AlMZnZF9cWsdthRn
         eU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469527; x=1799074327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xf8j8zKI/NqHMT5rBzW3oobmjOrUMeJrCTOw3TywpKM=;
        b=qm2ijr5kkLSW+tqHid1yuc+ysOePwwHr9Vw89M1alozUyBclDdl8ZLCt7DPJVeba21
         DnDlXea43DghlIFervQA/PsjIAv7NnJ1z57tvu1JqPxYKwATuuDXAIOjwqu2j+YZdrI8
         aYU5aI7j3kxyHcQXoYGlcpm1/4ZZkpuBkNw4NiIms5OdtWR7Ae5yJABVE8E0yL33K3Ga
         iWG5SYMCDicZJEiIRhcrlI07yWw1CX4bZjpoeQh7+MIJXfDa7wxFF6HEQPrE+O9trFl6
         z08Wt9RlC7l73eBaoUzZJnSE5+0C7a9wrwyqnxV6QkB/Z/tDeK3VZlBb96w1eSOLYny5
         6xbg==
X-Forwarded-Encrypted: i=1; AL+hErFR0/6Lyluh50u5kQeRsIBnCGJtvfHgc0727teW+kR5SOf3Ezjrc34g+SD5KsLE+A2Wn1LHa3JcwCNbuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPbJEiwfSKurpu+cFQKjy/mXTGu5Qp3+xlRw9Arflg5xZUbvzV
	VN3BoEKZCKv51NWz8sJRKB8Oh3WXh6y2viaOkWmmgDh5xdkXGJ5rBxRcyNAuO1JXW4s=
X-Gm-Gg: AZFdTZekOlLNziomGRhocPFSIuwa10SR4KNtdBehMNGeIShy+Rh+jtTpeWYjCzwjjmh
	iC9Kgz8yUmEYxj7Fs8Z5wcR6n1+gVG6hrb/mRO+69jQO3gFLHErVRkpWOup0uFaNapErOi6AkeH
	abQd1E3leRDm69Z0oqFtA6ZBDUL8IYWAPoAUlxVySaoar6Axq4XOVA6yiVTJxngVpdUVDay/bnb
	Z1D4PzzWRmOXx+LiIV84C2CowlHN2OXWCUzp/XRGtOnEbiUr/Kg2MxkhTftlSpZAiLRq0HYrIDT
	pVtKiTlP6Tpb+wt3fNveTgERV3w6SWJ5kt2GFjQuEzQIeMvxcpw5rQVgh4uxvtVCJMuQD2d+eV/
	f493XaGnGK7FyLd9stgEXJMBaOu54GIPN/3fBZP6xw+iKMGDC2KbhfHTivwjFlEb95zwqr3mRdU
	6CKcYSPntUGmlmpvQmTGh7PJkoTzHhxdqhnuDB7fOrPu0rmSxNTHT9qpZj1DWXskMvFrDUBBJ2s
	coqDRC8aRJ/9ilg1AGpKkB+wtf8Fjh56q75ESE/4Xb4rEASu2fBZ+ZD0c3FeUL6bsDUkZarxpV0
	3lsL+aI8jwPQUECx5K2cZwBxMNbkRottyMbyLEFHmcdLo8/TW3PF3b4I5yL5
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr280780945e9.3.1798469526694;
        Mon, 28 Dec 2026 06:52:06 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:06 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH 0/7] ASoC: qcom: qdsp6: Add PCM port support and MDM9607
 machine driver
Date: Mon, 28 Dec 2026 15:51:48 +0100
Message-Id: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3cKU4gIz3YLkXF0Ts5RE86TEZAsLQzMloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loA+rvIrW0AAAA=
X-Change-ID: 20261218-qdsp6-pcm-46da7bac8816
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

This series adds QDSP6 support for PCM interfaces and an ASoC machine
driver for MDM9607. This enables audio playback and capture with an
external codec on the primary PCM interface.

The QDSP6 PCM ports are similar and related to TDM ports, with slightly
different configuration options. TDM is also functional on the board
I have with some workarounds, but PCM is the more reliable choice:

 - PCM is the proven configuration on MDM9607. The vendor kernel uses
   the PCM ports and has no TDM support for this SoC. It is unclear if
   all ADSP firmware versions have support for TDM.

 - Both modes use the same DSP bit clock IDs. On MDM9607 the bit clock
   fails to start with the inverted clock attribute that q6afe uses for
   TDM. The new PCM DAIs request normal polarity, which allows leaving
   the existing TDM clock setup unchanged.

 - PCM is simpler to configure for this codec: The DSP's short-sync
   PCM mode already provides the required timing. With TDM, the device
   tree would also have to specify details such as the sync pulse
   polarity, data delay and alignment.

Patches 1-5 add the port IDs, AFE configuration, DAIs and mixer routes
for the six PCM interfaces. They also expose the senary PCM bit clocks
through the Q6AFE clock provider. Machine drivers use set_fmt() to select
the clock provider and set_tdm_slot() to configure the frame and slots.

Patches 6-7 add DT bindings and a machine driver for MDM9607 boards.
Currently, it supports PRI_PCM_RX/TX with the slot configuration taken from
the DT. The Waveshare SIM7600G-H 4G HAT board I tested with uses the
reference circuit for the SIMCom SIM7600 module with a NAU8810 codec. The
codec uses the PCM bit clock as its master clock, so the device tree
specifies 16 slots of 16 bits each (PCM clock = 256 x sample rate).

Only PRI_PCM_RX/TX have been tested on hardware. The remaining port IDs
and the senary PCM bit clock IDs come from the downstream msm-5.4 kernel.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Stephan Gerhold (7):
      ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM port and clock IDs
      ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
      ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit clocks
      ASoC: qcom: qdsp6: q6afe-dai: Add PCM port DAIs
      ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
      ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add MDM9607
      ASoC: qcom: Add MDM9607 machine driver

 .../bindings/sound/qcom,apq8016-sbc-sndcard.yaml   |  95 ++++++++-
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h |  15 ++
 sound/soc/qcom/Kconfig                             |  13 ++
 sound/soc/qcom/Makefile                            |   2 +
 sound/soc/qcom/common.h                            |   2 +-
 sound/soc/qcom/mdm9607.c                           | 215 +++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6afe-clocks.c                |   2 +
 sound/soc/qcom/qdsp6/q6afe-dai.c                   | 161 +++++++++++++++
 sound/soc/qcom/qdsp6/q6afe.c                       | 149 ++++++++++++++
 sound/soc/qcom/qdsp6/q6afe.h                       |  15 ++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c           |  47 +++++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h           |   1 +
 sound/soc/qcom/qdsp6/q6routing.c                   |  66 +++++++
 13 files changed, 776 insertions(+), 7 deletions(-)
---
base-commit: 15f4f7a83fc9080678d04991e00865fcc5fc3535
change-id: 20261218-qdsp6-pcm-46da7bac8816

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

