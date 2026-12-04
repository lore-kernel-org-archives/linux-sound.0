Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395607;
	b=DGujph0drelHqN0aHk3scKO1RSbmR68p3kpHdx/ENzpRrnWOUg4PgDUXVMX9RkyB+Uyj
	 r244hMeIYcCe0/R7BafgtSpxS+2fZsGK3MLYBsc6hg5EtUuCR30EhxplCUcjhHLV4oKr/
	 7LMAYlMnvw+6pmwOgBiXs5dUPUoOZ4gezQ/RtscNMDfwwEaiUBRPt6IwCHyA6e1E/dNxe
	 0IvHhQLSrhxQTSVKGFJ8maAtzGeyBC6LvOVD4iyU7oCpzJk1m7NkM98c8+P8Vf2DJzuld
	 KIOr1AkgYGMzLai6WInOr5B4vrVAfFEf0XKey5ofxU7NJa7iX2mmwf4KJZ1VC7HIO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
	b=YWaQqBGVQEN2CNUocxqxNzJW3kGpbI2r9QvqO/PsYK58QevqG1fSnZt07syt3AjDiilO
	 GZ8ZeVFyeI7ld9X2vYw+F5itfi5LHFH2puYPKfUUKnG3KxK7ZeMPi4pVt3h5otTBpx/0Q
	 eatJSX9iJ3dTWUoGdO3ETLM4z+ojsZmtM7PWhM5r6cuwHDxR9lcr6tpY5H2qOohuQevzL
	 sOkYYVEe9AwAz830nPPEz5N38yliDLo66/VIMjPyxF8tI0mbMPjAgKJE5H6HS3ZvghyNC
	 vwO5KBtQPM3wDsKG3a5qI8wxetlu7ANlF4x0OMoekr627AU6F09yHOIVGfg5CDcGhaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=J5FNlWwG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A94606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 14:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=J5FNlWwG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so939370f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 06:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796395605; x=1797000405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
        b=J5FNlWwG+lD4e5UODYPMSGgHC/gAjG5Vfl0xdnnYH38CzxO4szF3b8VjeeDrQhN0g6
         DzoTEpRItnqH7yIuGeLf6W32LpLjYV0U/qNaBYwYhhUc60Ek3/AQe9TIukq2k6l5SxXP
         NinmYjFR/07+z5w1SX5eldiDpEw6h4Ip/Yy0E81ja/y97V2vZBhMCEF6zbOfCS8pSyhz
         KAzZXbW8nhQXPHy9BUngw87c1Ci4VesKqQstmtrIxZRuirRSQ+t1EsFhk/NXfPiaIKuc
         O1ixsK+MzRt+Y6gGT/PBZIyLcDJ7qCWMFOtC20lZrcdYmjmpPfWtj39ImlN9n7zPuZk3
         qIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395605; x=1797000405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
        b=QpcZ4IfxJJD1bbes2IeG3v+Byn5HbS7fIePW5jkD0LFJs/93OdmQduTzryfG6rLFa0
         GJJNzcJDFzxTz2B4wNPGYKH8mRJANFKrhmqlmt3LQzHM/tUJZpmOmEjKmB6+g6iJaF4O
         U8IptSEZ8D0rZUu4TDa5GSC2LdU9+5LkxCFenFP4tvM89XzjmmROVQRwhPUF6uRmDd8j
         jXkyDuui9JZhq6G/b9mrrNvNCRIygBBpWj0SEGrgvd5H9icMlkAwTRgv+GfxuBpa3C/S
         kE1Sqe7WtlsrQq4DE0TBOlHw97hI7e2w5vtXAeYXXZv9BpK91i408k05ExzxcS3uuais
         FDeg==
X-Forwarded-Encrypted: i=1; AL+hErG+i/QPhu0t9WAr55gwvqMnUK0KVegg7DyVd5WwCP+9iYu7bLc7mau/SJPWCI2yFDlqIMnB2slJXL2c/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z914iSnNtM2Wdnap4Wi51v0PHcsuscrSAUPAd1tLyMQVUy4NKaZ
	Z+IeNDeDrReQp3/i9iqNd7mj1/Q3SeazpxdA0inhUY3evd9hbekjhWQO72Q+b2HuYds=
