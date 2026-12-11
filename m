Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989597;
	b=1TNIynIayyE+tveYRLJ0UI9gIVXueR66kMOe8ZvnKv0JTp8AWaPwsZgw8gkDUBwa1mow
	 wQ9NLE9rxeTpguRrexQyAYx7ALhL1rHDrKUrZZswU8N+CbMobeW0ZltVzMson4lGE2gVE
	 DI1ROJ7NkQOmZKk1shIuPN5ztiBeXM/lBMQUv1TEQqPtS+xV94sfNkjnHciCEvxPrUiVz
	 yw5KUh2aQN+2GLnf6oQKg3+hKtXiVP8ZrvLFdR6IcEwypgk+Ms3v3jiv4L2zewpUGXcrJ
	 3r8Albx4+7KjzKB+0sNXve5ocT4YRerUIaiW9oRiMgbzC6rIN9g0sYyEdQpDhLe1spA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
	b=wLQ26GFxiEl5YgA4vm0XjKWwwPBmZXmeOPOQG26SghYhpmMEWQ+hM0hA2a+vfCe8VaSD
	 fFBJbB4dJLRwXJpnnXl6DdhUD6tQuOxCn4lY2/nRQlkIQUebupNYK4fx6fuUFDToccV+6
	 3gJV9SL81QAf1+T3hKKuqq/3buVfk1xKkR2FM6Qa6LHsh4rIS00dvuq8YlBDe0idApK9J
	 tgR1evO7Tn1Lml9RRGymoh6CABe0Fe81POshk79dItvaOHTq0Y0uSFVK9hE2oVBYXcdur
	 sTGathU3WlayQPh4LFw3+obOt4mqR0RMz4beji4mYRTCjNYOQoc/1gw5cRV0NxbwHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdMA8qMh;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6E5606A32F
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdMA8qMh
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0426a65e0so3937975ad.3
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989597; x=1797594397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
        b=wdMA8qMhbjd4n+rBbfOPRoM0sZ+l2UahTBF8Ymp4fri2Bkf0MIGtnc+yCSv2h3o7mR
         B55MuW/6mHe0paUWm/2tlAmWN9cT+egrux7oC862FrS5bhX4ixzTrqEG8xBXOD3NVruz
         D+QN9emZXXoV4zfYiBXviQFstgg9iBW0u85vV179WOZ+v3wl5CVNFV0gSn1oC8FXYezU
         EVIw36wOtDCoom/q2wRbegfoYv5jd6nwl2uB0S0grUW5+s3N+u9Og1+8X3YhRWvsieYK
         a9OyMK/XlBQO3MvWY+p2cVDTH/MhcOXutcLjSfJDWUpSFv4urAIG1DsJe+HtBPXeJEMZ
         33pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989597; x=1797594397;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
        b=CCXgdqo57hoOJGkE68wYjh04qFLLFisx0JZPfFKWQdBryQEf5SkVvikAizQ43mPP4o
         wngxbEzxeiTNJm2L9CHFuZ5oEnUmQXvXSajcXBZINJpMn6slhgBEn9Al07cNBGMBX8xS
         hWTZsuISAtwWFSf7di9vN90lSfZrRH4GpqqYqDAPwl+Tc6fopThnCSM7kIvRWvKh7aF6
         2rHZAO5fA7GF9np+0zKch2M6yfeVEsjza89rBygrLQZVvXOCP0p1rZ8aHUNDcgO12dR0
         2K+sywckWqsonChfSGk09W0mSY+UHKzR5JXoh5opEqmP6vUY7VZQ0HYEVGhce5Lz8P+5
         SQZw==
X-Forwarded-Encrypted: i=1; AL+hErFqHPLMV6a6KfWGmT9CuE/KJpSbqZyzslNFoRpeNeF3nQyOvzTY8aMIu8epV9M/CR7bZbqix9K2EeOXQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCZwsiRdXFPh+HqB5BB7Teo8+tOHekgslBRW2GPbRr3kIzHZ60
	+ylsPBtIqlAB+SJVMKcZ8oyIekEfImR/7R+Jf4GSVjc/AnRTq+p8R4RREiQI5A==
X-Gm-Gg: AZFdTZdZMhrh4fOUOTtfoMcEcT6WybsJ6vgIjIW5bgtw0ATyq8wa2565eeuFJR5c7dT
	GA0jktKjMHa5N9P8Dxnu1thBF2xyH7nev8aWDTxC1R/qhX2LC7xMfx1hhrCGy5GCyR5wBrCsLOO
	ncx8NS76l9Sjq+WwHEUKxWbXTi68iklAVjn41Wq4YZLODPLytuBiCoeb7fnzAm4QrTF8lZWVq0V
	J37P3EWR5POz7xYQvLIjiOp294SYhge/oV6ef34rt3E3sjL/xMHHhLYWa6ksf/tQoaQ/ad44WHy
	XxZ8ZQOL6muqSZyXJn8n+6diUtTDT1fW/bFy8cgb1aT/xvU2uNE6WxsVa8rHb5bhdyRXVhQrQL5
	OFPdvyDsXTgzvP8lm8/NMjb3u5iBE4abw1D5bxrKBSiDp+TRIFKs4ox+5F72nZkKv6Ykk/UvV8B
	g+woVTxtEJ5MC7EVVf7geByMVEMN7WVbKkw2hjegMP9LAuV+WCFp76OXR77sV2e0ECvzGBeP/7q
	MmmuhUbZFPLh35Wh0Wev5XzBBB0MO3IdWFXaGBIBBXrzfS+o2L+ctHAsfqIDfHjkKskqD1nkEoq
	QLRtGQpD4P07PB2RP2zN0I4PJyf9hjr1x6NkBLj84Tqhhx/5t5FmaXZezk7tMNDX0Vl6mlgmKeU
	ZpcR3vUjhSwmei74bL84uaIhDdzV+8BXH52Wqyly9NN90
X-Received: by 2002:a17:903:1b6d:b0:2f0:53cd:8789 with SMTP id d9443c01a7336-2f47b8e770fmr23084965ad.21.1796989596840;
        Fri, 11 Dec 2026 03:46:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:36 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 0/5] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Fri, 11 Dec 2026 18:45:57 +0700
Message-ID: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Link v3:
https://lore.kernel.org/all/20261209133851.1244-1-phucduc.bui@gmail.com/
Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().

Link v2:
https://lore.kernel.org/all/20261208111208.58926-1-phucduc.bui@gmail.com/
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 161 +++++++++++++++++++++----------------
 1 file changed, 90 insertions(+), 71 deletions(-)

-- 
2.43.0

