Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004377;
	b=we3RWP3nh/w65VYhiB90MYpbcD6mGUR8nqVPsvww1zjNPgSnrTUp3Nsl2/eKbnxXHUy+
	 zUlsGZtgFsKBV5dTt+shbWXgbE9xZ/3VD6ATiOKsd6iwS6SAPqfOgeaLj8Odn6qaMhNqu
	 Tz0CWfeTkPcAJ1YpIqYkhruPY3Y8MKUWOSSJ/hgjV16Si3sxOetL4ZX9FcNf9r49l4Zl+
	 EeWcNgAJRy51AYML9I2rXm77SQu7OWUIV+paUgBvXHGmQgSZuJRnbhqwhRw1PEQnk3oRZ
	 onnu4bSc3XnY34b6un4NXZdMlVnHTCJvZARs1gkLZwM6iMlMlezzCieFnpQeIzP2ZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
	b=pwBwrQA7x0PaXM6/5XkCMemjtKS4Yq3zid+u/bxFMtHXnKCEB1wWuxKG1ZRqEJRav5CS
	 hOczWG7xvraunYLsY625npyFP2SnLebSUI2XTks/UZZMWkc/Si8vy6OM4OvwFEFbpd390
	 shP+I+M7iDiwr07e0mCLKJaVCPXrvokglo5veZZlDDF9qUvtz/8qzxVNOyhdD71QkzTzG
	 QO6idqX2UQ3X+QkqtC++oCx2C51BKK4hI9HxedfZGzUUkZELhsGhhlufW8QMo7DiecaUt
	 I3cxg9netPI41aibOmhtKN1muluKOjsXIRjfsVVz8E+/0aJtjfHEdJCZ+9vqxtspxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unujzru1;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BAB606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unujzru1
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f22cb83019so781382b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 21:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004377; x=1798609177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=unujzru1Zfl9Rg7vxS4XFo+/JiKuRJQU5S5HMkdUE63R+wCrWXLPm739oiRUMg15U2
         OyNHj6AXFVU+4LsdiuO92rAjszFjobAxCidjGYA8pZz7WHiejKyRa0LEw3IrnNx8bGL1
         jeiX+qrULqqPWb6o/6S8yJ1qkh+gx6sbujWxOgk16pL9vs+Q+T9N/LaS3v9/QHVFrSh+
         gMEfZIekCKLMQ/JBb9pypOqg7QJFxLiy0Hsk+K/zbwnA0n0x5Wz6ERELnkpHN1Kpnl28
         pB9+Q/v/SrhMwwL7SwxNYdAqfk//ekl0qz0vmQENP9zsjUk0f5unv50TMrswQjVDoKBT
         039w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004377; x=1798609177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=XBYqjnVfkFeO/Wv0gipzeEK16yzFcmzV78lqQ/xBQPRXdElvzKxhsqHeii60E4dmub
         EuVhJd6qyn8KdBNKbCYZG5jHzcyTVdrxoQz+Ce8FYS38czDnqJioBKyhnTzuJOVtkCr9
         Xv9JeR+HusIVZvaQ1rNiquDMXK8urYQ4Y6NkvuOKLC321yOCbf7fPyyJkqNpRySN9poA
         EUXSrI5T8LyXUpXdWfRuljjuYwEOchC+ntQ9dGYw6hSn4U+CQ+v9O4KxLgBTpTPw03vr
         yoFMUY56yGvSYud+piNwITD3YnWwTAfo4yYtunzOrMzQ4RVmqpGSNYnUfq/YR6iFEvb4
         TBwA==
X-Forwarded-Encrypted: i=1; AL+hErEX4xojjrz/DrhX15/5LjYhtr2KrMS2ZuHp5VKKJpRNYJ40ifqa8MSvG+O53Y44cZiy8EbO9npkePeYIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHILMiAq3rWYuRmJ6DsAYbljDLQqG/0AqeRSMVK6twcsrK7ga85
	NWX8WyXi5eqP4lrLw9kOKCv9vstiKqt6ZnYlkDT7XM/79SVxddh3xIbd
X-Gm-Gg: AZFdTZe1SZ/IHISB7ljA9W1A5rUwOEV/WgnPHjlCGBKArXJkVkbJh/f9fK0ejJgb0rs
	T8brf0glN4j8HdD+DIl2w3woxLagy1fDqWhm+Hs7HKH+2p+ZKdhh6DBH1Bv6qhBo3qKOH44AOnZ
	ZebL2H/807vRe/61i/q6iwL4KgAWwvPTb0THh4zJptMf9SvySOco2gM4ACp9HWMo9kWI1BI7k6s
	EyO86M8RDTqxyUPB1o8ZscbSjUYj2H0tzr/t025KTSAv+mq8FrhwHX7tD2XlzkasB1sN6gjfjXt
	tFj7msj9wpJU/TrWTB9Ar873MG8azASXO37OxTTX2paKfK1UOzCYLnc/ycXn+xG5YkL46G2jNXm
	IOMtD8rIMjh/XMrY+K1BPL1AVRMGGd3P/nr1MHfwO3CVWh4YXYC4QKTPq1l+bUQtqJu90JLdckL
	R567TW4l7IBn8LiwGYd4nN7TEW0w4zEnxYPrrLbBdrvDbYpJSlYiF5wIEUDTUnwArmEhLk4fF5/
	TbZqCdEPw4iIzggwl6UaoSZADHsWZDMdUwoXGHYqY8yLeOn3MaB69sakcugkAzCU8DMfVREmnmW
	o/lGENOix0c1qe2TviLbsqozGlBs9MH0jfExOUAg0zZ+JGKdjF5G4G3Uyf5bS7m4WL1WV5xdexm
	txgJ4SarCcNGaPgYWuYIywFsC7fMUbLNRF1PA88GElMLBmC4xyMCe4P3/YSZO/m9Qmg==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr3176898a91.42.1798004376593;
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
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
Subject: [PATCH 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 12:39:04 +0700
Message-ID: <20261223053905.184995-3-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0

