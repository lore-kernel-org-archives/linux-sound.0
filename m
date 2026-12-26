Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244032;
	b=TGri7LzU1OVRSWVwnFYyQPw8EhVv5yczsGC5sHUM9w7aY4WLVjHSReubeV0iFyC3DP5F
	 cEEkroz8Px9zN1UlNC9Tgx1Kv+qfib7pGeibK1jbte5X5eKhv5NeAl3squBe/Oxoqg1/Q
	 8AHweVfLHpbNtUxRn7iPllmUYgkM774xm2F9GjYaBtgYN9+QxM9FAXwD8c72FKd9THFVS
	 jRa+QkI3SGB3YGQx99ndBa/1KPGX7/eGi0mVyiwPaxc52mqwT4paZEdGtZrGhAndsrtkz
	 JSzcnJfHMbqK2Ekme+7IPNDOGeJ+AKSdZEEBAGRybpdar2ays8PBgnVthSm8vYIVayQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
	b=xZdKjHPdP1lKIaEsSlRStmgJ8+eu0IX6uMRF6JJO8pfiBXzrqMlQskp8DBNaE19skoNJ
	 NzVAdLyFtFWUwu777Av4VK0Fwf3TDM1HFKM7BANBIzqkNVg9m2Or23XdlWRa1SjgxZFZz
	 ADjvQSy536C7BkTmc+kJYmdOlRZ5SDcAYK7+wVwYODLUdKZQahotBVKrY+6w+CfwszUGc
	 Hu9Bp3QFt76K9v6nkPgE3HVseImDbT8Bd9gBSZjZVlyhUladYDmRMBxeVZZL/cG1URSLn
	 nHongNaqRSiL2387fQDYEzEtzhBhjXXe94uNdnad8Jie3N9owKC1iW6ZNIBOg21Okuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj+F8tx2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BBB606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj+F8tx2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so26563005e9.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244030; x=1798848830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
        b=yj+F8tx2CNX6lJyiV+dVqMs9U89oG3wrmhHPROG/f04JH1kYQOsClqxqJWIjJz6CGn
         pnOKtS89XaK4pHa1g/d0ZlYQx9WSoHSI49aRkplB2vcC2kX0RAZawpeiNoMOY8jCwEJe
         7hfftETanJs9g/5KUz1++pDtkkdpjfPmecTs6756+ZWzX3aiGVGGk5Jb8YGAePs7yuNV
         hNJ2qpeda2dUE9WuTIWIavTfumFYGgdq66hTcQL6bggptPhggPPTzHoeiYARFnHJxMqa
         BUbllXuugSKxSIMB6oOKJR1wynlfWr4Ed76yqkNnxGKLPI6szj2RBz7A77KfHcK2EFuG
         pZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244030; x=1798848830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1WmQj2QDZH5F38e3uz/36kFxD1Io4XL6BWu5BwQllM=;
        b=gsmORCiQuxUcsTWXjHiO9xisppOZN/JAQrirpAdbsbMtAWQI18WxE0CH7LfvBHH8/Y
         bmUeVEUtL6OkBarym/F1ddUwDaoLnSk6mtwKuy4BWSWCLnL+wGtvJuwzzUAS9jBmcinl
         xUdrsXGQ4UnKyue7NNpmteEMC8AZsWWiIzLqM6UHQTOWqLDlWksZSdvxw0hrsCDBJKzC
         41I100b7j32eNemMOqWCMniNe4KHgLS6PUBXykYDpXHLIHLb7fD7s51q9vaBWbEis+YV
         cIucu/LMjOGrVycR7M8GqR4UvL0GFzW/tDf/MohTIaaykfxCceAKn1lNuWow4XFbNCWH
         CgYg==
X-Forwarded-Encrypted: i=1; AL+hErH50PfnL3qeMVTAnVCm9j+Jkf+g7FLABfgIqJsNpruiP/IWXonqzFDUwenDYSFA2mOxr73KYHKP8uJjfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVN35nMc4kodsZv3fKAdzJ7l/AK+ssfUd707P+woHV96euGUnM
	Jt2G7A1xcrYLtFoRJuLNplsECODPVM3MgHLbeibjSkH7TC0jtNC7uqgQ
X-Gm-Gg: AZFdTZf7v5tnw5F52S+SmQmNdbdCmHmF+5yPI4lrhAnhlzUzz3hR9HnBvfFEszO+Ezz
	DQSZZuwnoZF9RG9QvtFz8F8jz75751rGDZlZKo69Gecknktyohm6LOw3didpOX+rDH+LHWNdauD
	4yUP5WSsiOwczAar+AgJzL5ysg3VrHdt0mExCqDuLxFvSrYQPV9lrPnyufJtFZXlbzR17PvGvuZ
	UBrKjHG4MjeTcT/CHxm/WdrEKk3xxH9mL3YsdElr695fShbSUfr6Y27K686zV5UTBQf94csRRHm
	DJnOaLdJ11pFsJ7TIuOTiXhPTJqbcukX6rvpcUK21HmMHGye+ki0DoJt8WS58OmCWqxUK/NxNyb
	cyhFk7T+0Xb+KWEQTX0S3A0anfx3h1Hj24nJo9NzDoZgH6XGBzcX8ZfmFMi7EHh/bbL4lp5YAfT
	IqGsAfaUau8Gj4BnUGxsUJt078M+FK6Mu8228dNmENUVjVQ76D/JiehLW0kzLWtSL3Y2dcG6uN0
	VqBT3+nl5zOBidKDSoZ3NAvAa3/C1gAz86L6DakpxocSYf+2GnKKtadbJO2zAGYVshcaYh+WFWw
	H8DkAN40rkSD++la98x1w1Un7W9M1dDGnL2Azehv2yhBwcs87DOAgOWmlNQPyri2TcPATRD0yEM
	WzmyiNnkK3hJ1uZuI0z47LMt1RG/n0Dey4Uk=
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr165833035e9.5.1798244030422;
        Fri, 25 Dec 2026 16:13:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:49 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v13 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 01:13:31 +0100
Message-ID: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier outputs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v12.
https://lore.kernel.org/r/20261225223707.128843-1-mauriziocasciano7@gmail.com/

Changes since v12

Patches 3 and 7 changed.

- Disconnect detectors before their jacks, including replacement
  jacks created after the detector. Check the current bind state
  on each readiness test.

- Halt the DSP CPU before removing power. Recheck the loading
  state across both SPI lock handoffs and start the CPU only
  after a successful firmware transfer.
- Complete deferred bias shutdown before replaying the cache.
- Notify headset users on cache restoration. The headset path
  reserves bias and cannot start DSP hotword capture.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects on
ARM and arm64. QEMU covered jack registration and power changes.
Separate tests with mocked transfers covered jack
recovery, failed bias writes, DSP cleanup and amplifier failures.

Tested the revised switch and codec on a YB1-X91L running Linux 7.4 with
SOF. Two silent s2idle cycles with the jack empty completed
successfully. All three amplifier enables stayed low at the
post-resume checks. With a JBL headset connected, microphone
detection survived s2idle. Each play/pause press before and
after suspend produced one press and release. Insertion and
normal removal produced no extra key events. These tests used
no audio playback or capture.

During earlier partial withdrawal tests the TS3A227E sometimes
reported key 4 before removal. Replaying all three traces with
both the base and v13 IRQ handlers produced volume-down followed
by release. This series preserves that mapping.

SPI hotword operation and legacy SST were not tested on hardware.

Sashiko reported issues in v12. OpenAI Codex assisted with analysis,
implementation, tests and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
