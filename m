Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543848;
	b=ODdtsb1AmgVOMg+u7O4RJ3vpqxG3skq+oxSgX5d+Jvzhn3y15r2O1zQ7ZuW8eQgYsAZx
	 v08FlIC0LSZEmFqxD3lAzJegk2TfFv00pJiVD4lMSFvyxcqeyqGPh1WCkRF2GRODW/KRh
	 yGWBeOUpOx/BVVclTcPzNuGQ6wNtx84cGyVG77pgegwC2ccezVEADDeKX3xw1HDz4KRF5
	 GyU3gpVlI+QdckO1xC4C3aWnrDwnCZvtr1KEkS5Fgi0Rp9zxIaUO/uemlWWnDOCUt8sWn
	 +1JwsVOz2GG6c1Dib6nErRiePIzdS4Af++lA0txA2V6iTb9EDNRMOjI13AMYNkuX6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
	b=0mlyUikjaXYjvaIrbG7o+cMUVGOSJP6FXTc22oNq7rt0vUseYdnHvfqYHlxhEcOKOgZM
	 zxTpQiIIXe323WmtZ9GOFoxwpz5eav2a9EfvePDMObADXgGfwXMbL4sGDHr4Q2UWpEDbu
	 8JNzmcklBlZ3KSWsV702PmDYpEj2lp1QaCLpso1Wx1JBnuWi3Fl4KkDwzfyh39xPY+V+J
	 MH9Kpqqa1geOoWxQ5k92IHLYn42I3tvpmLXKdf9cU73c0gZelyhVMADIwZ14mF/Lua9Dy
	 G8aJEw3DIpKd/91OU58rlCKR14UFXtl3JgnS97NDE2pi+L4wVYHZvA3F7vXKQCPFYJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6wa4VVy;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFC0606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6wa4VVy
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6550927b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543848; x=1799148648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
        b=L6wa4VVyqhn/te+SRWywlcbat4pdEfJkyOtypiwOibbPk1M63WwS2obITApG9KDSfg
         7qxx7h2ugVidpyXw6XkzY1LhRzWYTgwnHKIa3w4WujFm1vfX78bnHmMhqLmy8bw/Sh1z
         N+Vos19wQnmUwjp2rXP/3C9+7TeNa9FV4Vg0wVp7riNvGmBwLvfLflblvo7K8TZP33gX
         3tvRX8SzwW3pTFFkXNkn7lmUSss5drqUuMYReEEjeodZhDaY4PMBDywu+d7AtKZ//qOG
         KJdDpDVXhbRCRpgX7bF+7lYE5ykE94oR5vbva43vZOE3z2G7vMgmJcr22kJu1BCo83bu
         xfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543848; x=1799148648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZDGfecyoSQ6PrLKt/zIJam2hg14g7CTWhkyBdk0/8o=;
        b=twYj/d9C4OxH2W4lk7rjtU/xZdmpEqlH2KYX8QxvzIhrZjBTFZ9Tck+Pd3wN+1TI4G
         ay/2gKZu+laKkcSaQWCe2/tI+RaCrU2lZnJLT2Di5W5tfsaiczwG9uPSb8kXiUrcq34k
         36dRtqiXxwPicmwLbp2VfrlhU2zTj4vTJWugVEumyYKhk68EOPMYfqnWwOkNcq7Duj0u
         tK85yk4fcFOJFy1AbFdc86qNdwbP6+7Dl4wq767ATNA2a3w9CpukdiH+vTJutQBgXKAn
         Axwcm9tuPcHnJlvItCLNs8C+bpJQpbCMq58+rBE9Ok7vZd8y4no9kNIfj2ptv5H3niQA
         hQpw==
X-Forwarded-Encrypted: i=1; AL+hErERhpkBwPYSuvvuH3JlHrvJbrgW2yLaWt7FQK3O9Ic9AuiiZ3ooTDntX/olLVaRcLBiR3yb564ZrgqJiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9iE+TLflnDfgFsM5wHZPsx80BZBN3OPsm/G98iU/fy2LHJlJj
	Hxidl5w8ClNvuU3swfIyNsfWbgm5GbD0mSwiT8i4zj3UE5x1Ny4ZwdQM
