Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823401;
	b=pJSRtEOYX84EuQPSZHm/BvBEkULDVMZK0fUMNPLFtGlPKavarTQzGZnvO86vaL/1v9Ff
	 l05lTHeL5rciAEPefl68s6sXbq2qgDqCTVIePPtoiiebR/1dwH4d2HyZPVbJFITZODkQ0
	 nKXA2yxQKpqWYDxckKtCQrML2mCIM+abH7dDRcA4ULFdysKvER1YAXk4n8Glp/dugpIUs
	 LBN2yrNELkFuHhbriX6HGylF1vOQczoxbcb1UeWD7XutP/UJcGMqZotH5j9SElp9Q4zFN
	 xBTWAuvymFCsPvmBwnRBCMkHHsbkCNls3ggMKWIgovCeQNcwMYJTgc4SN4ikiYQ+bxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
	b=VsVsBiD6thg52ox+DpgLM8QawcvHQBF/xjdn3mecZ0hk6p9ZWeJcilMmsNbLXFYCbLt8
	 OJQerl6381T/LssY4m2vHm3XW/oTeROymxwGQ44WbmjWjJFpa1uBjCiW5s/lwBD1Ui+4A
	 WDHCjitsPNUyxkluckNoT5wHn7TACHJbaKt6uM6tch0Bmx/FYhH6WizSdnkaHY/HUlp9a
	 JCspDCEkKboNxGAUhOCj+VOLLQ/G0Fgnf+BFN2VScBfXIzzre45Dt13pADB80Htx1X8Dx
	 G+WSohR3c+OIcYoM9BuCEegzZ+MdNbp7ccn+zEytW3s82nYhN+xsUwsAfbX79bcXYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W43+3obo;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F07606A334
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W43+3obo
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so2131814eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823400; x=1797428200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
        b=W43+3oboZQEj2WCz2cD992x0oY4F6Qvuz17iPLwVuF/N7IxazOT5eVlPXkBrlZUlVo
         nJTjzDkYDA2ewvK0YKtGjAm7igPnM1oUyPhVWCyBq3Xmi+5/mNCdzobMlNt+MQp8E090
         9QKNt6Su393/vwYvQYKcuWBKM121i9rzUY7S1pla4NsI4EBZTQZY3BhWrMRha1p0H077
         c4OzpvufEtp6Qy47ZL5EJlY9EKiK8Yk8z2MLq2+IZzmLEawGQh+x0KTGT4vqRVOmT9iJ
         LwpWYT1dB4bkJ84MMi5tzMe17jSaOnDibfwyVpK5YZwsT+Y/ZODbjh6IJY2JQxbSqzV+
         3ySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823400; x=1797428200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PbSQnEYMp/Bnv0gETGlzZd4r2+HEQ022p6H3k8PKx0=;
        b=fq60nUoZUZzMf8jOkT76YiWm2TQFoolItod/h/WvkWXc0AAyWkK3ytDOxlR5mSj7kD
         IfNqknVTgNRNc62uxItWvVZQl3/xYVxl79O2TQprdu67z2PWlvrynP0bRmR0DYf0IMDT
         kSpjK36abxVwjw6ahTs6Mf/gYo0cVHeopWvpP1LAcJPo6GgLkQnM0i+aLeuKRyHeYhlC
         bXFgvY557PpX3ThixEpKF8RzihewXYRRCNgT8Km0EObTP8Qj5SIbk4Bg4WxismKnHyVC
         FyINyn60/hxLTY6kSwGajQZLQqMn1Z8bI72bANlTFoT5UyjS1i4ic2Tnlfim2SUok75I
         MeKQ==
X-Forwarded-Encrypted: i=1; AL+hErGuwkNTNGW5jqCXt+gyhnhIZNSlvUTvG/H27C6QZZYe2EuzkTnfWC5N8lnXM+UkkLH07R+ni53Ul/L53Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE25OTsI52QtHW/hvPRxf92j1lqArJxPmETzX5Pb7b2iz9Tfd1I
	ZijtufPQPVwhrAMZcjkc0+zw0jwTmQ7RlCmbCDnEkBfWE1ghJK+kOTmG
X-Gm-Gg: AZFdTZdlZRP91a+yyfTxYGnVICUFr9E/uCgvsWZ84Xu/tVjIHCZus5kMNv1IHdYwk2M
	Mk7I8FeDMqY0vl/RrXANlBDSrZ5+3+AABOX/luVE8KgpaHwF0Vapk83PnC7Q/XNmKHhStAEkt+u
	4qoTIjmFmHo/N1LR1FlVyp/glpt+fW9r8fEqiIn2EihKsKFSCzRAlQbPvoCgWMaLL8KBz1/Bfua
	EDHJn65Uj7Fe899KSTSVwPzSqIfOrgED6UpcXkPjN2eAL+WYUokcwmNrLLAwLvZ1IY7JIALgMlE
	x9818S5t5GUD/DPYAg42taOPEAV3IBhtCE7arXiRJgGx9A4lfEgUfa5rtyIUQMzUjEngkHa4EUu
	ih/ZWkQqKpT53pjPY1Ngh1O8t4Q2dQUZjZcT1mmbYZHj4hKKh2330Ws7gWdkNk123D7DugC19ka
	mC/KCw26VysgvqMrRPUJ/EqWcMtIPCXchb5EMwLHyP75SesmchWLLWSeguF+HSX4/rLcDgpws5O
	0Zrz0lofhWrCbZssQ4NDm2cMTbM/EVheWY6HL69iPHNhhchkDpRnTabfx0G/MHva7zSo6sDGaxI
	K3vT2h6f9LnHNqSAIJ9VZVAKL8WnwM2q+i9wOUgJ6vv8iiTKS4kxW3eiujV/yYDB+EdtuKyrTVK
	HChvk3DoT7ZHoOG+MOTdPDir2iTJnbxqke7eNy8oMVqTOweGYNHoOFlwaduGR0cFtxV21jHcEB3
	Xk
X-Received: by 2002:a05:7301:7509:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-389abfe45cemr5863021eec.16.1796823399568;
        Wed, 09 Dec 2026 05:36:39 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 00/10] ASoC: amd: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:09 +0700
Message-Id: <20261209133619.1215-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v3: 
https://lore.kernel.org/all/20261208111409.59054-1-phucduc.bui@gmail.com/
Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Link v2:
https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
Changes since v2:
 - Move devm_request_irq() back after component registration.
 - Add a patch to remove redundant error messages.

Link v1: 
https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
 - Preserve original error codes instead of converting them to -ENODEV.
 - Remove redundant error messages.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (10):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: ps: Simplify component registration
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Preserve probe error codes
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Preserve probe error codes
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Remove redundant error messages
  ASoC: amd: yc: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Simplify component registration

 sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
 sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++----------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 35 ++++++++++++---------------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++---------------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 32 ++++++++++++------------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
 6 files changed, 61 insertions(+), 98 deletions(-)

-- 
2.43.0

