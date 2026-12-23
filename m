Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004373;
	b=kaGE0HIs9D3tOHhAHdHX4bVgw2zJR5LIevbWVlcHOtngQREwm3BN+dxhVEbBNfLaavkP
	 zrGDevDHDNq3v3yu9yB2iO4WpG78WlFPV8iED6NYE2s705lST/JIQgaUVSZInIZjt80I7
	 vSEMv8Eykn9xlP0xp/GgckEsCVA2eiMZbHgOxnkb1f8wX2ty2Oemn+AyI6SJ0HOkpSRV7
	 Z0mrNN1SB05rm2jmuApzEk/1wgla1BNMPjtF4wE6ndAWZ5v27yGjC2VUJmxBkZWDF0JRe
	 Yz20Es7AaQei5ZYtCpGFWUGbjZnJC+RDJCCuKFS7odPzhHI9tVyCB1W+W86XXnazeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
	b=wKNDtlo4/7Ibs7wW3QvyOSEeapAsGgkE9ZWWEf+JfaiKlL+ymV+SQpOw0tz0OIHWVUMq
	 uqd/szESVES98DQvswmsFQfO/ulBtf82mtXvzSHeFtGbaEt0QpP+CgENz/XevzSBUblGg
	 liw4oPB0HGlINBiBfhAyE/ObR9aAhbjP0YJVWmQj3y9HVqbO+qFHlFJvLuoHSkxK1/yGR
	 hd95lhKEbnHJHYtr8VUCZWLT/6IRfrg5DK9d4NGcfgRaYiylq9M0ZJG16eCB7OvbnTt55
	 Sw6OaL/AXabrm568tvcurfi306pMn9Fkb73FsfTtwJWrGkEFUcCl+vPqd5iBffUhoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="06He/VTg";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBA0606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06He/VTg
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1d18fbb98so10712325ad.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 21:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004372; x=1798609172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=06He/VTgOWsQzb8ARENtm0nl4XGHSLrMWh6IabtuGBfVyM0as+iS6DcBgX8Zcf1zRK
         IZsNhQdGDRx+a84Ihac8Jh0t9Urm6Y0J5Qsf5ynudXv2Li55Fb162mknq0z9mclVjYWr
         rui2K1mIGcHM+gfX9mVRz4yoRWLduaghT31dDiMdre6EP5zlUf1h0uw8izR7v+BMETcB
         oh4ASkAKi5LvGgzAa6gz2uRkZC0tq14rO314Ww99v2rmCOCZ90qqm1WR1tKQZv/+4nUJ
         CuPAyQBA5CV/MMjULEpSHbWKpYHpAu+PqMgOH3pyZsAKGvEQz0wyuAXXXG0Kl/dz5RSK
         1Dcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004372; x=1798609172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=x7OmUv3/9UJ5EEc1BP/XVsbuG1rsN91axLOTMW3t20PGXAtOUF6pm4WYfOtXLD1uYT
         59q0TMx6zxQEG1T01DBmWX1eJyLiBN57VAPz/3SOysbiZPUZinn6w59cyNzaaUpCsBW0
         jAvlrP3SEGSPaBh8IMNj75uK46A2u2jD8Ry68U7GK3vKDi8desYaYFk4xlBDdIDka7tm
         NrUz9Oiqkd/LBTX7b3epo4gW+Dp6eH0mvra8RPc5me2bkJYNFr+SMEMO8hlKdT7v5syV
         dJ6Woqmw+4JlIRuDpCrHSmVvhcK2eu7dvd+UozXuQ/JadO3wAeHjx+zOPIuY1vOcDPd9
         7hQg==
X-Forwarded-Encrypted: i=1; AL+hErF7d/WjFK1CrhxWTj8RQtvxoz5ZadQ+AQKZjmO11GDG2eX3WNI2yZ19ADzPJDhay7XRZvZYKmw5dWvkAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdBVkt+hpBr99Egls9RHd8E1LOujVZ/NiHEocmlXTdjrJzQ8e9
	LpciMCLCq9dmyVvEZ0SFeT3RYBb6z/j3j1E3WAHMrm/bgTJKhVDHZi28
X-Gm-Gg: AZFdTZcIaPf/EgnRZnfcWg65p2/XqRiK+OxXH86Q4Zml9T4urGELh9x8TTPJGcl6bY4
	ucVnGi165aaj04ujOaUflxX3ZKMMLnJpWVJhO9OsPIVTgNUCDRY/xXGnOLmAn7+yZTyjOLWmWu5
	8/UIbeQpSgwgZAuveurMKHjgbS8N6yZdTXO77/Cq70v4KZPYRrShrw5vgv3dsj2KQGZ+6Hrjzdh
	4PgYRmkxe61zs4SB5QoNI2wS3ZHoSDbUT7PBCRA0ZzWG6D7anJ2RgvG/suEm8hb0jrUmzRRWWwR
	lROpMdaeVa/NwVccF+8QdkrezxikXbhjbNfrTDM8w/JdnL30jE+8lxtjN4HMV54M8IP5cKgQyBn
	TWhsRm54EoBX7rCP5jFrCJVuml0sWy9hKbDKdBoqzKavTo88NbLu+1/7IGfqF3D/astj+RuiZLQ
	V+jlOTshxzLfnR8RBZ9JgK/xrzigWdT3YV1h6Oa5Pt3P3QmCruGArPOShYgB4PwLbW1gTJi/Ppl
	4Mj1jrZ4kMTlg/3l5PA/JFBFXGQfsgAvoKX0so0WTFecoedSik7QIyoZgsBm6ybI41Dj3bO7Hx0
	OiCHCXjw2a90Fsy9bGa/RJ4yBhslGbglQ3JrWNpWJkkLawOmemCbbQe/UWbYN+k+jb2zR7m7c0G
	H6NfGDF/H6x5ONaknsIZ0aFqz9amXgcO4rc9Eva8igjgpuOTS2WmEh8Dy3Xi2QriOKg==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr4156674a91.18.1798004371844;
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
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
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 12:39:03 +0700
Message-ID: <20261223053905.184995-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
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

