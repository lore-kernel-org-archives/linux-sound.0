Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624423;
	b=4N2T7ksutt5MchrALKFbVcRct68YmDaNAfxeayaCyYrRrCWRdE2IeQakSOuBTM7hlZbj
	 dzqB5Xn/QrYo7Mv5udpKjz4SIbxWDzRmJM9V9A8OYNqZ6SQeSCxfw+KaIhYzUJCw33Yvf
	 1ZKGjgTLmREUalbooZw2zkdQkEIeipzdMtbQJTBBI1YwxVRFBT1fQnMkJ18mMoQdYYYMi
	 XEqmPgvWYyB0jMWChq09qXVbsY9sGcVGAocoqhu+9X9YI2DUTGb7AO1HWHCrGZbApLcHb
	 FCNuNBVKHm2Kd7dnuyY/0v60KsHxgG33qEgOB484pdG+7//nU0mAfKNy/1DAowGe/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
	b=XRieO69YOUaPD5U8vGTyhMgHMUEeCPxOQVPZFj/pB6FD9CtSda0coZaOUztgTLZnDtPe
	 3ITDSahHPDC6bPNgN1X1e4EqopgHsh4OSQWXpW5ZkawZGPSkO3zTsPECwvF4MQI/j65SG
	 ZnVF0nhgyz2mBDrbREbwGh43c3CCsoStysnVTiPrBTyjIs0idXUiOHdU1rtuYl0mJbRUw
	 KOW7BfRdFElhvOh6tcQqGsfsCzIajxjxYerOZ+OIJwfjDGUn/qe6C0TyJN0qlWyW/FToM
	 hGFp8Wp7Zg7F7740q8ncdRh4CCW1PEB8VetSoINHe6rDMzElXx60ZTD81rhUESf6KyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDMVDOHX;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0E5606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0E5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDMVDOHX
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2155338b3a.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624422; x=1799229222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=qDMVDOHXey7Wcv9epLr3vrDEoW/GQyFjI5F4HPULIUguaolW/kPK6E14Q4rDUEqv8H
         HeYa0LYa+s/Q1aD1eMZOyjhKiR5b9Htmlbw7FhRf3wUmDwzk8chF6cY2N4JarvAIOqJC
         JOOp/DTpJKJpfGgUeN0h8YVt4BZh6ysm11xx6a4afMQdPGuAF5bC5QaWU+0KbIBpqgsz
         bf/nQKrTQr0SuhiPSj1EJW2dXsFQmt5o84N9M3WiiVjtF/9xrHY+3iBmcqfk6Mh2iD31
         RGdbAykhcybmufAVB9rCzZlA1JNNprKeMkb05y85VDZ5ejqPzMRf1Te1v6wigv9zRK6t
         Cz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624422; x=1799229222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=aevznZCcKPuPXDoPlmNI36ghoum84IHMqy4qmZLpzI31+O0GkNKzflkjUmnau7UaXD
         CNBVYq7GTYnxtUslNQklDjwXdRwDETPsTGxByG7x72y+H/J78gKuFnXP4VgtYXTccAgz
         XJLuALIKt5Dy+aQ3eg4aGRYB8z0FvwCT9EB92YPWykvPCoTx8K16mMQKsY1eLtvfYzxZ
         C87smxbsLgAp0B7c7mTIjIqoORh4PTMIB3hKo22m1qy0TD87t08JTr8Xsf2ne9rBBiai
         aphzMRZluygyDCJzCeB+tTTVpbMfCwvFKEb2WjhMFP+aB6/B3TiM/NQzwMtqMAgTG2Sj
         7F6A==
X-Forwarded-Encrypted: i=1; AL+hErE7+QOkmm86+T/bXSJkLNlzZZYyiC7cihqQ7YFwzQHsWkh0erRrHVZ484Xo8/FanXhJKDWw0zoO43hCjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgXnh/nq9CbPha1ecaUijlBi3R1fNule3DeeuwltGTyZg88A3L
	wQ4SDdT6nmNWegIoriU/tbfUd5aiEHbdvHqC+/8Ch0eofFLaJHgSGO20
X-Gm-Gg: AZFdTZdLN0EBztT1XhIztKNCPIfsbsvrMExO/KI/sjhtj0LPiLC0OqlG7DJxpXhgSzu
	zC3AEkWx/FK/Jsksjg/6YWi86wlyk7W4+5P/Ho7M+5EPPkcehK4CTvwP3fXXwKW0rUwDd3/0HUU
	IEGa8LOcfE1OETeC2vDOCBaI6jnQNuahKE3M+IAP5wDLo7fC3IrqQGwh2uEg9Kz5TUhbonJtDaC
	Nwk82Gj5Gycr/IjieZy5JpNP6y0PFrnk+98uF//IBkZZSSdQk6SRTdqGuaj/smSHz2aBecbFMqQ
	s+NeKUyxUa+khG4pNH2R8QPic4cPjcFg0QPGNpvIGGJDPqF9Y0GIERrpun0wzv5PEHKNhko4lwb
	IU6ISVBGybJZr7l+OEnijHfy+dr8JtaSKwFjtdAHeJ+9atDH6cGrW4S5U890mVSIAnAfs2evr2/
	s3xf6G+qDPxQc9FlK0vARkBG2+el7erEiIO3FzYd4NEJVo9l59WkW4T1ZLXsnyLq0I1sKhaZbSl
	6W/WJ4lDyp2NSlQjcT1kzj9ed9IcBVqok6Vi3uCrRqEMomBnxo2WpLUxgewwG0cxwVzNbm4Kits
	xd9O0PC5dmc8lRy2nv2buYtIHhaxccBmqmVyfTvUHRiI12tGeHvvYloRAAN12MK3A0tWxbqbm4q
	4JvbSx0h8U9h9rnQc5qYHisezQa1f4+58a4Fea/oUOayuXFCl/vXsFmSrrVYKZBTIgg==
X-Received: by 2002:a05:6a00:2e19:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f274d70797mr21438629b3a.24.1798624422114;
        Wed, 30 Dec 2026 01:53:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] Fix audio sample rate support on ArmSoM Sige5
Date: Wed, 30 Dec 2026 16:53:10 +0700
Message-ID: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were configured as 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Best regards, 
Phuc

bui duc phuc (2):
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0

