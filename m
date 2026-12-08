Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728600;
	b=3Lj8Kmf/hgvikC8B+V5ulkGUD/LDcfjXmPjiheLyCdwume+8N5kp4biQVXU7c7I99rlA
	 50k6flAYMsPRDcMQ7aOYxafBI+8jtjTbVW4esQwKMouBfae18m/Tvr9moY3li/o3Nh6GJ
	 jHQ84bWFCkWP6/9DmUxbe7Qci0vJ3dkCmmI16pWNxGqSmW3aInYiD/8pUPjesw6Rk6te4
	 RAXIelKXBfb6irLvmeF8nQDm7XDaEyZX6yIU0OaEpV3j1B2SBtcvG4/cqhS0YStxQQS+c
	 //7iSWbuwRdlj//4zz3PqBbBobUp3zeDwoW1O4qCTI2QCpQdSqApi1bcCE19HQcpBfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
	b=Ii2N60YYuAit9g9XFf+M3/n4Zew+zLuJISItTQEJ29IXIh/VZtg51/REgo1UoWavYLwN
	 M+yGSZkGboyYU4ygd60D4SrktWaVo1wKmt0lWQ4imvGK1K8Zr91+5X4OTZOul+F9gBnBN
	 7cV5l+wO3LIp4berbr8Au7HGO+CXnGNIMwzSuROL1uHSrKr+GqZxasWap14bDddTbRG9r
	 oaCHo457pFA6ICjJMvZRhJPBzs/qhUyKq2Vud/6DMNc9rcWH5JfQ9F/UW5kLfrMYvB2dm
	 OBV5RiRofdoKK2BW6XLnaN1WkcD2YDro+Mu1paZwrlP7qwbISvrvFgly9xK2adFQBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGRhiL3l;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B7E606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGRhiL3l
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so27607225ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728599; x=1797333399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
        b=yGRhiL3lcP9TARDLa2bHQ1SWeQbCf89+/uGJ/rJJC1C998Gbsl1XejRj44nxL/nqqb
         Vhe/wZCXf1nMXSdqA4JlPm/LBPh/DLcRsrClAJ6hakvihkRB0dHZ7Ihf/mEO2ns2lJ7U
         5lNMmzMIobOJm2HJzio/JCclZ1Wd+p12E9r6t9jqL6XUXHbtO1JAFw0cZSx9cZzQ897X
         d2fnLD2zUB+iYuKNKx6Dw+TK3W8mC2BS6EtI3kn+JpC6FAEbpGYz60zmokT7+XEl05ct
         QAiqtwa4m0MrRz7zqx87/YKI3NjKELz7P+IUQIGQSLv+fzAnWCpAg4PfC5axhfht4iED
         +CYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728599; x=1797333399;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
        b=Uwc4G2m6gk55RY/ImJYBO5pph82s7wroS1Gndvj1dxO0NlYQPSWj5iaUtGObXDk63e
         ZmtaYOB6X3keOm0u4ctnqLEDckKcFPU8WpIwvSuWzUfb7rU6GvHNjPepOw3cKs/kHoai
         s+udCAbl6VMCMS28RNpmKVyrStUadupZ9Hs92dJzgeZ1tujnnPjEYGLw3MZ/dSBseSEy
         112NoTqAst3mW80EDORjG6sBn3TCiGVN8qfZEC3OdP6Qw0YI7fmEV0f46awtRizmm8JM
         Z4UOJqwncmqbFm6FeYkN485HOeMcwM2hyMrIgghJwdv/x/R0MR51FbPce8VPThr7DaoI
         HpyQ==
X-Forwarded-Encrypted: i=1; AL+hErHEgHX0SlfKDZeYjGyWrmYgSuR2p5PqBOFLE/Dpcfnc6xvNZ3ocSR1MRDaJ0ewacUS8IfGj/YXijVLBuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEdbbMQk035Lo3Z7PSdOKF0jW2uAbi/gYjaGHqY7iuy+FigFUG
	pPrRe7Awh7Ou9uEmnFuTiG2hlduDN81GHfrp5RbVgHIDaaRoScEQ+oJ9
