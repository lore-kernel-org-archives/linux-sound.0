Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643673;
	b=BV1Es6P17va30XS5Azr7RcZWjgVceeCBtBOCyYq3Xj2/ystzJdk4oNi2Que0goNg0hXt
	 Xu9E812QUB4kwSOkxbqniN10q3swDRWsPZlCI2yPZ4Q5L5KmoDKrZwyP9IS13sE30EwnJ
	 sJwlOp+KtLjQZeti3qGfd1W3coG5TBanqfL9RoVdPCHFd7SWwY0XjYJiZ9pnouMj5M8LR
	 TZfuph1mVgJDoTf0xb5bssK2Qk4mY0hEcthu5SwhX4ak+yg9YggvrsjOmxlkmXjTxaMB2
	 8Zzq2AzSL06CFLUjZoLedvQKFR3FP0lXnkRX9Ic/8SYJd6zCy7vl5ZxLdFRxCSsCtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
	b=hyukFfgYIkZfTJitPSeUle6YYhZ5e1ohM63b3kW2cY/JL5WfsTucdyJR7ORqlt4inJGm
	 K6ZWoldciYWrI6TjlxNtjrE8hL2KWJg3rqDZf8VdtLJ5wOk4rchrowZifXcSNck6fVStO
	 wfmFqwqLd/uQkZ7rFokq9OGUUpYVU30XCdpvgz1WlA8Nxyyzc2FBjxmgaiHt9ILy3HnAw
	 BOKR+YGVVnfZmNiEWMzebwCGLQfK3glaRGWD4UdtxQScRd6E5Zx5Z8dHuKlah7TvG9XCF
	 xAWAsvT0BUxf8kUKzTtef3fC5v/TixxOjUM54O3A0N3kNm8+v+FMAtOtuFtePuJjfpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0Es2DDa;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC671606A333
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC671606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0Es2DDa
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso56815a91.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643672; x=1797248472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
        b=k0Es2DDa6uFf2RA+FR5fburd6Ithj3zNBBl+qxcCxgp/Oq4ppwBrG9qSB8z7HhoIM0
         OrxoLlluqOMQNfO3AhQ+UrUcald2MxuPWjYkW8xzp8mjDMlyWTF6WrdCrtNfRApRPv8K
         lmyyeaBhY3ytgCFAl7tikSRABiPHwkIvSzY3lXneyRMZj9YINl3iNPK6g/xd7m7bIZWv
         zbmt5oKEKlPw3IiIdsAbdKIcVKe2UXDw/KDAWq1m1hDcfHzkeWgbntcD473ox5LC2k/R
         /Qqeo10eekpug0ntZ4XV6lmLjuiBl5JhUsEm7hNYNHWkLwy15jkdStUN8f6EW/o5CKMb
         K3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643672; x=1797248472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
        b=l3ZgvN3x72D6R4Y6MMdtMsIQxLKdNK9goG74vaA2oJgjZpUnSPeRQzFmLrFTmDzOBG
         rAtL0ZaQKgi6K2u/3phwYlOyRE/Tfli1EFlHKG5HOUPWcibyFPZDIjTvV1f25oaVcIlq
         docJShKlTwdeQKgRMPwNa0p5xL1eaI5R3baI3PaE+3qj808IvTCY2vdWVwAy4vIFAb0/
         WOdhJAqpsw/QjhbqgAFrxq2PWXRpJ3aJJFmDYYySQCe5JaE1JHVO6iwjAUZkYIMvll/D
         ppLwFUz/iQKReMy7AlJNtosMhMmq3nhvhnApQ2W+IBCS3CBVIYi+TZ+JoI8SeTkG9kqk
         s/qQ==
X-Forwarded-Encrypted: i=1; AL+hErHDthzpQ1402wNDH0zMtbO6xPISBRZpPGSYD1HJOuStB2nNJPZwGVpQGYm69vd3pt0wmrRW1pzbFr9lFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEV4k6mppc8yBIEPNc2omgC3fjq5/9ICRwUb26/d6YZFYagTelA
	bZA/w1yJ5Dyl0tXU317ZxeM3lRfQckLJlJ5NYg5tL53fzDjEvHzr6Ql+
X-Gm-Gg: AZFdTZem1LQhOgXMSBkY9l38mnVDeBgGsFiz938UFLPHq1y79QY3Ed3t/vfAIsHfnRz
	Gt947hDQA7alYdlftI5ZMevGVHM3RWqzZmYUqRlMGX+RilAtxjxBBvSFPuknfHnuxm/eZ6z9zV6
	qS1gHMxHKbpGbjnz26euriTeQ2UbNq/yfMU3yjZT99hf1kxYZDPjF8yHIS5gOMCzZRSKk9JTt5+
	IYqRvJzDLO0CVsiemzwU4cxAC43n07pyGPHW7k2Yv9alAvW6B29V2bu/bKqA36meCTwBmNxmY3A
	RrPxPWTNN55Xi6y9rY8/QMa5igDKLytNCo08s32uPDxbO1yvT0mcQH204qAh9BF/eCDiSoxaH4r
	eZWlK8HL26bnbDsFqmW0gbWN30K1ZejxOuan66HwHNqwrmhc4nY0ETpGi+MK4tOSZ9AYKAYa1Hh
	gSTtBn4Zg0pFRwmzdU3ZELUZAcu1T0P5mb5LsqVWowB+JqxL9qknrBdQlri5VKh6/vDPSnD6PlI
	FYfTi+qeT1oms4ET8WY5Co+moNKOJDe1orM/tqYp8a6JviqOWjzJW/IqkvSwMfPEBqSWavlBckY
	PMEgA6JWerhcu4uQfzZaqLFBHOZE6dX8g5HxIBeFqZ0w3G5STVK5Fbn5QyTEdhCc7asT2T7SAEP
	22FrOIJIoGno5ZJ+wyMdROY/0viA4Exh7Pe2es+ml3Rj+
X-Received: by 2002:a17:90a:e7d0:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b5e067d7a5mr8877192a91.61.1796643672077;
        Mon, 07 Dec 2026 03:41:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 4/9] ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:34 +0700
Message-ID: <20261207114039.491528-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt1318-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1318-sdw.c b/sound/soc/codecs/rt1318-sdw.c
index f2b98eb16d63..7a54658e8160 100644
--- a/sound/soc/codecs/rt1318-sdw.c
+++ b/sound/soc/codecs/rt1318-sdw.c
@@ -756,17 +756,15 @@ static int rt1318_sdw_init(struct device *dev, struct regmap *regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return ret;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1318_sdw_probe(struct sdw_slave *slave,
@@ -782,11 +780,6 @@ static int rt1318_sdw_probe(struct sdw_slave *slave,
 	return rt1318_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1318_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1318_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1318, 0x3, 0x1, 0),
 	{},
@@ -841,7 +834,6 @@ static struct sdw_driver rt1318_sdw_driver = {
 		.pm = pm_ptr(&rt1318_pm),
 	},
 	.probe = rt1318_sdw_probe,
-	.remove = rt1318_sdw_remove,
 	.ops = &rt1318_slave_ops,
 	.id_table = rt1318_id,
 };
-- 
2.43.0

