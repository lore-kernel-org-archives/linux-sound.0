Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687107;
	b=avoVhBYh6xsL+0WCJlSA6jT7cxdcqi4g25ybAnDOPS7Xs3c5GWb4sa+LgA9I2lM08ely
	 06DKdDYcwhbkJKhDIzkfYa1b1J2GPoiFFfkOg6gUZJCDuKXJuryZGN4Xj7ARSaAN8smak
	 f4raKe2VW9e6dNIQWSfE3ILXKEuyEvI04a8ZtexbxXLB1MlM4Wlr9XT0cuWSrO4rYXZFJ
	 7GDdv0MQt8y8w1J4gCqM9X9lrS5m+bT3Ac+ZGvqoNu1NFvPO11fPRizZuYg+zvwA6WBE3
	 t7WshXrAqiP360brqlMbJ3MrH8AIQupb6GkRvqHSeCxSKop/VgZ7vpxhKLHoryidp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
	b=Nh79hDql8bcXk5dklvWFCOFDkFgroiLVu82XFYclotLYqTFYEWQd2HdKnRdgxBKzAlab
	 1OdFH04wv7fv2Rhs3SMZlsn5CfXZ5t4TCk2j+WI4/uz8ri3WBJLOs5Sfd1INQlaL3HXTD
	 raPKFzboyDvvjQo7SepdA305IfMMh/Ocwq22Yh95zzg9mk21ddh+yJyj5MEHIMExMYP2a
	 UqPSIlr0Jw7p4YuXLxnJlERa92H+PILxEnBAk23axGPUiH6pVCeBSviQWq6iJHlckJMaF
	 fNEGMYKO9REneojketD47//KLX4xHHuJgzKEPoMvjyTVL+QkNg72UuuK6ZKXIb8plZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9hZBVpJ;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00CE606A683
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 03:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00CE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9hZBVpJ
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3302034a91.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 19:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687106; x=1799291906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=e9hZBVpJJ8ZeSyMHPFu0tmOIobVPUW3qosJ1RS4a+Zcl6Z94/ZFDeBmx2WdKK4Jx6W
         stRYfF42KvP0SegMTbD1flx8IZBV3mYKfBlGWQFIadWPGU2AFBHx8Wv9qUkbEqx/IiMk
         IGWpsbrhs5lZtdygZ+Euz9Z6lOaWS7qXinN2jRg+LnDyjYVumYdGp3ph1WeKouFixIci
         kNxTV0BViHe6zYGWR//MMWyspJUARW1JvkHRt8UCA/8pc8elnhq5dAaLTaAeFi4rVa+m
         V0pRN2zYI2cbj3TTYOtP/JCwcUSsBkdTSqOPavjGdhnXo0mBdISWz1Kck/MjBXwL3THo
         kGtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687106; x=1799291906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=BzQTWrOVWkxF5vqH/SvNF5GNFKumdM+A/B05akNVZ7U2yRdGl33PgDKe1cRSC2I6Ea
         Jlq66jcuwuTRUTHovggq7io7D/dZpYPvqWaXQo66++HUJWlicI91U26CX5VtJYfC8YW6
         bJikWinXpzuq2zui1w0oE6TawUijCRHiwkR23Klwv/XfHE2V9u9cOyXNT8MpYDoDwtN5
         NR336jWZilT/G10BuoGvEYOCty7MvBI06Jg/ax52sG/4OENmI7dHLslqEPvJfr8hnFo2
         FM+lJ3R1FyBe2N7MBS8/xn3bQd5JownxLS/jSDS2bMIsgYot1qV+xjoK2BmsJD0ul8YT
         /J1g==
X-Forwarded-Encrypted: i=1; AL+hErGfmpH4I6TbJD1sAcPEHsYcJ9t68CqdVie/UxG/ANWAP7lLAbFiwjgTKTQ0yKVjVGnmNIiH23eGOmquDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1LKPJCiL5JK4er1j4msh2UdLyVrAbEgphZV9l+WKQx/FtJIc/
	oNBBiZ1ZMuDb6Yyl9le4N7lYP2Z1ObEfkKWtX+/sJDSjLENxwb8+XNDI
X-Gm-Gg: AZFdTZcY0Ie4he37T7lGBxcWGZshvL190plXvwIvsRJbxlUEmCUq3wIal5/by2kem9p
	E577LRe8NMPDbZXFcKfyco2cxH7bX5hC4mpnGAjWkdmJpHmXGn6MIj5Ye8UDzlDfBDBElBZFu3g
	7tBXr6FBN97A0jXye9tOEqQZgbU5DNJ82fsj8sT86ZwTQ6TUf0MUs3E21N4tgpFlV8aVXtG7f39
	Qzylf17c+6lazU1Kb5l6KYc6yL/27ch9wyMqeJYaySiJwKZZbeBxcuRz9iVgt9XlRgpo1KwtqrN
	cKuOD8Jpd9xiGPx5hDIX4CBQKi2gx9a+Qjt8BIRfDQmDNwK1K8OhlMPovL5BtjIdSGHfLP7D799
	IcdLdOdN7+DuqaoBFntQhFczoZ5JKnKc6QvX3hVs6xBzJgirmM6+b8PdM2FL0aiDoSlACzeOapo
	TZx3j+qz7UNicEe+SlXh0CD6IDpzhtqeEoVPU7bsynDpQn8p4+BIg6gzIPgv6FFfSU4S40yqk1a
	C5a4dpWGs9qM6VpdoxoBl8Kt5N/1j7ZeHnXhMPrf4GtROkNqNNhTKp7Dh1nhKLxAYObe8bBpQAR
	jzatAJYG/MoqOJL0IHW88O8hRTw6cdbXbyzYOAA3uWMxqwSVkJYFh+QWt1MN9vpOINzODTImiXD
	JHVQDS1N6L4DIEygWgfgyYJyVfv7BbpY5TX9ju4AmvSfcIC9bj1CM6tTV9um9/jaVgw==
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr21950626a91.56.1798687105870;
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Thu, 31 Dec 2026 10:17:04 +0700
Message-ID: <20261231031705.261930-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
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

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: ae884ae78a23 ("ASoC: es8328: Let device auto detect ratios in slave mode")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tag 

 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 554e0bd94d91..91d69750d910 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0