X-Gm-Gg: AZFdTZcnJRuXp/EQz0cQ1S4Vb8DQ7soI8OR63MtwgM9HM+m4z0jX1B4Nb0Fsnfk3XnK
	pLSp2z4ASELxld6VTZd6QsaI5ajMAijfFpwth0WRtCL4xk+paZtLh9/rZXxTXLHwe3Ik17aDkAq
	N77wsNBM7+oflm1GyafLqSpm+CvWgh/CAz0+vNZ9eVrqD5FDfF/JCKMzB7LJfXQ4Diu3nL3wszS
	hD9uBzSQmPJGEaehagCd2wI23BLt3I7oiU+aiP94dQMooYvNz5p4EEF2PkNuz0KTD39U1eS4kku
	BbIbIp9J+MyXzs+WvSEQ6aZipqTEJzUSckNAB5MuHEjiwJqyw9+lFGY1jVPjzeQw+JNXEvM61uK
	/9HhuvMoKE0e9UQ9q8JaKWX9XRBrGunDAoJt57IQQEJqJ2uB9D/Q81iFHL1s6sMAQiiItvc7JWH
	TEvNJTlR3dNRZTpgNIJml3EyUszNiPEHfr9u4vL8YpxTOXoF/IO4KCNgk5bAX8vHM5s1lrVRtOR
	Y5U76mCK4XjXOFzw2RlKIL4Ae2WkgFjgSt/tSv6cSmHDL2np+rVUR0xqd5cYVXv9LzSq/aecVBJ
	D5A1zejuV0npNiliiPqqNnfwWZ2WtVbf6ddYPsAAOlxSlu2eidkRZ9LhDo2TEjdwBPZFxOj+E3I
	cMlbU0GkVpaGIV3S7eJ0pa7wMKeBRCVM27YmK5TY6BKPCKLPGImsnGI4+NMmivqbkkTSkLBzv3b
	sF5oSWMqc=
X-Received: by 2002:a05:6a00:4654:b0:8df:869e:a6d7 with SMTP id d2e1a72fcca58-8f274da6468mr20099358b3a.17.1798543847557;
        Tue, 29 Dec 2026 03:30:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm22244495b3a.20.2026.12.29.03.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:30:47 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	=?UTF-8?q?Amadeusz=20S=C5=82awi=C5=84ski?= <amade@asmblr.net>,
	David Gow <david@davidgow.net>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: topology-test: Fix the platform name
Date: Tue, 29 Dec 2026 20:30:39 +0900
Message-ID: <20261229113039.1090383-1-sammiee5311@gmail.com>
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

KUnit names a device "<test>.<name>", so the platform name in the DAI
link does not match the test component. The card is never bound and the
component is never probed. All 11 tests pass without calling
snd_soc_tplg_component_load().

Take the platform name from the device.

Fixes: e57cdff0ddc4 ("ASoC: topology: Replace fake root_device with kunit_device in tests")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
With this patch the component is probed in all 11 tests, and they still
pass (kunit.py, x86_64, KASAN and lockdep). When I drop the magic check
from soc_tplg_valid_header(), the bad_magic test now fails. Before this
patch it still passed.

Before e57cdff0ddc4 only the reload_card test got that far. The other
ten register the card first, and a deferred card is bound later only
since 42d99857d6f0 ("ASoC: core: Move all users to deferrable card
binding").

I prepared this with Claude Code.

 sound/soc/soc-topology-test.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/soc-topology-test.c b/sound/soc/soc-topology-test.c
index 8df845a196fe8..2ea9a81c0dc74 100644
--- a/sound/soc/soc-topology-test.c
+++ b/sound/soc/soc-topology-test.c
@@ -22,6 +22,8 @@
  */
 static struct device *test_dev;
 
+SND_SOC_DAILINK_DEF(platform, DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
 static int snd_soc_tplg_test_init(struct kunit *test)
 {
 	struct device *dev;
@@ -33,6 +35,9 @@ static int snd_soc_tplg_test_init(struct kunit *test)
 	if (!test_dev)
 		return -ENODEV;
 
+	/* KUnit puts the test name in front of the device name */
+	platform[0].name = dev_name(test_dev);
+
 	return 0;
 }
 
@@ -79,8 +84,6 @@ static void d_remove(struct snd_soc_component *component)
  */
 SND_SOC_DAILINK_DEF(dummy, DAILINK_COMP_ARRAY(COMP_DUMMY()));
 
-SND_SOC_DAILINK_DEF(platform, DAILINK_COMP_ARRAY(COMP_PLATFORM("sound-soc-topology-test")));
-
 static struct snd_soc_dai_link kunit_dai_links[] = {
 	{
 		.name = "KUNIT Audio Port",
-- 
2.43.0

