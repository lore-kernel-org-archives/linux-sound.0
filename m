Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030337;
	b=gNF9yx3xRDnA+vLYP87Xz5fIcDctrT8yQ6ZWad+Y1nFMd988t5krAHgDh3wOmLiVkYGe
	 PDqFI8hIsKBrIwi5Qskb39ZB+BGVgB/eHiHtFfjX/igffohNRefo1iDhPyq/2NzGBI/LT
	 CbCn3kl/bHQl2mDxC5B1ktA8nqTi3YPrZX6fIwiAnyRM/ZxFNPEgNR91c1n2wZBgdhPpS
	 0+qhfjw5ERh8loe18OBFQhN82eChUG+6ARkf4sqLAFn0UmksJ0mUmj4oUW8DoIZKolOjy
	 ucTR+uMzyAydpWu3thOSBN1CNnh4bwAdJxY3AH9C7FFgLwiJ8N6+u9U7qu3ivnIAUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
	b=FgiUc+6kRLXZlqXalFEOffMW+/4Dt4TlAO1gfCCjhS2U9aXEFpObFPsgDfGlOG73V1VD
	 R2JOOkLWYBXXFWsxSXsDBYdeiptrZePY1PoWkd8gfh35MSiU9YLpVJixZLg0z++Q2Etp0
	 0gF4Sc1H4VAzM3YbBkkwYoyfHctR+TUIA/WX32HzWUd/IZgjxUbzCTd+BP0inxDyoyTUZ
	 zizExa44nx/ZgCfy5RzT51UelG2RYkTuq3uM3qhD64hQ7cUIfvSIPuVLX5hAYjOYwCpFH
	 IsKzM6479aylHfKuUzlZ/83bGVCKp9TRU2PtTXLK6nIeOVdZ72lz2LgKzAdjmnlwCfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cc40HKzt;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B048606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B048606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cc40HKzt
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso723471a12.3
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030336; x=1798635136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=Cc40HKztybB1V3IqBXaPvJVypWhoZz37pF6wFYvBQl/C6diQZB8kwhoZBAyCN/w129
         mpEQiI706y5FMDUoO+n34eiiTRN4SmnAORGogQ6bi0UytReaGXal/4qXE+Yq5ADlwOm7
         NTm+EyFOTz2WdR8jhgmvn4rfspRnr8bqzVjJb39gsZyFozyWQwf9yxCdmGYlBaS4UNet
         +D9fBGwja9ZGBj4E6+GUyNqP0Ab5C0zYSjxxfvZo0LUZmDejS5gD2Lhshmu4RIeSjEgB
         p2gKI+WEVDg09j8ReN5FCkVXGjM5yc4hL3NPKP6eZQzc3k9UlDZiayToF2F8KICDlzym
         00Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030336; x=1798635136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=ly4gdFhkE8ajHX01k/6HtPqHiaP0DvoXsZcAfjOhIXwOZ7YzZy9HHNXjpZWOZ8V+p2
         V0xG6/3eCfItryPEIyg1kuRFlXw8yCRf7hwYOBYztP4gfQXiP/vuwZssoU5tjTW8WadG
         nx2jBs7Fpe9RfzJRiVIeCJb0q9fHcepSvI+IqdbLvjIDDdZbxrmpYfgI3CpQAUSz5t4H
         JilKsNfM3RFYMZ1N5251wAtU8FBt/CjmDQrgyqZmdhAWbIYUhRBshDVhIdEwT0fRuuI8
         4kB8dhXN7dvYyrmRo4UnzZ4xJsZAfZd1xZX2egelzNxRBDxRA16FDqzv5YQAXG4qxO3r
         yyew==
X-Forwarded-Encrypted: i=1; AL+hErEd3IwGlTPE7LnN9irqpcW0f5LwtUfI9yjvTNbHCJMx6xH57IcTPdF/0GZpjBXe2n5o2zxmWK+DIZaBXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGvG3KGUXcvGghcDpJYxjQt6fatayT/XtVnNHKHTL8UtDWcbwi
	H2u6D+wILtQrdVShvZ7uTtMIjmVZXlhy0TkaonGT8w+f4VtIiIEf+oNa
X-Gm-Gg: AZFdTZfwFz4mX/VTfWGOCH3cUbErl1fGWExPdWizrSTogbMr1yKWTVpJT4toTQhb+9I
	xQGMSgA53WwSwUVpL4sqvZJn3DsvIoF6qlIrU0RI8fv3+9PIrD8FYO1t2jemd5mUNGPkPqbaMFs
	v6EmrZI9F6bsBOGLGysapVaP4GiZpNYbD6PCaJHBM1Vcb9jdJGpkBR5v/XzEjaSmk39G/PE9Szo
	jG1mxJy2fzHe5/bNCe31zl8FgIX5ZlD4fSslnfi8ojoVF50KD81t8ulH7VAwEQf39FuGMNaj2ZR
	NvXkdgWtFQ4mHntov1BtJyiU32gMzwfYfk6YcsId5TJxky4nHC9PmcdRnS1NC5/Y39WnzCK9owe
	vTtTZkcq979rEFMkUHJ8fFO/gt4q2HJ7SgGpIwpnmu+/Z99B7Yv+VI66MJ4RRhD4PsoLtwvvr1s
	dwqs3VwmE2NRIyVow4x74VAVejIZLe/7m856KEmTx6KyWB28crLAKlIQkXiOyHZGYe5nAcFuyUy
	Y1ReWAIFLrbqDabkm4JexRHwdRysZiNKdcNrNe6VYu+2plwf1jcL5K9Rqj9sdwRvaKzozfKVN2w
	rJ8hpq7hNvZHezqmSDL4WK2fkcyVn699fjb0fTHj180IudYP/LmMFxZd3Djs2QjPygtzjhP6n9+
	XjhmzKbFdO55EHmC4fZ0KUtR+0JmGYdSekt6OxAlKnAEON5PVmFONmK1P31yD53cqaGhuxgLJaT
	sMfQt0LmXtrN3kMugJ5117Vx6p5A==
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr4839956a91.15.1798030336385;
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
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
Subject: [PATCH 1/2] ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:52:00 +0700
Message-Id: <20261223125201.4888-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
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

If regcache_sync() fails during runtime resume, the driver disables the
clocks and returns an error. However, regmap cache-only mode is not
re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while the clocks
are disabled.

Fixes: 081068fd6414 ("ASoC: rockchip: add support for i2s-tdm controller")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 9f575d12d11a..270a72da804d 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -158,6 +158,7 @@ static int i2s_tdm_runtime_resume(struct device *dev)
 	return 0;
 
 err_regcache:
+	regcache_cache_only(i2s_tdm->regmap, true);
 	i2s_tdm_disable_unprepare_mclk(i2s_tdm);
 err_mclk:
 	clk_disable_unprepare(i2s_tdm->hclk);
-- 
2.43.0

