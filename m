Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687097;
	b=zVHyBmHMI/GL6Ge9Gtr4VXcQhCcORgcwh3XiStuL39LW73NQD2XrNmOVCRuxWT+/PpUq
	 DiiMIcz7Py1IrOyicIB6VPgmoRf5y6JqNcpVvEet1qJTlenAWbb6Whn8BmM9eG6VOur1E
	 9JRU6P2mnTguflAJ7YYSdkKn4yuCoeydjxUGYpHmuNYusQO3fI6WS6m93BMSc/RrzGCZ8
	 9Pw/hDLM5/JnxW+3t5/c4m0gRJQ/GC9UdSAs/DGzh5XTH4/UMfk/fYqnrbcyTcboJeKnl
	 4Ttwf8KQxFyZQ7i3SVDFI4qcWmGVqlOKuCds9gt5gd1GX1FQFmHeYU5TxNlUJ2v9lVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
	b=t8vKR0sO6lEADVbAEIyehc6DMezsXdnEcwRXaEm9j0i+Mz4xXdf4dnrsDdXcqelwPZvo
	 KwvZsp3s67w3z8T7SLPRGvoAGBiKYngkPXDsY9uTEFtbDclkK8ZW48Z3a0nAMnxUW0phX
	 +ozSidFKfgYAGx8kdKk+4R99oUBF/iVt/gR4V6KCRkQwnLLHbrHMpksGkQcEzcbSbZlWe
	 tiBo3uwqdPtcuRflli5fEt3JMe3DAk2Z3v8QMvDfWW99C2gRoQrCJ1RRtq+f6GiIqd5UX
	 VwpAcAb8Evk8WiRtBj0+RgCRM68+ILXs90QMhHhLbGYnAVxReeRGZqXVJQkWhM7YE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wOc/P/Bd";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D83606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 03:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D83606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOc/P/Bd
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2da990424so1067561b3a.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 19:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687096; x=1799291896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=wOc/P/BdIRjFgyKuVz8p8Y87yPGeQEdAt467078OMQVplnnoOtM4Wz7zrErNhiO2dl
         0ddIMeG5lTa/c4ibN1sLQg9UEjj8b/6vwF29O825SYhoTUnkQrGw4Qp0pH8XFYWJqXgy
         9yptR2S/fP6+yAavdMWPUAConwNnFt2lH2q9K8DKVQqc7jlJA1taPItl31IAoVB3pRDm
         1C38uDOsPa80WRHmCePCMdhuHhQSS0RoS3uk9eATpJqOQ5Zf7mJg5OLmrLaQvaQXdM5J
         7SZx//OnXJzQuSlGNU2iia5B8Z7k4Kp1NXI2vcWxwEgtJubcxhtTxkLKmL1ooxBaIHjd
         kadw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687096; x=1799291896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=hr1bSMWSwz3tHDbI9CkhhfAV3sMqmh3eSVA6b0tDFUMJbw/VEwl8KFu2aE7uaYamKG
         SITWwpMg1/XfdP/8Pg7yBqb/J2aEBs6ZiBGjZM7PzHrrjFRjK0714rPHOl2hpzzoWu/Y
         Hq1Kze6/hGUs5Ip6S+HLoAgu4PtOldn2+5jyHT6OKvNU10nBRYSTmj+w/SV68qWe2GX7
         RLOhUuiSehA5U2DFaj/8l3Q7c833pVcZUkD7VReL82ljNYOS3Fmgg5PL/LqZWNEuEkuw
         BULDW3XFwoWgwQlHGRd0YmEGXp9yulb8h/4t1vEotiAK2wCoUsncu2U56ungUfjHY0gZ
         pAcw==
X-Forwarded-Encrypted: i=1; AL+hErE6ZRBeIenBRg9tuMx3QpKtEMpCDYElaIveQ+mDuTCPHAPG2PFuIfZRDvk12NhbIbPOYl8h+xPdEYdKAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGg07/CdcnhKNI3xW2vWoNbsZDbdBVb2H2lnzYqBv5iCfIwItr
	barWuDwKfP91tzx576GP4iqlfpY0K60J8tEHg/FmnjVTd3gsjSXxdJEv
X-Gm-Gg: AZFdTZdwILzMByGM+jeQwC9SaZgI3wkwTg2jajzOeH/G4F5uFhn0U5EDtnkgtustuCF
	RvslJZuGR4wNH+ENlMjbHE+k1rfbQraMBZT6W3ZCHOGpSbBTyjZDpXHNeSNwpS0ohvwB8JjjKBf
	0nHfY9vCoXb+RhnYxSJQDnAnF4wLWlVst44D9LDOFrZgybt7/TWXCR2CQzrcj6D/O03OrQ9DIfc
	UJjooK2747GQ16HGa9VAiuQPtw1GScnTipwUJNO/Tx9HA2fkW59E3+lIZvWtlelEPXe7QaMa8kO
	3SEzqzdLnyQcZE6S7dxrrDSih46bAvZeyzLVUjiBI0wN6iSbzqLLcdXEjh1w6CCd4ZhA5ydsYL6
	ltcj/bJ9a7+Dw6EKno9Pbo5JFRqCpzAfLjffJ833E4hpAR3FCbrKSP8fxn79Vt4tXMUsou+WTH+
	nq3AMdVfzXq0H8BNeszW3T60co3rgMVrr6nddF0CiAoNJ3wKrwGX5+/pYG0SwiuzsnJISOSyQgA
	+GEsjnZ2He74DcsEnylZ0G6bbaDNjUs7UYjf0LHPhdNdTUjT69sz13f8lIrpKqch+GULmVV2Bez
	jooShQmIOHGKb4n/Dc8papRCt4RtWGqxoF13oiGyz84ZcKF4QNudsKMPpXTZvgoNY4VKA++6YV4
	DuPzvUipFl7mMotWQHqGFI9manpliCO6k3Ia5yJmweFJUaxbnu74C8NkuthZ7ZMNuFQ==
X-Received: by 2002:a17:90b:4ad2:b0:3bd:c18:3c57 with SMTP id 98e67ed59e1d1-3bd0c183da1mr1116803a91.10.1798687096183;
        Wed, 30 Dec 2026 19:18:16 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:15 -0800 (PST)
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
Subject: [PATCH v2 0/2] ASoC: rockchip: Fix audio sample rate support  
Date: Thu, 31 Dec 2026 10:17:03 +0700
Message-ID: <20261231031705.261930-1-phucduc.bui@gmail.com>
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

There are currently 19 Rockchip DTS/DTSI files referencing the ES8328/
ES8388 codec compatibles. The same issue may also affect other boards,
such as rk3588s-roc-pc and rk3588s-orangepi-5-pro.

However, I do not have access to the hardware for these boards, so I
cannot confirm which ones are actually affected. The issue has been
verified on the ArmSoM Sige5 board.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were negotiated to 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Link v1 : 
https://lore.kernel.org/all/20261230095312.164558-1-phucduc.bui@gmail.com/
Changes since v1:
 - Reordered the patches based on Sashiko's review.
 - Updated the Fixes tag in the ES8328 codec patch.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0