X-Gm-Gg: AZFdTZc7ZtCw305n4Gv483rzE3bmIw2XPCr/jvCGxdQ2j0rvAWMcA4yT5YT3sXNpGBc
	v9wx6tRQp5oX7qaYqDXUGPv1TSgw+S4sTMYBm53fl5asvzcMaIwFaWxVvtCZbKm2TfuLza6EpP0
	szxdoWJ5eM0lokMzSnLGuCIs0rvtlKEd1q7EXalfh5VEz8mExRqhJzW9L1Se44QzrP/WeGolOkX
	nSTCXU1gHrYYwoV3EKtIru4PCzdhvYaeYe9OTKN7v6EA1thEEi+/Y86a4aF5o44qFRgDvzkBs68
	pQnY8FZAQWHUWI7+zRD+SkNzfbHIdVdlq/FuuFWjgZ2dprX2eRJs6xijuW+Tn5AcnJ49d5zVgaN
	Ltk2HKEcqat1EUDL2aqVT4KJ91jKjprigXDiU0wODZ2TKUmHefKJ/mKllYQmOgCV7iMCI/YLnXP
	hpAl5S1+ylJHhpG2Jo5Lp1ufbXQskgI5fakKMzp74Ue1G2V4hgrdfKf/uGynSKg1B50iVFB+jDy
	FG0hljqNAOpwrNZYSey3uuRpApq8hPlrsVi9p9HuHQToisP+uyn6T4HumeoyiuWPrNd+PCdGR5N
	f/xWu6M9i+dQSpNZXo1xnDPwNRixekRDauruOlyiDkxTpIk06CDLOJIm3PHL8yjmzw17EtNK1oN
	tE/2fYDx7LyBUo3K/ByZmLE8X20r2ebN9aFNb7Y5l3hShIhC4PWYgDTMtZ0b2rA==
X-Received: by 2002:a17:903:41cc:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f1ba0c873cmr122477995ad.15.1796728598812;
        Tue, 08 Dec 2026 03:16:38 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:38 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/5] ASoC: arizona: Disable jack detection on teardown
Date: Tue,  8 Dec 2026 19:16:17 +0800
Message-ID: <20261208111622.1453-1-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

From: Suyuan Wang <stevewong@hust.edu.cn>

The arizona codecs (wm5102, wm5110, wm8997, wm8998) keep their jack
detection interrupts requested until set_jack(NULL) is called, and
bytcr_wm5102, the only machine driver that sets a jack on them, never
calls it. 5/5 adds an exit callback to bytcr_wm5102 that does, as Hans
suggested.

set_jack(NULL) ends up in arizona_jack_disable_jack_detect(), so 1-3 fix
that first: it leaks a running headphone measurement and keeps stale
detection state (1/5), only writes the register cache when the chip is
runtime suspended (2/5), and leaves the wm5102 rev A MICD workaround in
place (3/5). 4/5 fixes a use-after-free of the micd-pol GPIO when the codec
is unbound while the card is still bound.

Hans also pointed out that bytcht_cx2072x, bytcht_es8316 and
bytcr_rt5640 have the same problem, and bytcr_rt5651 has it too. I'm
sending fixes for those as a separate series.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Changes in v3:
- 5/5 (was 2/2): drop the codec changes and add an exit callback to
  bytcr_wm5102 instead, since the driver that sets the jack should
  clear it (Hans).
- 1/5: free the HPDET IRQ last, after the other IRQs and the works, so
  that no new measurement can start while disabling (Sashiko).
- 1/5: clear the HPDET status bit latched while the IRQ is masked
  (Sashiko).
- 1/5: hpdet_id_gpio is not reset, since a516c1f40ea4 ("ASoC: arizona:
  drop unused HPDET accessory ID support") removed it in for-next. There
  is a note for backports below the --- line.
- New 2/5: hold a runtime PM reference while disabling jack detection
  (Sashiko, on v2 2/2).
- New 3/5: restore the wm5102 rev A register 0x294 when MICD is turned
  off there (Sashiko, on v2 2/2).
- New 4/5: put the micd-pol GPIO through devres instead of in the codec
  remove callback. v2 2/2 handled this by unregistering the component
  first in remove, which is gone now (Sashiko, on v1).

Changes in v2:
- New patch 1/2: finish a running HPDET measurement and reset the
  detection state when disabling jack detection (Sashiko).
- 2/2: register the component explicitly and unregister it first in
  the platform remove callback (Sashiko).

v2: https://lore.kernel.org/all/20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com/
v1: https://lore.kernel.org/all/20261124-arizona-jack-remove-v1-1-11d8ec426a41@gmail.com/

Suyuan Wang (5):
  ASoC: arizona-jack: Finish HPDET and reset state when disabling jack
    detection
  ASoC: arizona-jack: Keep the device resumed while disabling jack
    detection
  ASoC: arizona-jack: Undo the rev A MICD workaround when disabling jack
    detection
  ASoC: arizona-jack: Put the micd-pol GPIO only after the component is
    gone
  ASoC: Intel: bytcr_wm5102: Disable jack detection on exit

 sound/soc/codecs/arizona-jack.c       | 71 ++++++++++++++++++++++-----
 sound/soc/codecs/arizona.h            |  1 -
 sound/soc/codecs/wm5102.c             |  3 --
 sound/soc/codecs/wm5110.c             |  3 --
 sound/soc/codecs/wm8997.c             |  3 --
 sound/soc/codecs/wm8998.c             |  3 --
 sound/soc/intel/boards/bytcr_wm5102.c |  8 +++
 7 files changed, 66 insertions(+), 26 deletions(-)

-- 
2.55.0.windows.5

