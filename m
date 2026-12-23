Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030295;
	b=YzQqZxol61pCAEYwJK4DyKrWv1u7gUqoroNDmElsK2UWD8Yc2gMk4qq4BNeZblGml0U9
	 PeRgniKz9b9geAjb6UplzJG84cZZQG8GvcO7lyhDdK3wnuRI4Z5CfPFhOUPHTUImvwjn7
	 bw+RbTZQHT0rG8J3fRY0+MBvad1wsEwV9e5pExugIyd4jAZLs8SdkmNE/ddo8gUZtLAPu
	 euAR2kctKiRy/9cl7kTKeheyUxymhkwCO28E9/IUv6DjYLIpT9/FB5hLumKkEa1Wb7uWC
	 3O1vHpnnYurx+4W4vz+tQCiXlDhh7BbMxyNOa5F21W/SjCHtodyS5rPCAcyWQTxk1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
	b=5bi7zknstC4h6Lzto2QpKIRkcvZ31I4h2CgAGtxSxPVeCDOYlSSz8J/4nl1W0wOINJAH
	 p/7pEgI+8413Q1n/L/Qzi+dgMDtyUGt4Lro138v2NXW7tIith2VSAGWUPXwOgpKzXaakU
	 t0FspcHwqHwBWgtqqb1Dm7wB05ZH2E8cI6FY/0kl5xg3IfFX6UFZR50WLyZKYlKPuXA1g
	 9PGOchJCL1lRAOIwSr0JLsZv0kCuPh3XCneFuDSN9i48JW1y/36ar3sJeOjDq9U5Zy7eT
	 5O28Lg0RBv/QtToF9j39N4jMxtT7xPY/25NZNpJvGwMUOSwwFaYUj3lzwKqo1PCJdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvgSXiV2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F086606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F086606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvgSXiV2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so2023247eec.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030294; x=1798635094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=HvgSXiV27lWDs2GlSaRcF8TC52aBFSeeZWEnXPWjJoZnSsmYhMvIliw6+7n7c7QI2q
         O4rPLEMew3I1+21wKPwr8VtiehC1cyzGVafgRx9YSUu4cDP3qQvTPyVF3nHwJp1a2kCK
         +jsrHHz0v3Inm5QsrzFtM7GfIcGgDEsdcJ1RMC2Zrh2FOSVhAt+UMIVVJA6LjcJnBtWW
         7tScHA3Tvz9SU56kuQbxjCg5X1tnoSwIOsP5omxJ/D6B2YD2FNgtGmo+aLqvzbVRwNA+
         tX4LscbN9P8MN9//9ALmSv3bL1yK4XuruAbDYxxjGQaP3AYTcDkxpHwrS95kuS3R8ucm
         WNZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030294; x=1798635094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=J5gTYaXJArI67Zkcjx72cwu2jhH4dklB0pTYOj0nEO9zFddMwDqslAEoRPXlgP1nOi
         jGjxI8n5/+rZ2g4LLrp30dq9pXQNr1qP+JCoZkwtQLXPgOnuyt6dN7+FtBc/NdN+8ZKf
         kAe8SIm5me8lUXb52nAXpOLFIKt4E7uFQUNqmGV9MeMd9peKaLoUii5oCdneIUbb4XZ8
         9Ch4FUXOmXgC0P4v7CSJZ0CzUmRdTpHCVNjgTHTJKT8uYckINidiYsCuMa9ecBJA3fxW
         CSuhSLLvDdBrwuRbdJL1MCK5Iesx9qWqSNnLQznISkkAoV1CCEj3MTlqkCcMmhACOpdx
         KlpQ==
X-Forwarded-Encrypted: i=1; AL+hErHK+uMu/gtIcN6CLSeaLxU7BQtPaDqnZGEGQ5X0sSceRRVA+w1dIwFAAGI31ytCg8lEVW/wAKUOFCElLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOmFURO87BkmexR/xAh0M9fgr4a01W/qA//g6uqsnnjuuUT7O9
	Tv/BbeX6jjCz1SuvSzk5SGtQuDwcNBAvr91aW7CjrzdsjzuiN1v6qBds
X-Gm-Gg: AZFdTZcgxXO5bLF6VYujf4/0llj4CeENAViL/sW9NKED4th4935NiM1ZE/O7xmAx2cg
	l1cYrzg6Ji2TgViV2yB38kqW8tH4miPDfc6EXzAPfSHHS4sgjsHZtoDk6UETW8w7yVZnQDt8NRd
	DpBJrjHE88DJzQ2XXJo3cQYzkrRJhIyb6mGi2q8QRyXKupkJZsVDuafyjz++0FTG6Wou+ZwuU3k
	we99LmT3s9/n8PAc2gMtzHrg1OqAOZUdzXsYPNJRabFTScxdEH8cJHNTFZ/ex8KvMCbYl/s/zVd
	s2Y8Iz8bFkcWkjf3dlHZE5lbEcH4qiVWN8VYEloWQ/uaxb7r9VKgy3q1fqPmMAEJ3Mz842nki8m
	9ZQtj7kj8g3Jp6b/NDgJgqd/qlNe+DjuOhTfh6we4aLIa6DEJ4uXDgMh61UUcJBYm4VdH/z5YiV
	puQtqtAd2rQ7kniVG26iDHBU1EwcoSAC2OC1mgRTe/P3AbaOK/3ZY/qu0Kffp9jbNNvpx91H2uN
	EX28CrzcLCLhgPof76nvFO/AJ8yQuOBxb+2yXoTqQEZvHhBtnzllkbU8RufoID+QeQN+eQY/qqb
	peLlhmWT73aDVwxEx0hlRewUU4JrWuqEqL+jtRjPIFFZq9kZnXwS0Kucl0jMS2l11Mk2bZB5g2A
	ILnSQm24iyQtZII0Wy+zVAjUjJa31jQBryQMefxXbLsMCIB+lOMKtfs1EBL4WrRbuE3BtoUx1yK
	et0pPlmEPw2WdWSsbLV7yQh0ZH4g==
X-Received: by 2002:a05:693c:2253:20b0:38a:c691:1a37 with SMTP id 5a478bee46e88-38ad4ac9421mr6629318eec.11.1798030294115;
        Wed, 23 Dec 2026 04:51:34 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:33 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:51:03 +0700
Message-Id: <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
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

If regcache_sync() fails during runtime resume, the driver disables mclk
and returns an error. However, regmap cache-only mode is not re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while mclk are
disabled.

Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtime_suspend/resume cycle")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 32f10b1d0d22..d518362905ef 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -111,8 +111,10 @@ static int i2s_runtime_resume(struct device *dev)
 	regcache_mark_dirty(i2s->regmap);
 
 	ret = regcache_sync(i2s->regmap);
-	if (ret)
+	if (ret) {
+		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+	}
 
 	return ret;
 }
-- 
2.43.0