X-Gm-Gg: AZFdTZemxlNlFPRS/Rd1hMIFNCOh6hSeZ47htW9pV7atX6DO9c0W33Ug8zQd5IOMoP0
	hYlagtbsJ+0h1bupJSiRemvGCi1R/FKVV9Ashmkz9LFUZK4a1ikEb4BEpDWfaVsMLnjEMwMft3T
	qGrcz5CgM4xF/nEGuNea5NxBUAQFSFiTej2AD8rvgR/Fl/leHBAa3UxZbFvp603pTeSg/adO7TP
	+eBiIoYp6Y6Bm7+SNEmh2o6HFJ+y5zMK9aS5dI7GmApsaS3I+oivOU+ORGFTjhYAHsxCVbM6XCS
	E2G3eJbaPZcil7Xja5omMqjYBsvx3Hw0Bizu5qZZnQRvbcWr5eTXXISXdzYv7cjIn7D7Qpdc1oK
	tixWx3ITF9wNxXUWit3F7scoI1zjyB7xxX2MfDlkHiHzaUZkUa6jmeMMQCAceBR8A+QjwXeLB7X
	xQeb5rXtAUcIuBMQWiWhEwyu0bDMKAp0jLGChbSvJ42hSiOCU0jyh1qvN0Wp6SaZ7uPrA86yPL5
	36pXQXSMa1N6nK1vhkJKZ9GF1C020aAxVIbTNVltnSKQ1WPBJDSxBUZg4jUw5M2CBFFEAlnVtXQ
	DMKO73dPVAuZKJVJ+5ftwn4UgZdkxNLe2mVBvSK2h+tHCFrDKyrRovqetEI=
X-Received: by 2002:a05:600c:c83:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bbeb8f9922mr44211345e9.35.1796395605037;
        Fri, 04 Dec 2026 06:46:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:e852:fb1a:4f12:11fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm62094275e9.4.2026.12.04.06.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 06:46:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Paul Cercueil <paul@crapouillou.net>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH] ASoC: jz4740-i2s: Explain the X1600 capture divider field
Date: Fri,  4 Dec 2026 15:45:28 +0100
Message-ID: <20261204144528.84715-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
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

The X1600 has a separate receive divider in I2SDIV (bits 24:16), but
the AIC only uses it in independent clock mode (AICFR.DMODE), which the
driver never sets. In shared clock mode capture runs from the transmit
clocks, so field_i2sdiv_capture points at the transmit divider, as in
the X1000 entry. Say so where the field is set.

Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
---
Asked for in the v3 thread:
https://lore.kernel.org/all/67b465f9-a848-4ce9-b151-40216ab729e5@sirena.org.uk/

 sound/soc/jz4740/jz4740-i2s.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/jz4740/jz4740-i2s.c b/sound/soc/jz4740/jz4740-i2s.c
index ea996d7cd..a9b0671ad 100644
--- a/sound/soc/jz4740/jz4740-i2s.c
+++ b/sound/soc/jz4740/jz4740-i2s.c
@@ -412,6 +412,12 @@ static const struct i2s_soc_info x1600_i2s_soc_info = {
 	.dai = &jz4740_i2s_dai,
 	.field_rx_fifo_thresh	= REG_FIELD(JZ_REG_AIC_CONF, 24, 27),
 	.field_tx_fifo_thresh	= REG_FIELD(JZ_REG_AIC_CONF, 16, 20),
+	/*
+	 * I2SDIV has a receive divider in bits 24:16, but it is only used in
+	 * independent clock mode (AICFR.DMODE), which this driver never sets.
+	 * In shared clock mode capture runs from the transmit clocks, so
+	 * both fields point at the transmit divider.
+	 */
 	.field_i2sdiv_capture	= REG_FIELD(JZ_REG_AIC_CLK_DIV, 0, 8),
 	.field_i2sdiv_playback	= REG_FIELD(JZ_REG_AIC_CLK_DIV, 0, 8),
 	.i2sdiv_even = true,

base-commit: 441d6a9067353d1473fd2f22e0cc1bf9c40a5953
-- 
2.39.5

