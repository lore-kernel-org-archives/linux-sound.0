Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643669;
	b=dJ4w1TRFCRpQcrD2yQx6Ie6suwY+cMqCJzwoiG6kbxXJLOw8jrW8wJYRF3gXqPUivVt4
	 PGVimWLjd3ev42xElLnaLG++KB2y+xwAsMrUfOlkMvfZUolBssPoZOOMJoeNf41uP3QJE
	 b4puTFeg+r9rAfR9jxj1Kq7Q6WkVNgNBVz7bKSWLKRowN1QGZwGMymWdCrc73I50G+lo/
	 ovid0VfIz2PK+CkmLiNQtWul4saEwfWiaoPF6dE4LZosuAeptR+gXUsqw3wtIpt4/cpdK
	 uGZdoROe7O4YyLLvEF+zohvOUVbQBsDGU1aBp0WQiBPrXPi6IA+eHFvTZdA/nG6NSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
	b=32+JEuYMGcsCX+ObhwvEQAqk8ATBHU9nwtn8qhD9wPLryJxXXnRzRlefouvoJcZ3PdQg
	 t18MSfVHsIA+g9roEJGIIgcoNtJ/hIYjNnc1PAgqAeVvS1Y5QreTZroAc/jPDrlMintyQ
	 Q2URPFSD4hACzadm0zPEmxC2sus1L/bZ0HZTabVb+dITD1PfsQYutWrKSt07Yh+4PC0S6
	 csc/VC7v1tNNi+DHBib9e5WkugJa3P3f64GGXpePcmVoblTmH8tHPWPi5YKkfgsHWGsn7
	 GcexodhuBicoxjzHpxERSuGUnIzxOilgqba1A01t7jNXw7OnpvHEjjWZ8RSVAT9k4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nvcwy/fy";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1CD606A68E
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1CD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvcwy/fy
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1065729b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643668; x=1797248468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
        b=nvcwy/fyglBYEgAHJfguv3n1f74XGqXgDSjl+PfrcjEUgU2J3UT95h1PQIL8oh1D/H
         phr6Gw9FPKA/ij34Urco9PnneCpHOYApuQwTQbUblR8i0DK4TOZ2Jhh7vXBJ2Q9+6OU3
         CiuJ7cB+a2wkCkBGdHaeJ0loHbiht8UOUncBj7xeZw4M3z3h2AH7V7FXUastJBFEUK6V
         ra0gXTJ1tVbuLZI7hhuLAMD0CDBzH/eeLuTsYs4UcgWRw10ORsPv5b3pK7IN3zVQpPfh
         1FtbsR7QbF7xMDtWs8qNEtYVqfX6PFsJQcICSvX8y9TKwhk4KSD2UIcVOVBFD/s/QROU
         3Orw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643668; x=1797248468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQaib35pKj1nEK6KvLvz/LuKaOCOFP4jUnPpba7NLgk=;
        b=c9iPaaSvIJB9umH9Ka/NuZ1QDUbygG361vCK2uNm7LYqqed6QkViKfccyo7eoxYtsG
         i8fNX9gx+PqyNxtPbJF10WLscn8B03Gal6H1qkf79ZyVKvivfj5+VsE/KhRLAC8uwod+
         HVMC4gLPZt4YaCjeyLvgVN5VMhBq6SQYSWMaqHjBmB3bxB60MQXCdqvBQPlwfV2Vn8wj
         Rw0dKc5RQh2DfHHFgSI8L/pVbtSbPM4LvNjk+tEOMsJBZSx0NZE6f9+QxH+q6rVUKSqE
         F7rIyYgL9AQlR6apC/i5YmkojNfiCNkfbggTPsdziWOocWqrbGCnmxkLwd1WPzZR+zd1
         fpIw==
X-Forwarded-Encrypted: i=1; AL+hErFT/HHpC5Kcc1h06IVA41aHsZH7Zh5A0rFWRA7hThIXxs99+uTQ8DXZuP/dqfYLZXCx78L/SjvcjvX44w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIcWb48Xrv/PCG8y03huqksCqNjChAsrvEpXHOjSwr4U/1EHq9
	zeUZaqyluE5q7UnXcgQZDQScin0/jUn0eSlVuLCuwOLV6Lfz6KzmFM1e
X-Gm-Gg: AZFdTZf3TgOGHQzLm+72VSmlzSzu7oT7iAXm5OXqEweQliaAOAIIx/rgapWPSZ9hwgm
	3D6k5kd8D1Wy1gWS41ZSF6noe+FXnVRLeAZ133c2N+A9gm4LVUw4BSwFQYkMRljBed2XODw0cKy
	F8PX+43xFgEPdmn9/b693cvGDWvaCJv+aH1YNHpEAoMy9XbuEU7EKGAw3h9PjVw+/kobr4hSmFK
	sUO4JTYtlxhz3VWI+i0wR7GVCjvZxlW/02YRcLO61uTBVaxVPj7Z5KmcbaPgg7ncTpB6czRzVUm
	ttjFy4xpyqpqXUNMk5LlEiWxjTANJ1Lyg1j94ep/f4ZOV9lx7JYNmYn9iBp9U838Kz2y3qbSQRU
	euEQqPHn5MxFHaj03dSkzk2a5ViTtRlTD6eOltEuc0m3Q9Vu/oi/tHACPzQ8J6tz3Zq4m3BGT6g
	lj35XzCiuU0s6at3Y9MfQoEDi5BqTKHUxQNH2XM6Gv4AsLvCFuTY3CnT5Z5BKKpuDQDwuJeCuKs
	DjSNZ5jtfZtvWnEMUBAq87vjFfsp/2tW6wOUBzuZ1y+BcY59/43ZmDlWY4Nm5j3Ta83sri9sWX9
	/unw/wG4z+kywZ74JH0bIAva2vsLrXbExTGc9J5uv/IRqzB1hhQlT4+3XTmeUFyS9VEY00MybhD
	9RpIElRLOY/hYIeQpIVeMETZhQ72cNQRGJOLUu2/aAuhZ
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr9948914a91.62.1796643668145;
        Mon, 07 Dec 2026 03:41:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:07 -0800 (PST)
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
Subject: [PATCH 3/9] ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:33 +0700
Message-ID: <20261207114039.491528-4-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt1316-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1316-sdw.c b/sound/soc/codecs/rt1316-sdw.c
index 1e33b6d38226..50736ef6938e 100644
--- a/sound/soc/codecs/rt1316-sdw.c
+++ b/sound/soc/codecs/rt1316-sdw.c
@@ -689,17 +689,15 @@ static int rt1316_sdw_init(struct device *dev, struct regmap *regmap,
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
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1316_sdw_probe(struct sdw_slave *slave,
@@ -715,11 +713,6 @@ static int rt1316_sdw_probe(struct sdw_slave *slave,
 	return rt1316_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1316_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1316_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1316, 0x3, 0x1, 0),
 	{},
@@ -777,7 +770,6 @@ static struct sdw_driver rt1316_sdw_driver = {
 		.pm = pm_ptr(&rt1316_pm),
 	},
 	.probe = rt1316_sdw_probe,
-	.remove = rt1316_sdw_remove,
 	.ops = &rt1316_slave_ops,
 	.id_table = rt1316_id,
 };
-- 
2.43.0

