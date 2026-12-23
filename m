Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030301;
	b=i3GDAs4RZIlTVMOEMh+xVNDhQxW6tNvlNv0pscgmEOxspm40dpiek9hWb7Kxr9yCDWx4
	 Ic3aQ1FKDeoJ5GPn/LpQd/ZxK+AvP7evu4w1bI9OXNesz+tvS25diqTFpYc/4lzauSXjq
	 T2zqD5SI9+hhnWV07oVH0qXXuOZ32PxeNLkluyd+skyRBUh7hJlVZZQ+saTW9HuvIbJq7
	 Z+Y6+zdCAfH4oKDKoqFP2JKZxV1FP2RYs0ROL+lNCNOnX7UW2KGJimoy+6gypCJCuS0k7
	 R44u6RkueqlE9a68dNMnwW0hWpfYaW87+cz0Y9mPcfdY7t9dBZ/+Z+dSuSbx4RNw+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
	b=ErR7xwoyNmLOZEtCunE38twWCH3l5KAezLeLGSe8d085Hxu1rVh+VEUbcVtcb/h5hwOe
	 s30AhhfHXbuoCKEIePGDCFznvhsWa+KgIUcae6VX4iH4xqnpXezdwOfabqYWIaBvuqmE+
	 Q0KIBN/hMb3SziKTFp8EwRtA5cOH3llxU8vZ5qv3VGN8tpDjEMaF1Gamjtn55iDPwfGZB
	 cthVjDbRw9IBHCDocj4/NS1j1LYsyvXgSUEf4l7X0ZVXcdAbOt5x771pb5WBBwypfUUkD
	 4C6FA6pGdwsQfMvL1Jg5AzpmUfc9yTngnamT4VymcM2cNRtkBscDvCxcxUwBtAYtF7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jThjnbdA;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB97606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jThjnbdA
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so2268528c88.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030300; x=1798635100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=jThjnbdAs7NB0rMz+jq86l7di4B8s6HQHGIjXcpRd0L7KvlSROm5KIpN8fIBeHsS65
         03dBwfH8erTNxnazHE/Ed0aJq3xLeeSJoyyfkbDhV1FN1hyNMLcvzjXC0vQrf7wFIP7J
         JxxUObMst8+47qMIbC6Y4NNuP/S1UgWY6oW/gPpPFL8FFEPPue3iCq1jFJ9xTAUwgDIY
         2R+XEJxThqJ11xQv42hyBUXVVe7hvo/7EoPT7wHNGABNbTRbbGs9x8ZzPWcogbbboQeu
         KbnpJFJHV2U2PfoVDX5rhyslJbALSkMklBj8eTgk11w4Bkr8/C3PZeMlSMuo3E/kj3YP
         dseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030300; x=1798635100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=QRhI5MIeUmLDYyldlMz+aMPuVPzUcQY0wh6ghP14EgYFZqVekmJtOJQdAOq2+1WTfH
         vaoPxNpzTvbqV0493Vx382ao8INqINzm6pTft6CSca+C33n+N6sNHgICMVR+MOyvtbBr
         1msFlS1ANRbqZ0bRHzLp71ik+EwdJD/hIj9r786bftimmGrsDv/0QMY4sD2zriYv1PSH
         dODHbvKWiuno0ynEO8AYPzSog9R752Ew50x2Z9fdV2AZJ1u89bPXaaF8utQOBJclglEl
         2H1wNSRd2Be51EXP8Tr0p+c5V0FbZ43EWeErjyWblwIJ9Ow3PqbYIs7YVPZhGmbyc3a3
         WAKg==
X-Forwarded-Encrypted: i=1; AL+hErHbNOf9OeFt2zA/oASQFG3mLMf6Wr/00K1T0tTD0WAyPykXo9fZCxOZSfci8dp7n1LbASaw62B9Va1gnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPJV8P1odLiNBT6M4YkltB3Sgn2baR2wHeI0VwOpHJ+/WtAvSE
	IkCY1fyxX3pbXzZvx3pl+aOp+Q5zOJ9WcsDF8Tgi3V80WWVKvM+fZXi7
X-Gm-Gg: AZFdTZfBNAv8Z1kIAWQAIHlWrIzWB/QZ9B/nvsusz+WPs7jEfbGtKKx0LQXtFL3VscH
	u3FKIgbGlF6MnIpbThxf3UOlRh0K0i2YRIU+bgpw1TQvOR/XFgfZvqAHrKMYK28YMtpDyI/BMmG
	XnYVqe8+kc8qJBk/wk78lMtB4y8Fo4T8pW3cC9Zf9i79jveucSYpiRPKmr1lmrhoYCbNWNJ2kN5
	nBS/8hoIf2Kez+Sfy/Ciu8L/Cee9D5xjas8tRuzE45mQJqFxd5uSZHZdZf1Ne+/bOsgD6nkiaH2
	AZEVuOq/GWs+9t5Ksep+G62pKvvXn4XI3xfd/Xkbox39S1yPPzYZFDxN1P0xd+3NFkE575mVlqx
	db55Wpr2tNQSHOVOiAZdtuT6cpT6F+VH1NSUq7Dcmy7lW3eVYwu9IwXtjm+grasXDecZCDO8pY2
	2vKxuK5Dgm2MU6xxS8ap9hnrnzVFLuWVhDdo2L8MvKSoor8njZoxPV/5MDLBjgIpF5qj3YczhyW
	Tdm3J2ys/F7dmeEmQJSVsLbl3bdZ6W5WtRhSMN9Rk4zCaZ0QcJKcXUM+UOvlpyszHE+j5SbOmza
	yhppKeN/5QGngG6HM7DqLHDiO9BEC9KKlVYvPJZuoQhUsNSSL6bVdAmIGrvXVNpsJ4kMpHiOzpj
	HGZH76dFVdh2FtYo/0VkK9glpzVWljHgIEmRHPN8xQ/1lv4751jejIXmN/YFxHvydKl0PbqHl8u
	T75qMuXeCulV+58NXsVfaN3Djaug==
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr6957206eec.6.1798030300252;
        Wed, 23 Dec 2026 04:51:40 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:39 -0800 (PST)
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
Subject: [PATCH v2 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 19:51:04 +0700
Message-Id: <20261223125105.4862-3-phucduc.bui@gmail.com>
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

