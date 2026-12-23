Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030308;
	b=bfYYuzpzwo47ni6QWjV/Gvh5QAZOhHXaCk6X4qXT3BbW5MzJjIfyKBLwAASdah6slYEf
	 3WzbFrMkJGYfdZeru3IWkFEi4MjQndeLNgD7kx3DA38EQZvrI6eqg5IQ8E24PtsndspRs
	 KGW+2xSeFs7P3xn2v4PL8SAWvPX+2UmSqXBQm7xaAcoy5TADLXq8+hmCmuo/+mRdMq27n
	 dMTX5TmfYdhHEOuLQ0aYiGQUQ99SicUdKR/fo1vwwyThCE1sPVqCMQp2DJeZnowVh9mV+
	 ycBMNu2eUYAcXec7gvymC14PAjywzbzxMf/RxFnQoq4/+j2FxxkdyLmI8+temDeYMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
	b=VmuzaVQaJ40hhDCWu10yYXOIgJrD9TrAo2hQssO5+LQ8dWFhx7Lmc1jPCSFj+2twyqdB
	 yCj4cXAdSz/aXOWCtYRu+gIwjTysGXECN8ncgKn7ZUOtSb2SEVXXQGqEUhsc1a62gteBF
	 0+4/QFxIqVOOjDEazFYYxVK8tjl3xO5YAIJB5pfqadYV5CrLeWDtblsplHJoDltnAEjnh
	 0BQoYkb2NXrjgHBiYAPkTjrMeKxK/Ddadg44CHDVlHPcHdPAShbkYz5IrWi4qTWrI/M10
	 3eiBia8X+aT8cECfPU5vaQKjqfwrKHsD/DrH2I+TGnA+231h6RG7xfrOOsVK2CyZ9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ0Qd+xY;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E15606A681
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E15606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ0Qd+xY
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3516037eec.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030307; x=1798635107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=TZ0Qd+xY6ZID11hpbSIjPDvXaij132rIIdWSmS+KP59je20pyAsWBTAMm2/+DDq4Fz
         +rO7d6IUIlhsgMocUhXxi71K0+ebei3Oyfq95HVxUTaTj+OmplM+8mYVX+fExyjcttA1
         z7uuXi3fP+lk4kusDO1l60r0WxHnHyH7mNv+KZ8H9mQPZllkTU5Pp1/Jji7z7aKzWUq+
         znjXpSQWC50K36S1Gs4sZWufixNFewlIdFfnMPHL58uNxQGXm0Y9DvWEF75PLOsjjfz3
         APgpzSRFETbuETUTY7pZ84X9JimKv8SHeQ0B+z8+PxCF9He1qJTjUnEUEKL04YSrja2q
         ZGeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030307; x=1798635107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7weoS2/fZ5rbPTQ0Oy/xWM+ZnCcvyB4Svr3qikNM0Y=;
        b=C+8igUx6we1sj220a+0RhSyT1tssO5AZbNvdbxKILVVFWlJikhEn/ZelAZ/TOQetBR
         axh1M5heve2C+c9Pe/gJnlurdS+JfZ10k9K5OciQX009FO+yg9d1VS8wWxCoxy7QL/+s
         l1XBPhpsA/qNVvgkWy6Z02KVQxGUkUDyPQKeM7ypDCNDHDJaEz4HIk6eW2ZvhaIcGoeF
         FTiEQFfd/jGn1RHBrpGQcu/6Ja4QcRudrQh3WTBJo61zO5daaaSa5sPXlI/rqCzC94HA
         t/N/GUAH1xKgwKmEFMGepcnn41eBapx6zq42r/hqFgIApmlfuAqAP+pZyZK8CZwUocnA
         oBOg==
X-Forwarded-Encrypted: i=1; AL+hErHJIQ+Pcq3yZJ7610R/+/8Trb/MpwpInfdEpfUu9AIDp/W+Pq0Iq6UuaSrQJOvpUi9BhcDa0oXCD4mWxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKyY6GcwsCvn8EpXBwe4bXqne8+Nu3nSmTZi1zzQQIXQqzjgdX
	6sYuHez1IWNNbuAnUDg3/wQuESEQVOUdzQBmEV8RxQUKPSwuTyVs/XBf
