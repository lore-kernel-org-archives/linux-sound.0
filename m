Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177583;
	b=OxSdK9sHwiAi/YZjVJYbeHAtFMlFbuW6h/KLDl4PrRkoC+6EY+TqOAlCgeaqN1BMphaP
	 YUGcyx6+2b8kKVVlaQBILZ6lQItKVKByNk+8nxMzWbIoO2ruOFcFdCo2he3HgSwuIUb8+
	 W9pV6eCK/iHT5AfHORttPCfEGcVbRdGwblmsC2ukTTpZv1lDiLniRZIEIWyYtMtXNSslE
	 oHUyUbUXtCwaG2dp0g9cZ1p0gA/mYIZwa5c+abYlgRmvkrxsowb4uOZbwL9A486q//kFN
	 VYLYEGUGOsICVRJsSInJq+8fS7E23C2Q9SCf1oMR5MjB2oB7fObNMh4f1KGyWNJwquA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177583;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=zQ2+Ftcyv2oKu4N3bacXc1oX1o5iN3o9oo2yU6LGATU=;
	b=kXvmaGXrfQAF+iVVO/v2j5uoQLizqPblDGlFM1UegnEu5IjG2JeomiJFpXwg6PguNSJt
	 79zl+GlSGNHz1SaF15Q4UIgPG5foa7K1rb53cUIfg3kif3N6+SV/QLZHoXtKRZx67e2c4
	 PsFm5fQXOHavASiUn1TdX3Gd5aR9t0PMInQKbvMmOiYF9ZIwQ78rKDJ7bo76vSHqlsvWE
	 81RVDD/n57pPctp/2eNWOZfuvjQ7/VFqI6TzZFu0iVQ9n33q19s0Cg7MRS53pp1yCi/g9
	 o/nYAesy02sRbPgThLJJnPpjkCk69ai3UIbQ/5fmqerY7xdW9yKeiuR78WkZEoCiRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=PC9CdYcz;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E22E606A31A;
	Wed,  2 Dec 2026 02:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E22E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=PC9CdYcz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796177234;
	bh=zQ2+Ftcyv2oKu4N3bacXc1oX1o5iN3o9oo2yU6LGATU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=PC9CdYcz8gB88tBZxUfClb+Ld1vWCqP6J74YtL+ok7giMlF9GNcVVm1xkvkwIXaV+
	 w1YHlkS59ap44b0hTHJHQKCd1Y8va3ZHpZJIj1TUcjV0HxsDIqu9mcPcaxFg0UGBXW
	 S2BPQuU/F8jwzj5EkfSYGH4x/FTGiamiG5WIrETE=
X-QQ-mid: zesmtpgz4t1796177214t8c3cf0b3
X-QQ-Originating-IP: FT8JryaN0O4R3qdCuug0/ZdR2yPuaTznfKf19eud+WE=
Received: from PEC004119 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:06:52 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 17669173888027892106
EX-QQ-RecipientCnt: 8
From: Haowen Tu <tuhaowen@uniontech.com>
To: broonie@kernel.org
Cc: peda@lysator.liu.se,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haowen Tu <tuhaowen@uniontech.com>
Subject: [PATCH] ASoC: max9860: Disable DVDDIO on runtime resume failure
Date: Wed,  2 Dec 2026 10:06:50 +0800
Message-ID: <57193486FD5A0B10+20261202020650.2641016-1-tuhaowen@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OatzRg8pHEjp4N+MVR+PklGIapRv2VLRcT/YNBzNXSCoJMMjFdqzZm7q
	wiTpd4I7ZzQ4+8ZHL88xjGMHrqBDFU4tMBMI/LYLNOGPYCj58kxxrUPwD2a8GmNzKvepjr3
	juxYrihzCgayaDFNt8dQVQQtK6/qncAyWi1aljmqTSVEdgYfz4JmhoPtjuwbPDolXrNCqBw
	Z/6KD7aOgHJgF9zd/TBbIMOZsprcPPfB0T1Pa5sUZDpCDsi4hgg6fltwW3QAXiZ2v3IGHq9
	U+OMvCfCGIH3hreMhMvGv/CYhOX0FBfyc0YBWoFED00LFwrXy0ciAsSeU/h0IbGhLbrWEHv
	LqUawLwV37yS/TNgdfInMTXOZXXzYfRIk0z+tdODOXvPgoVA73GV4xG1shr2PNPzo4TwTsK
	xmtyl75vLHvzLQQZ3qeCvVekbMhXjof50XReVAbyl+KiXCgB8B7b/ckvFEUc2ddkmxxM3yF
	LaqZTJL2VVGptLCAZE4Q/VDvUxhUnDBuI4w+sd/LCCxbWrFwzCUFdmR2hg7VKSr01Eu9eX6
	Vm3o4ovoWtAppONqfVSHDvQeNUKF3RtRhDsa66euQ620ECqQyZfud3cV8xeflUrSXZ2CR4U
	3xfePRLTcoJCpn6g+LSEMmCW7YASOYJRukl78crV+lJut67ljo8dEzRa0QTAGVaPt3VAUso
	S28cttRUuc0R3BS+KxTF7V/rynFad9agUvMv0p2XEQQuBwCTQFCdF/xWRkbMyZS17B89SuV
	U9c6EObrP8qHNYInnVkUGCQrDyJIcMERoCQUh126RaonSp/Sxpc07tJY+/kSz+icdLmkovj
	2x/XsZvvlX0vTT0ef/DZN10cIAgjcC/EZ7sSKDFGCwe1ct1GxxkZ82eLjKSU/JHIvb1r1Py
	AI0owOUr2RGFKRw8wT4C19qkO0T6nPXoxbP2+YcJgedaHQmQ9aaN7Cm4T9WqSmgNqUNdez6
	hqzPWDJl26pWdE2vevn/ZioOXBF8mk8U4EsQdgIXpzc8kGdodFmJkGfMVCDrTrHTXAlbABj
	K8KP7NX+Fz3v5aPt53O9k8qBZ2Y6A=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

max9860_resume() enables DVDDIO before synchronizing the register cache
and restoring the clock configuration. If either register operation
fails, it returns without disabling the supply. This leaves the regulator
enable count elevated even though the runtime resume has failed, and a
subsequent suspend callback cannot be relied on to balance it.

Disable DVDDIO on both failure paths and preserve the original error.
Restore cache-only mode before releasing the supply, including when a
shared regulator remains enabled and no disable notification is sent.

Fixes: 3b2af7f79968 ("ASoC: max9860: new driver")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
---
 sound/soc/codecs/max9860.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/max9860.c b/sound/soc/codecs/max9860.c
index a25f6891fe2f..8da4091c4ab5 100644
--- a/sound/soc/codecs/max9860.c
+++ b/sound/soc/codecs/max9860.c
@@ -594,17 +594,22 @@ static int max9860_resume(struct device *dev)
 	ret = regcache_sync(max9860->regmap);
 	if (ret) {
 		dev_err(dev, "Failed to sync cache: %d\n", ret);
-		return ret;
+		goto err_regulator;
 	}
 
 	ret = regmap_update_bits(max9860->regmap, MAX9860_SYSCLK,
 				 MAX9860_PSCLK, max9860->psclk);
 	if (ret) {
 		dev_err(dev, "Failed to enable clock: %d\n", ret);
-		return ret;
+		goto err_regulator;
 	}
 
 	return 0;
+
+err_regulator:
+	regcache_cache_only(max9860->regmap, true);
+	regulator_disable(max9860->dvddio);
+	return ret;
 }
 
 static const struct dev_pm_ops max9860_pm_ops = {
-- 
2.50.1

