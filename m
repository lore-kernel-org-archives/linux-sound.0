Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823444;
	b=3bO5JcrZMChWn9PQ89DeEU09aHmwf6dRmmqYGGRrqUHhLIxVG6cLn4oWQPUS+ZEfIzf+
	 WM3hf0wwBqlKCi2zUlgm99LXUw2sQ7U/8Jb0+1KOGmN0fd/ON8RgU2/hMKScBmsWQZC5b
	 YnDPWXl+J+1SQllFG7xWFaxpTNKY+KvHdnt4PWbQcEqG/Tw+FLzv2L4zMCMhuTxJQuHuN
	 aQsIT5hBvTuh8p0r/lWE1AZtuudAB6fSPocrsk6XS86/niIpjq/Anr3mGBfvSguwsoNWR
	 xvE2RbiJbvhJ3Azv350xICOd452LDEFZO/SWEsrX1hEbMcnBHFoF0UAFM+00YrK2dZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
	b=bC8EN44sxrwadZ9qLeAMIlbYj3sxvvRtPHHc7Q9INNbg+E3X/Vo7jwx2lj8mlg6H+7h+
	 W3n2LnRKQvZoIy35+WJ5OVrzrmr0l2EeHZ/pUodlxAhpwwvD3E0+/eBjySYZ6HsTmCRih
	 tTTFEQxdHdI9578ASVpq60JOwqBB+9dL3SUz7xXSQQLuOosoeAeVkus7hYGbSNuDBlHrp
	 f3W1tlbQrNrdb6QKZKxPXog8ZBdE2wo62dHZ8vjapNidQWQC6Hfz8wNMkemfvYzJs3yW8
	 M+U1nAn2CzCmbWJ5Vn3tCeSyq1QyI24EH5A52fmoXsoU/V3cCtHYeI3f9labkham/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEwrSxMV;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81DE606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEwrSxMV
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so1313778c88.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823443; x=1797428243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=nEwrSxMVyb7/H9yVGNXiEIe3sq/ZxO+tivsTNjZrtRjfvtMJqHONpFeOsCuLHeYwjQ
         mMO7OLOsm2QsFHtwbdIvHNJKCvuxAGjTzh7b3zodpboIUiwQR6GzsXvcnQntdWLgoh0D
         Zn+Lb98649J9cIdqrwjhHWOQhOBg4ZH/t4vKATOO3JqKqVshgAgFM9pj2t2dlyCc4Vqu
         5bfK4NVeMxEJ4fjuHPJyT1sB/Jq0sehLWtIPWPlCMBJNmWJEVqIqQYf87F6I43S8ThPJ
         MvXRG/2arI4YnvnH2RjUY8/ydv5Y/UKvVNc8Y/HkO560RRm15GeHOWuJuyQlG89Wpxo2
         BJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823443; x=1797428243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=NpR3ILfT8TZYxSq8ingjIGBT5FVfcsmy5rplIY4fSN+TUeRAFhKqpps9YDU2QyOtLX
         4fwug+FlI62ySPwV1w9vndcpw4JrUIaP3WowPnoIuSx+YrqiZ61YIGdqmYyompkqBzck
         bqQOYfs2U2Srb94aBLpp8FC88EMkwsVey6wORIcdHxQNsXg1+W3famYXaXwxwkJxaqtz
         QKkuAAgRirAcfceIL6IfbYaNr9zjF1mi/+glon+W51a7zVPL3zIKQi/q9C43P/QvtGwW
         Q5ePnFF3H9vJL1RpqkkDzLgf6YRem5S8jRnel2DDWKcWcb2ClDI7MGsov9BDvY3mTgiz
         TtQA==
X-Forwarded-Encrypted: i=1; AL+hErEiwcHK9osTpRDRAu+yWmI4HfHhqZ+r70MTm4Sk4j9pg3Fo+2+ShQ22RS56G8rc4ODSY9uek77gtU1hOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfH0BdruCB4+QUhXt2WVGD3QuK+q/P9wFNMwQe7Nx1+3HPl3AW
	Vgj29oIN5IRNbKe6duVsnrVKkBOXx9rq2uK4bX/ISoUvFpX+UQGu4teR
X-Gm-Gg: AZFdTZdJdVIdYvtyXfFg6qPaCvj/LNippQoiKlKlwclgXbu3hNsDfCoCXiSXhS6oO4H
	CBH/OHVRDMS+Jri4FJuuyg/mBkSoDL1B/0xXZDrN5L166ZEFG+VtrJJfYCwqSsC2ujnLDK90kqN
	sroLwQauXa1ijYs/8WYpFTqRG0pTJ0fZZd5EWF1C5ua2nhme/7ZRekouQilVacMjBtoKFUlA3RN
	KmZwXAzOuCo7/Pz/6rIP0oJPHL7s0Y2zM9+9/YGb13hIdUoqVVMFliuAi2+4U0JvFp/yiho/0Qq
	GdThOofDSkAf21hxrmeuvO7WpMhav33ZXyB/EP96qlVl+IJNhyLehmfsUqNzw0v+nF0Oc5i4DPh
	qtB32QCZXUx/K2xL+osR693Abp7WV9J/UMSzsldJ63Y5MyVggQXZCMIeAx6rDkVpkAa9jD1Ow6P
	IPOzQNujbUrtI0WVr7Ko1K9nMS2IjGQSHUFsv9uK4+ZYifXGN4FJIPDm5vt/JqsOkcmRTTxcp6F
	pJq9FmvjJyh2TvOmwvyMpa8V6L2fmiWQIPbLel3Wt+ZzJj052RMQHY5oIidmXh3/kaR7Gply/hn
	j4Q4jZnhiKpQrjTl9k/IS3OuPw8e2fwDLwmClI9GAZDDtzY2xolK7Sd1fN6doyN6Q/YgH3WMd5x
	xUnJzgDbyEey/GUJ+1JeivpvVwVuKN1/KYDQR+BzPO1jm5aAYKLLgAy8TrlQ7SD9WLfFlfllhay
	Xg
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr3826361eec.22.1796823442867;
        Wed, 09 Dec 2026 05:37:22 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:22 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Wed,  9 Dec 2026 20:36:15 +0700
Message-Id: <20261209133619.1215-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Also remove redundant error messages and simplify the probe
function's return path.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 7a3e8fa3c191..24601a34467a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -434,19 +434,11 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+	if (status)
+		return status;
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				irqflags, "ACP_PDM_IRQ", adata);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

