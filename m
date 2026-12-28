Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456491;
	b=nurgowhOwxKpc8b9oiy2q1nJazYubEQ4UvrzXTXTVUafis9SuTsrDVufkzMzI1IR/md1
	 GLYsgaaw0v9BUFLbegx5vlsat12yoTZxzRpzpUR9ykuM3x0QVMv9MFYv5jRaa4i1hfWYP
	 4AoW4LyEUZ3XjMtBL9NTFayqP7KtCbzbbNbViDGoJ1x1hRMqBVP/IL1TiOhWl/WAO6z85
	 WsMgHJ9VpJBYQj+B3LSChFx2aPv5yEDnsFW2qeNj3qhPMEg1+crPJa2Lsiotq+EYp/gpe
	 5W1Rl1SJDuhL24hjKVgip4e5fQofUODpit426V8+m2hn68ztjsvVXV4g/FuiQx20KDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
	b=lm4GeOqMRGnEr9lFcRKffIPRa/KcTMLUZrKr3BubdUpwoP//O3vyFLPYwnnc5wrQbuxy
	 Ucv/kbmz+wPV+gWMOuzIM3kkYIOExGr8hkeSvZygW2KwaIrGgSP05WsxNxFQcAXnKucjL
	 hm37cLfGz0ZKQlAI1dkATnqA2aGsGRhXQGDjSaruiCerkhxLz6yB1Vq3E5n9q1tGzwj+h
	 XJv6KbPEn6JWZaaNjgsrg6oh++ZtA10yw3lYfqkzVQ5jWIUKCj91a5U0PsxmSBhDjO8fw
	 ONOVQCnA7W6qEQT6/z+zYAtp1E4EsIxrR6jE+peLEaou5CyM21lgyRZe+Xp82NC6REw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSbkDGfE;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5BF606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSbkDGfE
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2540351b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456490; x=1799061290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=uSbkDGfEy0QJJnEVqyWe8Fr7o+dAhx2kyWb4yT8WWFtf7pQVyprpvR1FCvz13k+nU6
         X9pFklimZ3UZXYWP/ZyjYuPvP7v849XE0qiNLHaHWEz/4+lm5JMsFmJCPS/OAIoC+kdl
         ofdXuL/8fJmW1ti/bCRdH6nrdCE0cg/mDvGJdI6AJudWSPXvviNRh23DjUq8ZPb4rvuo
         VUjSEL6PqSXlFMvCkd+u2wc/OpYLlF0KQePn3o/RWHBS4nrnEB6zgNYLdY+4C+QuyRCN
         idtG6/rkRnVJf0+KcYOJqPsYTYrMC/6Bn9TYjRRxBd0UXES4gcxbb2d8Lm47SXUQ4UBz
         L7yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456490; x=1799061290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=HqqWLmBSWkzZgudI7nhG+7luiaCGnKcotShfOpUm/vv7bRQB+6XhhG5EsdKqxVnf5c
         8Hn0zNlmtFN8GSHYuuG3mJlWprXsjmQ/1LZtP6+ecnDqryxVCTBtgZSswSTmSAV2TL8n
         NTZ4HTX9KVzWZNVen8QJFD+bKvL4irgMP0oAeDr7G/sz5VpHhL+tZQ5A4yRYlSlddgdQ
         j+A+Brqn/XpTqBYQMvATxfWUwc86XsMTZjWVfGqcqtuX4z15sptG2LF4U/ceam505u/k
         tmgHHjRfBfsbqJjq93an604FiE2Z8F6YrdUEYtSJdx0q0zojjcpLC8FLa5O3s/yDLObd
         HDlA==
X-Forwarded-Encrypted: i=1; AL+hErH2/W4EnyEm3ZcaMB/5la/kPXvmgSHPZ4r3NQ2gnaOz6wqjUmTWTPiPoNG1mUSERODs97hF/wVSzc5qPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIrnsYTyS+F3+T/BfA27u7RkdjlOl8eHj77IBB5BuXb3wsyXWj
	p/RhbqJ0RJPku1F/2k1UPXhoXqbX9Jv4u8HLxf8wbtQNbiCghIg+++97Y5vZ7g==
X-Gm-Gg: AZFdTZcik04cP6RjxasStINeQd+8BZ4SRvzobLjn1QdQmYE2K0nhEHHy+zTmWNdQ5I7
	TpTwlyibr8PHscnl92MomnhvZ35kMYBFrxQk8iLtMhMQkftY8wr3mQeAg8Q0hmA23p2wgm112Mc
	7umTSW8D6Zf0MmfHGnjp7FO1hFKslw1B6aOJhA7eBXwb8sX823XAhTN0G5Jj1kqJ9zppUMHF+kY
	jVgDvPU5CgtxwSkTVwbwuddu25mTpndotS/xaYPrvi7boPs/Icp142O+ZZY7guBYsBALjieU3+L
	dlY8OWcA3jnFnZHHbvw/I6p2AVyBxhoIfvvX9Jxy53DMAZm/Ye0o1Ja96+Egj1r5ZthP7xvSIsw
	R6ZOfCA4ywNnzpaug/FK12Tay8WAzC8NU40Fv0Y008E3YYxozq39RYO8UkybyjLSwuzlS4VnhJA
	U7pSg/O9ch9+y+m6IzFpqNBP2Z1wCdyYjKz0l8i+hGv/kdVXYsOkkP1PqRoBduRj49Y0+LzdYRU
	1y8lMdVUlYSSd1nNqOdju0Ibw+Ot2EtSYYBmjocpYQgPItsXfL8Gk6/6Hf/MPLMcC3P4O0wmlP5
	iQgkZWbL6d7FmF5csKiW414NGH/1oxbd0+1ywjELFd30NNTGvyXz3TNOWnZgIWlinswgG/10rd8
	FAfsp2037fG8JDqYw8Dz/8QIqbLaVg0961froVVDgl/PVVKZsWy6LGzkuCg8GGi3MnvenA+Gp9F
	mesO7F2/Q1X8k=
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3bbbb7d3e31mr15977572a91.42.1798456489883;
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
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
Subject: [PATCH v3 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Mon, 28 Dec 2026 18:14:24 +0700
Message-ID: <20261228111426.153806-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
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
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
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

