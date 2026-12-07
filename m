Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643684;
	b=jGgq83xaCiTSvW7XmKMQAppS+tzcLhxQIVeuIzzK/2TIkFbTr29f2XO4b2qoIAYCgdRQ
	 ix9Ykz7cogPCJ7R9X6czHFvqhwCYYpL0Qbgo/ypYPDQXp5R40vvIGUueSXT4i1utdKpaR
	 RPXgk4y3cx8NK/KzIjrY9LJH/ajiUkKUrse9/+Q/p2xyABZikoVYffSAN3C1BIrbSXMUB
	 YUenpqmMDkj19nMVWRuV5Nf43Rf6jpPCxHMcZHFq2gIMlAPNqjS0N8xeSyZ7+D7CLaIHL
	 1cI8/zEsHM5mFYnjfcWocXCGmIAx5mPQVVce91+4o3OhZV7DrzLdG7SbipfTvzZjg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
	b=EcS5s9ISLmdTQpZZtMc9LkgxSzFXp9ff0bOxUQdZLWOVVCGIxm9U2JS1F4sCETpT5T+I
	 tVVrci3yZK1qAHImeBCGLBIrHyIJGOBoA4L/btH2N8RxvPgC/BFCE6k+Dr/qVTks8YJzP
	 ch91sI3UIkcK01vFfkAsrZxQuJmmrc4FRPMDSgVdqM5qMtvju6uplRe7DCxAt8JJYj4A5
	 5rnZxSu2+pHBplSGXkDVkXk78xF3KjtyEMSR5X1ysqQZWjVcaWP4qyejuHA+v48tcnrw+
	 udM0RpN+/vll8dJ2XzSwSAyLj0iQnuu5MctBGbpcBoZQa7PEe9/gbrG9HTKNOHvdpXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFxvNnXb;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FD9606A326
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FD9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFxvNnXb
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1249596b3a.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643684; x=1797248484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
        b=kFxvNnXbojnEjcB/fj2Hx2uyyD0tZf2P/0Ni2SqD1vzWhakfodD+Bfax5iRnXsPS1b
         uHDEhGC6zOoWc17qqzTAo8CNU/Nhb6hwpXk5fsdATqquO3RCZeoh/PzgsPrZdJlX2D0/
         1vcGf1rRBeWjQVEtR57enXins+N/FMgcRaHWOPcWPoQ3gApwKMa4Sz8RNyVYVwgdU4IM
         cn/RVZM0tpADPpjCLd3g0v5hEcsLGz5nNHT1pVqQ04bJ447mk4gqFsxgUphDZl50MJjW
         Ot56JZk97UZwcHyE99HebZp5UkSZ8N0w/APSBvzTYWM6C40+0ktIWmN6IqIC4ssCKTub
         08pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643684; x=1797248484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
        b=T2UBff7NVfFNFIxRFBRe0BEJ3IMFv9QRuEJDRGwF5d+rwNz/VY4kMVBtQP696iMLVf
         7QR9aj+0PWL/MyM1LRT5ReSIri0SMn3lm+i1mkTmiytNvJU9B5G7tncxUAEnK6UmnGps
         4CIU4WCpFWM/MTgnhZLFxkZ/pgxCv96eA3FPLKh3g+PZccBWize0u7sGST/NnDsJl1Hy
         hUeB8m3WzcUVvLXuJADr1UUjhZkA+bx1ZpnRAADU+TBRYVUtMrpe6+9YSpPbY70q5/6W
         Wr6E1eCpVzRarmoiuts5S6kYnkwnTdAK0wwOXWEg2bQu01hM2SOESs/Tx0MRPjzhRIlA
         4xVQ==
