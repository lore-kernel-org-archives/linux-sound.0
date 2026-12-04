Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354253;
	b=HVjKY6pFaNClc9XdAyyg08vOBwHrxLaC5alkSC2nC3kRYFEhhsoQrbG7HMbjkd5ylXt6
	 tXlm9dlHqtxtBGKbQpryiBhWDXtDoMDpG3BMFKDKFd0MLare5MdtEvSJDfWcqXxRSJwcP
	 iQSS5UYfw54sh4j0DzJzy4aP570oeck3n/HD/HNL6OV0yefHqA+O4YGjEoBNFh8sKQX7o
	 xOvBexaQ02dwwVcVHt+4EsXAMQJEpPXm1ponUp2SPpu/MGiFE7r9nHoNqkyg9RMVd3l7C
	 ElH5ZRLwh20o4TlzS7QWWGsh35C3Ngs6sFPhFC7NX4iKlE/9dYTLBKbANi6BAGCW4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
	b=NA4s+uKBv1wkM7hyNtqizmdMyFivOgAeXvRcpdL0u+bl4Go0MIQ+4XSS15ZEjl2VBMJE
	 AbU5ugKpFKGXmnndgBNwBcW9Fua5W6utnT/88/f1jNq5D+XIIIdgqYwEaqayMA0qGnUti
	 4/SarHX0OgsFXhGgvMh+VnxBFkKGvTngRlIycy67PYQN+d+jh3ICoYEYPsO0VpGiVApqF
	 aTDEX1IBWK6ZxnFTkfqzJBLKenMvlhzhjQF8LN+5EEjW1dcvn2Km5mtalcglP/AuJ07ri
	 Gzn4g8qXLrwo2d3geAG3NZJMsx4aE190mW+VgDVK1CrpwYaPU1kuyCogPnPpebaZEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azvSQy7E;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84500606A32F
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 03:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84500606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azvSQy7E
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so202085a91.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 19:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354253; x=1796959053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=azvSQy7EHtr2GQOLZ/1BKnc4N626jJCG8drAPfUKDr+eOP26FEYhU4i5ehEiGWOEsi
         YeFGFOLraiKLSNMutBks9miL2c6TgrEqOUbwc06jha1Cd0pJ2EMQQenph8MshftDfJ15
         i+Kvus9TnV8plbhEedBdfT9uyvaMW4x/i8jCn2dMzlcJgvxXeNnL8pPGkJl3buYB/Jhk
         yNWtjydMLJuvSyFOJK52XR0e+6aWKSTZzS5Lt2Ceer3AcULYOeTLim2CuZB6aueM8cd6
         koY+uFoUbNDOz5RjokIVX/JWQsQHXB2TC20fNGs7OA70tBpwQS2691qWfEwrl+SftfVJ
         dZJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354253; x=1796959053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=l/rlZriurpQGP8hSGKv3pG3lrsT8k8CQMq6llWHfD/F8Cn9qNK5J+T+2Nun5nIicAr
         J+1dHOnpbgHlbwPGBed0DlOB9gJVEBhFhPEDQqtMsRTJnD2Lf9xjCX+9PaOSvKCsas4X
         6hur8ZpHtBG+og0S+adEopL/nQpbqLYzkIJRGxNCSvmY9uEr37CxJV1/bUUud99u5jnn
         xSRjXThtD6JfYRVvnYBi4KmTBcW6Y+3fUoh+2wnTc7ZNu10rJYwXW4Tjg3t/7eCmsNpW
         l3fRcoq2qjYwuIOv3+jAL1+GTFzUBHGbDiZl2ca/W63phC60SEXG7DVvtpIF3VRcMBKb
         8fNg==
X-Forwarded-Encrypted: i=1; AL+hErEmlvwcAPq+zceUjLWJNFl0WqETqmHy5YfGortzQccYiCPXtiZHF/dL7flPf5A8KHwiait0G26HkPTvyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/s918sJmf5CELVbpolwctl9KHw/lKPOSVmsoMVhxHI01R+zvDV
	bBNzCL8NlwVGCgPB/FCLxvIh8nvKKt8pxu8uMOHV+6YhNQx2GO/EnzePnhlyQw==
X-Gm-Gg: AZFdTZeqisN1KhFtdxqQTCM6f1NyeGMIkZJ8crO3JZHKvsbEq14PSVJskv7e+v6luE7
	kTNeHldtGNwR3Te+dSe69kiR6ID7bcJqjQqt9uxkwWR3U6KSN/DBidNxb+WEOhfpTbzGQd0zPbP
	Zem5VqGKzukyK1vIW4RYOnWOh9knU2eUiBH39g4dNUDmlzsIGYXap8oT/xVJzBDTuHUKMD3cNfh
	Ir4J6JC2gD4D+HCbycdPtyF2zEm+k5DBOHks+0AtPbje6lzGd2CrLG6ExrAufiHEF96P+bE+xXJ
	qAlr7ScTq/us9DbF//y4N0Lln1xqa6g4plBLlnIbgGHu14KNQdZYqOpngMmwdyUaeGor/FyJUxr
	MlCrMGzI+qvkcfNcnZOhqYcVy2cBre0eGOhpsAyHnvKS5IHcSESzfU+v2/DXSqWSfX44XqZW6hY
	Au1uCp+xfXFhMuPBpyV6dvpGUpPSgoQc2TScCiHfRwJ8NerCUEdpFe/NajY9je4alIhLWJ+LX4B
	PFD2onUZSkw7G0xp0vrMpPUetna0CC3AwRiWOzwOJXOsCdnP93DoIoPrOT9Bg+uuNCmYHfYFSaQ
	XNxQFOYgspaWQQSbgpjgbALURE0yeZXQVKJSJMD3+qgpQAW6YL2n+Tpr6HcAb4G/GcPvKyKAnut
	R80M8JG8zO+bLboZHTdNOMgMxnmtGtazYXHJetrP0dS34bQ==
X-Received: by 2002:a17:90b:57ce:b0:3b5:35eb:5e94 with SMTP id 98e67ed59e1d1-3b5e0684b69mr620863a91.41.1796354252786;
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Fri,  4 Dec 2026 10:17:14 +0700
Message-ID: <20261204031716.9685-1-phucduc.bui@gmail.com>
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

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Link v1:
https://lore.kernel.org/all/20261203063435.13517-1-phucduc.bui@gmail.com/

Changes in v2: 
 - Change bcm2835_i2s_clear_fifos() to return int and propagate 
   the error to its callers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 58 +++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 25 deletions(-)

-- 
2.43.0

