Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456495;
	b=Ch/sPMqcN/n6U6wI8v4jDEM+MepJcllWBZ5i18879LQLOAcSXRC3Tpmq1TVg7yWwBXPV
	 J6jed7o97amkImNUS55WB+J+W1ZDc7mjH9+fafOClFVxbR44MsbFxUJLaESb0AUuyf8O9
	 8a+4m0CKROLPbCmppFLx5KAzEDkL620u+3/PkejbNRDgClPTeYDMM9gPNhCqU+nWGt39v
	 RuiQXHyu+qan5NedbzHWqc5hvwAMidZzkd3NzkGulK6gZPfZhEiRxJH3WKScXdDFmOnuv
	 Kbc/9OGYjus7fFN95lzB2fOa1+6br3APzoN/ze2/i2pJta4lsU/itke24AaxtZnc+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
	b=fvV/ZThc9GorsszwlDZXSKMlmQWnhJh2SnSv6+8iUNAXXFYYC4Y0lU+gCtei1Zj6LAD2
	 2eY1CBVkix+qm5zKuF97VIdz0RpuchnRWSgzRn12DEibBEtz1Oz1eMG6QiJ5tf49Av3yd
	 7weFRYsGuLXd3I1fSTkewV+Rcez/gYlAxdV4VXOZ1rA9Ecp20s3cIEw0e2j6tsrNfGjay
	 wOImusbcMDhlYAO5IEK4nv+9xpE3P4nRTwQgx3CCqPzZVUNQGD3hFk5F21MW4S5GicFK1
	 Y9FR7CCAhweLADeMs3cdarlKxM9vbcGmMR/mcrkZtlNWPgO1JdvWxLduKsZWCI2l48g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+WL2Os8;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A7606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 11:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+WL2Os8
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2858398b3a.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 03:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456494; x=1799061294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=X+WL2Os8Lzyk+xFjICkutPExhM8pPzaBDE0NxRmK7SrNpHfcRxi5zp4NNXtfZ1UZFg
         5031t42tkhdQGNHI1R9gS6wA8ZZ4X3PIDwtPS/BpDNsnaE3OoIgkOEBycqKwq/9qIbCW
         8urCssuL3UM+MomGWACg+VGeziUbe927KQLUgL0ARTzDf3cgaB9sBh81PII0TpIGd34A
         2dO6grEkSwXJIrZwWQfAcXV6ZwZLJvYguN9KQ8o28EK87cRY8LgxnT8JQI9aJpZPjfyL
         Jj3gJBm85cUosQEqrimhrMKS1WvRaR575XLlDT9CbjuxLP6Uj55fasI8VYi0mUYRxB9U
         3zTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456494; x=1799061294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=BxRHFzI9nOPK3rvDlGqbOBHsxXNkdQF/P3MBFEDWjx8f2+5fKkCyzG1V9VWbTEOozF
         wbBzsDfKxcOJryPAjeMv7N0vKcqODZl5RfDO1Q7NH0xxvH0bnwQbgI4u+v9pywF9ZDZC
         e7Gy7p+ZE1RhNExWXWydVHHOQ2MnwUZE7XdlmRxajJSacVrbCyPJ8HbqBJ58XlFPxBsm
         g+LyP5MSNuUsuMqfox9OGaeG5uCKmmIRaSM165q1enWcrEozR4bAYJxy76Ru3t9g0kg/
         JY8DzIKsYM1N10iw2PTieWkSbFXfr6c0H7J8RoFld1S22evTS6dvjmzDBSF6oXF61Rh8
         6CBQ==
X-Forwarded-Encrypted: i=1; AL+hErG5gkb4/KIah0tQPwmYjugduSTYcBpUpP6JmlFkrrjSfIhs1eOkaLHW9MJjOFdMbYvNNz9psdAuMJjRSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ZQJymvKtMDrElJ6f1FrsiGiiK4isXyu0Pshrwt+jrqWw5oP2
	5ibeRwsyBsJSY+goauMU/WRehXmusurlEXAZ1Q7vigcDeTCmJeHzEtKE
X-Gm-Gg: AZFdTZccYDQxs8R3l/CcqUPJ9DBCo8jZaAmT9DSm98Igie8fYgCuwCWFOoMu5HrmpUo
	GgSrjqz9fz8n6YDnkIQHT7u6cTH1/jrMO14j/Pt4EyRHDzZdfgYS5o4ozBlr6TtJ3MIsXhTY9YT
	nrtsR7V5yQpfzlRqcBxLiulCUCtiUYkQhkDQAH8J/LCRmYkeAwrPjC59AAU7GkXXEYeqnGo3Nab
	WFYYOLHWvfPavxwGxVSrMcseYdUtxozlLg/hTyWeE3vzD8uGBirC7heTWofsmaLtHE+F0BR0vvl
	vPSQa7o4NpfXZBYYnhAes75JVd9VdJhp30S5du2zW35PrO4LX3vGloc1XgOv1a1nBcf2Es74CpG
	CnAcyWXzSs5RNHiKujI+bSf3PlDXi1qpP+b3MHvWKC9fbGEyJvNr9Rz3JCOxMUNloLxp74qtpOO
	ba8KqFFDEoprFaRUfkdCtMDE5CecAl6RIvrjndqVOxdeL5qVM5YtjvziOku+qA4eFfYZf7SRasc
	3dm0dn8qRePq3lv20grHudmUr7Y/Io+PVQyYMVUkjKNGdh5NW8EdJdK96cMXiBQmDAP+bw1/iS5
	UtnYyl8SZAG5UQChP12KP1kM1EqC01oslkRUDSY3ugQ7DKyHEOgGduJAhOTJpFKuzkMISyGO0cu
	AagHpCrWdo+V48ZQYrNm+nowNWeITmobP6zHgpLQd9HCFUgi1s8t/AdaaD2T9hBcNAw==
X-Received: by 2002:a17:90b:390d:b0:3b8:4c98:a1be with SMTP id 98e67ed59e1d1-3bbada25d09mr12558948a91.13.1798456493808;
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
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
Subject: [PATCH v3 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Mon, 28 Dec 2026 18:14:25 +0700
Message-ID: <20261228111426.153806-3-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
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