X-Forwarded-Encrypted: i=1; AL+hErHBzDRteDdHrJ1FnJjvUoe89vRLzjgecbtvar//l+MUVzsqK0USxa62x/3Yu0VNfKSI+JGzOuM37qfyxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3jn8lr/ZNueuhw9irzGLbuhza9mJMtAxDKy2IZ4tlEzyHDIvL
	gjamYEw3ihocwB9NDsM6wZmzyl/w5V2e5Vaub7mtPZnIxIK1Sglqk0lA
X-Gm-Gg: AZFdTZfcwlJgtycVXFYtUh5VF+Kl8CWYIN9h/bSoaIsGUawc4IpXQpbkFP8v6FEskJU
	cCeHXB9AO4xAaUr2kOgt5NBCMA2U70dVtjcCESuJo06nkHhEjQ0ybDuxV/jnuJWfsQAOB657c7E
	0Z7TIlJW/iMDMbbDf9HbvZ8De6yFcbWi6GpS1nJHwzc5DxMjsmb7UBihGbHeXm6ZgUxMR03oNd2
	U/XdjczGpvZ93vYf2U+uJIY3l9W2cXK5ujL3QazEFOnCHZOURCecEn/SJGTvUrGUz1n2a9lo0S0
	VNyUQG3nhaUsSD3absRCAd/2NXd8/rj3kkmCwikfDzFabNJGzpdH4dV095iqqnRC/DyIHVOpiiy
	62ATvVe2hAEfRbc5jNhMJAiC65xbEIDdcyj1cyLXidZk7b0gm3bp5z/smVxyIAbehCqtyoFCf2B
	HVuzlN9n8vsdgTDbrS3jYzGOIauKVX3V74jH7psha4Bxl0xJtW0ExXBqEUeoeOGvajA8/DpU+0f
	JPhGnE8pAAXJHHiNQRXC46Yn0j6yWLKRjS+52ZPBYVDnsyT2GfnzDYQkMHI5mgVEhF5VcREIJv6
	urRWzthAHBwAvBVj9zpHbR92SMVfV0xY69GfTJKxn2by7ni2EoGIJAwCIJ4hL/w0ZQsEK0iddpJ
	Ex77gxXgQ15sx2ddQRcA+SqpQD+jpwk8hIKFA+LsoXBVk
X-Received: by 2002:a17:90b:5306:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b5e060052dmr8523218a91.12.1796643683862;
        Mon, 07 Dec 2026 03:41:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:23 -0800 (PST)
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
Subject: [PATCH 7/9] ASoC: codecs: rt715: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:37 +0700
Message-ID: <20261207114039.491528-8-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt715-sdw.c | 6 ------
 sound/soc/codecs/rt715.c     | 6 ++----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdw.c b/sound/soc/codecs/rt715-sdw.c
index 83a101fa1ded..4ae67c7f2d14 100644
--- a/sound/soc/codecs/rt715-sdw.c
+++ b/sound/soc/codecs/rt715-sdw.c
@@ -469,11 +469,6 @@ static int rt715_sdw_probe(struct sdw_slave *slave,
 	return rt715_init(&slave->dev, sdw_regmap, regmap, slave);
 }
 
-static void rt715_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt715_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x714, 0x2, 0, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x715, 0x2, 0, 0),
@@ -528,7 +523,6 @@ static struct sdw_driver rt715_sdw_driver = {
 		   .pm = pm_ptr(&rt715_pm),
 		   },
 	.probe = rt715_sdw_probe,
-	.remove = rt715_sdw_remove,
 	.ops = &rt715_slave_ops,
 	.id_table = rt715_id,
 };
diff --git a/sound/soc/codecs/rt715.c b/sound/soc/codecs/rt715.c
index 2a52ce3618de..ba18e6b49085 100644
--- a/sound/soc/codecs/rt715.c
+++ b/sound/soc/codecs/rt715.c
@@ -1045,15 +1045,13 @@ int rt715_init(struct device *dev, struct regmap *sdw_regmap,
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
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 int rt715_io_init(struct device *dev, struct sdw_slave *slave)
-- 
2.43.0

