Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336001;
	b=WFv5hzW4YMbIEALdtYEMchE0CRTaRXZ4ZEPy9FjAgCbyPHcUEuoRkN54ojmRWoLG/a/Z
	 aoyn/w7e62QclajitDx5YTg8/IPZr7ooTH6L4I+qviuO6cDuT8PAXrpm7mSpeNn/hROGc
	 fXSF9aFY9VWTIcGMPGEB/oBwE6zXXhEW4JEef+XZQmrYcE3xJhNrbcmTaKU3xcmbYmviB
	 9ZiLMriAgIITmwnj21+BcaqYOuGO0bHhk8biNAxYk5gZv8tKIS1qLPwcPdkhfr19Q7P5j
	 agf4fCBPf974V7yTKkvSF6rfIoP19LWK1iucpkGZPBM2YWeD2UO5ZRbNIbvqkUb7IaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
	b=BoCc1lGF/P8/3Ef9CPuz2k7xtt+aUTDge+t0G3TSIk5dDKdeMbR5/sjpM1umnJJYvbM0
	 RY08dCEQAmVj2GiHJCiN/rGxVW1xzjeU29ZECV8LgxLn/j30hebyLy5CDMn4DPWyEWWX4
	 qHNZcG7Q6ll3V//OXriQE2CDcOkjelA4KP5pwvkMZqOTqzLcGm4EXzD3YghPon+E5PYaF
	 o0CYP4ROfAi8bV/rAhpmk8SrNwBj8KTL5zrpXIfF5KrlNzpoi7hwcppoYH3JqrASQLvah
	 TLK6+xfgnenDnAdEwODgZEXb1ECM/HqB5+/TKp6CUZfivw+5ZEUZ13ZbX6u0PK4igRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqCKUbPo;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB15606A684
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB15606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqCKUbPo
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso337829a91.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336001; x=1797940801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=XqCKUbPoDSa5TTq2vE5KxBTJq786WM3sR2eaDhT/exbjsNNdVDbocWU3V4S8pYBKD/
         QKij2Jshxhtxf33Gw1JY8qmD3c+teoO9lqVrHppe2VV6BP6dlwjwsCSWyRPNaaysACbv
         WDIh/loW/ieBuJe17mLk3qdHauzBIgMqO5/lr4IuIH7IMgIfauDCdAH8APKL6zR8g8TU
         5N3gwZvCit8glOZbfsI7xGKYX8yXx7rRPqb+o0YRk0RoAxvLz52kN1ToAG3mzGXQAVO2
         nUEH76GQVX+bFdpCfU5rL1gVnm0vxKPcqBobrKK8e6hbORR9W3kz+7o/G3Mb4rhADkOk
         Px9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336001; x=1797940801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=HgEGjd3J3nxiJ07wWZngJabxARFwmp8gKY0lxWXjyDfvlZq+s7869K3kikQ4X5ii1v
         I6ls4MDQ684+RdE0pNmIGA9xzmTSdPgieYjO/lhQbuUwctcDXyeKD7wWeFQQ47u4bvBs
         Ib8Q0uD4T8A6fSZ8MHnZbOV7GoawuVwgCCZbNgJ9uh5+Xve5QBkEj7ZzkBIgzpNaMwrz
         yLaj+tKvdlONWFKSynyNM23h54Z11HE5l/ZQgX46B3BhntiIlNoE9MQj8KgOpoUNFiue
         pxahzbyaGdOdlhCteoTwKZ9xz6EYCTfZ5bqsOf7zskIfmDLXx1tvr1W1p6EBjnwuMvP/
         O8bQ==
X-Forwarded-Encrypted: i=1; AL+hErF+Fs0n0m/OlVNx2/bMP3EK/uc1Fy8cZAzeMuFRflEtOE6ALG1YJ68Uf9EUOS3DBSJHgTgpIk2oY6/biQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhfJIwzClr05r3gedV1trYljKqv0T48fLLlppUj1br83zCYhfD
	cubKDD8a78ExDQAqSF9p3oOYZjNPPj9cSHzD313uZB7dey79Q7y+Rd3r
X-Gm-Gg: AZFdTZdtzSZg19T12GFqM3euD56NDQrx15lhglfstMOTEzcHlWe+2abC76IkwYaaGhO
	l8CwnUgf9ebJ2SSGQAoMLn078HhxONZ4IEbtgtat+bjKvpKbt+fzBPghc5/xs4EgNZ8Ar+qRtM5
	8+9DXZODkb+7EGhc6YKVTAr8Icadj+5FM5nTPZxLwxuKQhLg3wZ1fmlXsgOPkxKYzRl/k4eEItz
	dVnTceK2gaTEplodpEe7/MvVew8zAdnDG02tANXdsJU0y6lbY+lngcJQQWffDuq/lReZtVGEuC4
	tJFCUGGHRUPtm3Z4wlWAnbtgBJBhv10KrLRqI4ySork5Oez6vCpEA8HM8fKhB5/+hMoEOETNIIc
	FmWt34/UtnHVdC4IYTuJooksXBrFH0kPMCLGBrtgkByk8SZ9oWdBg4Zc5qWDwL42jHFNpFgI6du
	6vh5+EKOi9lvZRXb1WcZvPKgXydaLuC8jhRoyOYIKGtZ9VoK0DpdPDV+ZzFhqLgrfLEK3o8P6EK
	XEkbHp4mKsmvibh50YlMdppB2I0ZBmkOfINomgJC3v5tnsczzp1ftOZzvTWbs/PxWfNqqj4Ti1X
	4g1bidDOe+2sZladJDoD/QytKgUcq1M5O+lELm7kL6v2MOSSYD+3WOjZ0t0Nuo8qWJTz7haujfk
	uXX+nra/ZJEcZa13iKq7YDSEoKl7iO7stfyipVoIxSHNJ9dXsYFpoutvK0fRN7WzzCw==
X-Received: by 2002:a17:90b:4a12:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b8ea024748mr7938228a91.31.1797336000401;
        Tue, 15 Dec 2026 04:00:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.03.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:59:59 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Tue, 15 Dec 2026 18:59:42 +0700
Message-ID: <20261215115945.207942-1-phucduc.bui@gmail.com>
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

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Link v1: 
https://lore.kernel.org/all/20261214112640.532744-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Restore the pm_runtime_use_autosuspend() call.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

Best regards, 
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 127 +++++++++++++++---------------
 1 file changed, 64 insertions(+), 63 deletions(-)

-- 
2.43.0

