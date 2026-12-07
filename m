Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643688;
	b=18ifP4HOi35ZEZe2e0SkuhXtka52O/WixwZOEcyqSdvxCYGPrIevcWaXPpG3KZs31Art
	 BJ61Zz8fave8vYxhMY9lOfml4qAamp70ZzEKn5/Xu593hf2ovdN3cOdthzRiOLVjmerNH
	 rC6zsHBOHpwFjSwSQB/i6+MbrZuD3JBCRcYoDxSvtM0zea+dr5wotG7lNZ1gpEk8qE9xr
	 r06tOrbEnJFCxm7kw6fkmurZWdgAwQGS0Kfa34KQepjWEW8suIqkuC9F8PzZ/EwV2plEe
	 JvLmpAStp71mQ+l8QTc/ElwKYuqp79eGDGxShbXDgBXbkZn/o7KTz3RoJrNav6wOT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
	b=TFF5+miWMl98EMbm4+h1AFPpeAKOjBiNb1+r9GZwbXcH1o2r0R5ps6Fi+COIbZ03xVqp
	 lTndZeLxoR/ODhd3ejqlY5be8fq9fwX+OEs+WQ6QP7G5AFTcLwl/QoQDNPdz6Ac0J0um4
	 gOwrYRI8ftod0KZzMqekdVBXCJra6EQYiWL5MuGuy0swGLXdZJ9ErMppsX9dX85tuBCWU
	 8yJ4SNz5lUiKEkzg8XZc5DdJLAkexZtHLLxqXMmkAa45kSexnWtrESwAi55TuxmyOXVxN
	 nJtNFMy5wurrm3z67xErYXpHqeEOazAPZaekfeG9/INLRfGSDYiMHmwoxVnqLBZA1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dKLpf/BO";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F040606A335
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F040606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKLpf/BO
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1462642a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643688; x=1797248488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
        b=dKLpf/BOS4pl/B6lU2OBLv4zbQppRBLWpJ9NyHzp2HBbjXC4pPIwwFqSnXXGseFpM6
         iPBjTlGr4XLVpddKK5oZT3yESlbw6r1VS5yvyTi1/ZWzpY4f3AslNS3QUr0QFC+90ZL9
         z5JpAM/M8WSxKkeePhU71yk5q/Jry54R06Rc7rrlshsPCA99qZRHwrP4F6nYDLl+lviy
         PHsZLLl1t4sNdjQyb7fhKnyPUcCfcQM4n29CoLpPyfDFJ9escUbLKOtuW/fbTLzUdAoY
         SHwj/JirpZ4U6o0eP59ea17wtVNptkym6JoPoT2CyefkwdNml8N+rYCnsEVQCQYZhvxV
         SBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643688; x=1797248488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
        b=lHZk303f+16bMFcwpXRowhq8ak8KlT6o5eZmnnpcyZVQIoFCPCL3iilVL2DFWk7Wc9
         pPfXbc1302TRw/U+eWEepLVkvKuR08cvalGqGjq7sIvBv5Z9xxTCP0pokl+aQDTEaCWf
         lRNg8nAjp4aLfMeN6GgYjo1a/O7+feErO+5NCIf6JSStJtWOZZWK5YexPoAf6JYT/Afn
         4GYzEvi7e4phe2MEIZ68yoOYjF3sKEfOyC1ANy/nn7/Ypao4CQnSPLcatysCYOXyQNqB
         j9Pkl/d7zQsBTuMhOM9KT77oQ62KonDIHu9D+c6E9eQgC+BuTmRYfusHE4OLk7SESM5K
         GNvA==
X-Forwarded-Encrypted: i=1; AL+hErHkFwU7lH/TC9foWy4hIQVu/sCxthEkjyd5E0GnyHodoTUqXNaubkZyBdxogh9VUALNRIg+w0kaEAmNwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEX5gwDpeLURrbpBxQFQp3mZiY8aVAkWBDrxCmDt+M2tKarIL+5
	qHHY85W2muSomoqi3DlosF3p/l6613b1C6/NZVPssyClOtm0p1tblARU
X-Gm-Gg: AZFdTZfcpt9fmjWhKXFYSK3AZKpcwUWbu92BrfIIrj/FNnkW6yY5HTUspK+3Nbprkk2
	Eid4sLsIYcxDSYtJ6Td0CrwNhVC9QFo9li0kdYI/tybgJp+PEQ1CX4lLzOFLZedK/a0bhriOowQ
	IXhwKMwRTQmf6yaAvZY6ofbunh2t6t96G0NpgYMbUEvbh9iO4nOik8ujJeraANETH0byAk+IoCa
	ZCNfZIOIJ2tsZ9kWXRRasuCu0IIGhR+Eub3npnj6X92w+hNV7lG1xyW9Yvt4sjStRa70eW6ToAq
	v4A3i1H7ZsedzSOchgdeQUgors/AcDHm5enVkB0wnA+71WiQZwPf4eaM51QOMu+G2zrdRKbwIpr
	9kl4rWqRXVVaGkVwl7TCq+D497BQOlyf5YYtvhvz1CpfzfOt1ZkWYZ2AakFgUFKs4BEowrpZ8Z0
	h9dXSCSsqxlibpi+z3EsKTk6yfQxiXf17IHQZehNIjLb9DpjWds45GiAFNUBQzU4Ebhe8ad+KNO
	xbR4kS1XV8l0nvh+JuOgkWfdrnSL9LvGFymMlHYkI3G8vMu05hNPNO1LeLh41xR8TQh1brbh16Y
	I8CmBTlQ3dd7b5hWe7NKFc6y/CcFRE8TRyQsTqi5GOAw1ruuMRGxFofIjY9Bq8svguimTAr9Q2k
	wzG5hOp9UJKKuOsLrfmbtMHgK4jB607/4FN6QUtplWWP1
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b7e59398b2mr3444878a91.9.1796643687735;
        Mon, 07 Dec 2026 03:41:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:27 -0800 (PST)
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
Subject: [PATCH 8/9] ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:38 +0700
Message-ID: <20261207114039.491528-9-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt766-sdca-sdw.c | 6 ------
 sound/soc/codecs/rt766-sdca.c     | 5 ++++-
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt766-sdca-sdw.c b/sound/soc/codecs/rt766-sdca-sdw.c
index 8e76bf725ccc..533d2bd763d9 100644
--- a/sound/soc/codecs/rt766-sdca-sdw.c
+++ b/sound/soc/codecs/rt766-sdca-sdw.c
@@ -225,11 +225,6 @@ static int rt766_sdca_sdw_probe(struct sdw_slave *slave,
 	return rt766_sdca_init(&slave->dev, regmap, slave);
 }
 
-static void rt766_sdca_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt766_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x766, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x767, 0x3, 0x1, 0),
@@ -329,7 +324,6 @@ static struct sdw_driver rt766_sdca_sdw_driver = {
 		.pm = pm_ptr(&rt766_sdca_pm),
 	},
 	.probe = rt766_sdca_sdw_probe,
-	.remove = rt766_sdca_sdw_remove,
 	.ops = &rt766_sdca_slave_ops,
 	.id_table = rt766_sdca_id,
 };
diff --git a/sound/soc/codecs/rt766-sdca.c b/sound/soc/codecs/rt766-sdca.c
index 547c55e307ab..fddb6f46a60a 100644
--- a/sound/soc/codecs/rt766-sdca.c
+++ b/sound/soc/codecs/rt766-sdca.c
@@ -1262,7 +1262,10 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	dev_dbg(dev, "%s\n", __func__);
 	return 0;
 
-- 
2.43.0