X-Gm-Gg: AZFdTZe4BRMqWwvbgLStHJBzpUwITKGgu4Uku+LvE0JJ8z+n9ACDxYuTUxgRSK7CCXp
	Vl5Nj+W5MyPYOugRpLFrFczTgZV/AkCboIlD+GwMWfFNqBB/eEvJs6Bgc+sY+TICeX6i1m/ziOV
	3/GbFyLBlClm0Pv+YCo6SitRlbn9nCtruxg4TfvQqOt0O2OzXwN+nqITO2r9pWE252SGn2GYaZc
	rQgD5PtCPHkTOU+3mGAmMTs5YLjhwg+Gy5+pLWizgF9h0NmSrA08E1uogjt121IAu5Nxhx2oqDG
	vYI+vCZvb7y3FARnmbwNhoUtQvycGrV/xxdmLXngSj43mArYTVKtdNOolepLgvYCrB/iYIukeL4
	+QhYkcRrzNfmpH/yIH1orDZb2uXonWRBNzso16Ng8DwrcEEkpGwdCPqWkV07UuH1aUInycZUKsw
	+JV3tTl1oXOVFARNtam37Lif8kiRIpjubzAzfk0+POHNX9KQdreztu0XqblfyLroEgge8clwwZ1
	p7WvIA6OK1K2OUrYEymhXOXCfExmTKa86zvirSLiAxTdp6AoFlSFF06rohgNYTZfNa2WFwHhdwV
	rckRrINKExWH+9OCI1pxPUJJ5AY5ABAo3P3+mks4diUAfjd/mcEsDY5fqUebgVRvx//1RpL5ovx
	TxLVjkflYcVx7FnmeLKHKUfH0tHwU0u7ZzfEPnTzOFaqKqGESZRxMNLWjlnYh2hp71Fv3VBl2xC
	SAjf3XrqXm7WCGxRMCv+VKkWJycmRf0NeYSVt/k7pYfBro9J4=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6869103eec.14.1798030306826;
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:46 -0800 (PST)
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
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk
Date: Wed, 23 Dec 2026 19:51:05 +0700
Message-Id: <20261223125105.4862-4-phucduc.bui@gmail.com>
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

hclk is acquired with devm_clk_get_enabled(), so it stays enabled until
the driver is unbound, even while the device is runtime suspended. This
wastes power.

Get hclk with devm_clk_get() and enable it from the runtime PM callbacks
together with mclk, so that it is only on while the device is active.

As hclk is now off until the first runtime resume, set the regmap to
cache-only mode in probe() to avoid accessing the registers before then.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

 sound/soc/rockchip/rockchip_i2s.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0791045bb790..0aa0c1410e29 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -92,6 +92,7 @@ static int i2s_runtime_suspend(struct device *dev)
 
 	regcache_cache_only(i2s->regmap, true);
 	clk_disable_unprepare(i2s->mclk);
+	clk_disable_unprepare(i2s->hclk);
 
 	return 0;
 }
@@ -101,9 +102,15 @@ static int i2s_runtime_resume(struct device *dev)
 	struct rk_i2s_dev *i2s = dev_get_drvdata(dev);
 	int ret;
 
+	ret = clk_prepare_enable(i2s->hclk);
+	if (ret) {
+		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
+		return ret;
+	}
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
-		dev_err(i2s->dev, "clock enable failed %d\n", ret);
+		clk_disable_unprepare(i2s->hclk);
+		dev_err(i2s->dev, "mclk enable failed %d\n", ret);
 		return ret;
 	}
 
@@ -114,6 +121,7 @@ static int i2s_runtime_resume(struct device *dev)
 	if (ret) {
 		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+		clk_disable_unprepare(i2s->hclk);
 	}
 
 	return ret;
@@ -783,7 +791,7 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 	}
 
 	/* try to prepare related clocks */
-	i2s->hclk = devm_clk_get_enabled(&pdev->dev, "i2s_hclk");
+	i2s->hclk = devm_clk_get(&pdev->dev, "i2s_hclk");
 	if (IS_ERR(i2s->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(i2s->hclk),
 				     "Can't retrieve i2s bus clock\n");
@@ -805,6 +813,9 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 		return PTR_ERR(i2s->regmap);
 	}
 
+	/* hclk is off until the first runtime resume */
+	regcache_cache_only(i2s->regmap, true);
+
 	i2s->bclk_ratio = 64;
 	i2s->pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(i2s->pinctrl)) {
-- 
2.43.0

