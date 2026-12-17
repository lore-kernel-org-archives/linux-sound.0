Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511240;
	b=gdthdRY2yqnrG3Ti/C5cpEXE2ktYfOnnGF5xvmG1iZ6p3//MyB49wl4rfmMNoCf+hPED
	 mDgNYpy6vR4DSzFO09LmBKZ3SATvJtTlRiD76vizflhxwk5Ln7RgtW6UzbjTYhH9JZBvW
	 x18HX3iEq/lbJpQqWKzFK6ijNJGHpJEjpP05lTBWTwz9qovjed+7oeAdM+ktVdhvzVLWD
	 wM3Boao3FUg5oynOpOMTwIjAjOX2vq9H5zmJB4GxW1SfbPmb/v2A4BX0pJmXvCLuqLb/I
	 rpT069vA8eDthph0SKFJKUsQAsz0EebcI7iwOtrroE+4FnYvKH3uln8cNhOP8pX/tSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
	b=K2m4qK7D2gvKL/xUounXHLJLxyDHbVazOntoUwQZUrb4vEyKREqGUdXjBvrCVfPlR5lz
	 O193P6dadFq6FmTyZ8j33qFLNZUHqR+Q4Mr9/7TiZYWv8vArDtUcga8zXJw9nFrBEdyjc
	 pF+kZdcagie+qV61yhY4Q1Tko72pYJiwDITS2Yn+9MINT77AC6RPOCEe2KgFF9xoyBwqt
	 nVwTq5uZIPKDYSprVAhnlXRTH5qQ7+a3HeubHOETIKVUTqWUNmtV4OY+SR0sFa88BRUvE
	 DcTZgkRLhLY+oOpgBLrZU2DnNrnmAMbe3T2L4H3r+ZdIQmCz0HGVJL7oLc54t9y4IeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ8Wkasx;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFE8606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFE8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ8Wkasx
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so1816263eec.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 04:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511238; x=1798116038; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
        b=iZ8WkasxypmA4Zq/Saax38YDT2HXD08mH7e/SoCjh8KLiDoXuSjd7SyPMG2i0UpJjz
         j3/ts/h6GIGf5+Hzx/kFKLHIAwnzMLOikJEm39UH3yJTpYPLNSD2vYDuNb0M4TIFHcb2
         JC0e5OcRSRMP2cVnYgDwzfSEs3XhYtoEvjGS5PKTOXNo4pmi5UwrqqYBsU/h6jfcKeDq
         VkT1y7nQEv4C5AJaOLZrKB8BQN2qUrDSrR/NX0OWw5r069ozOecY4u8620GqVdJW06cD
         ylXl7knqYQWCbakXGn18X7ALuSoCkdItqkZfXVP/izUqSQpCaZg+t8M2pjoZGi4+ZxXV
         8HtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511238; x=1798116038;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
        b=BBhuCBwx5NbWuEz8aQ0otNZTrG3sncylBqtewkncVNigJDcs1vE/l9/T5MjO2UFye7
         8r232AYaHPHuitvbZFwtmM+TNcWxAMCB6XP9GdDmc0vnqTEgHJ6L+CLZ84TonFZsj2Cf
         kq6lFgo3yy2/A3bsVWMzpjoNYqurLaaS1win5mjyjb979LDrpE7GOnxCc4cKwaNGFj44
         8cumlY6/r7ubJ/V04UTL/ay5EIrl1fTvanrpJ1frpNGhoX+68L/rkahSGmpF08XqTepB
         /QIXMcLWc+v0xFqr4SXcVyM+aDeUm1EwdeuF1/jx5KiusctfUx1cM+eGokoJV6M140rV
         tqPw==
X-Forwarded-Encrypted: i=1; AL+hErGtNc6pm0X6SViFmdtgDM5PAeMxPIgl7XUK+dYCRlEPkQFmAOt2FqOgRwA4YO3FSt/6BpZB+KflZH4O6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5RzUPbbSkjpbNOLut6F3fK0lTZNFCJ2v2WitaUrWDvhjSK7NL
	2u77NKX/5+QAWrvUWFGHC1oSooMovBhHNJx86ZiGmpKDVpLLT72v0VWN
X-Gm-Gg: AZFdTZfRiw8qWV9dOUnYx2aO5GbDtRC4O6cPwSKSJIkxg8EY+gObQGD65BtQwM2fEQx
	zLlDlZiVeTdgNuZiRPOwbG7r1jqsf6Ob78EdLFD3HBsnjoyGdPw/DX/q0a2Fk9NnYBZjCgtTkf+
	d9kwzpi81T3ob0uy0lnTj23SAiCPZe0G5fJbRAvmx3GMUZuJuoa4PWP2701Bor/wBymPcDYq46z
	MixX3Uf8N3dDrzxMxeJbNqT8VeqTzKxh2lsYZDqWVRn/EbEbPR17G9Rt9DhusMSNbqS2HUbGzIw
	xpUYjkWDh+KUlBACWtfAkNmrc8uSvOeYLeVod+xtPIsIjZwW6IWH+N8ypn4KbfS16AktGSN6FrO
	R7Smg7J2elHbl+KIOvnj25SY+Hqb/TkDj+b1jELQF4X+us2yJhh2a2uxE9c+FqmU7WBzxvhO16V
	P2ibToyDpxtOwDrXHdzZHHJ/S+R0Vu5hwFUVUe94NJCfwghgPboD5hGuVwdvEF3qqRoRhisxd+V
	P7QFfm5BrVMkbkXVQPug8BsOpXRwCFZykECZl1cUeEgVSqYLjSDxZOFCQFdgTjLI7gf4elwlmIj
	s/Y9dwrPMl3bslMXk466n1RJrXb7YjKKSaBP95XrJIDXS7hxE/DHwA79Hl8P
X-Received: by 2002:a05:693c:88d7:10b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a725c79d7mr1593610eec.14.1797511238316;
        Thu, 17 Dec 2026 04:40:38 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm22212140eec.8.2026.12.17.04.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:40:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 17 Dec 2026 09:40:33 -0300
Subject: [PATCH v2] mfd: madera: Assert reset when requesting the reset
 GPIO
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0JmbQ1tAwRX3sOwGNsBxohopxAN4
 e4WPICbn7zk//8WEApMAqdsgUAzC4+PBOaQgevx0ZFinxhMbkptcqsG9BRQBRKKKV8TSVS+1FT
 YyhVFZSFNn4Fafu+3l+bHMl1v5OL2tTV6ljiGz+6d9db7o5i10qp16Gt0aOu6PHcD8v3oxgGad
 V2/y+pJsMoAAAA=
X-Change-ID: 20261203-madera-reset-request-d61e537c5573
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>
Cc: Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, mfd@lists.linux.dev, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797511235; l=2150;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=S73RjEw2KdL9lfqyfz4ZQFyhgtosVKfXgf1tilrpeGc=;
 b=Sz7IIf782qz6PpdvEhCUBM/IhdXo9UbptNL8nyVhQTmz7DF7ScM0F+wO4uCNy068GjhbGgV8l
 h1o3YuUCl2ICNqazsrJVA3w9wYMGpZ7wroc1y/bToZlYew+SMCE5hc/
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The reset GPIO is set by raw value, low asserting reset, and the probe
releases it after turning on the chip's core supplies. It is requested
as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
reset released.

Request the GPIO as is, then make it an output driving the line low
whatever its polarity.

Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Madera codecs")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a CS47L35, the Motorola Moto X4, with the GPIO flagged
GPIO_ACTIVE_LOW and 0.
---
Changes in v2:
- Assert the reset with gpiod_direction_output_raw(), as Lee Jones
  suggested.
- Link to v1: https://patch.msgid.link/20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com
---
 drivers/mfd/madera-core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/madera-core.c b/drivers/mfd/madera-core.c
index 2d74b4511a8f..83b646c9a8e4 100644
--- a/drivers/mfd/madera-core.c
+++ b/drivers/mfd/madera-core.c
@@ -389,15 +389,24 @@ EXPORT_SYMBOL_GPL(madera_of_match);
 static int madera_get_reset_gpio(struct madera *madera)
 {
 	struct gpio_desc *reset;
+	int ret;
 
 	if (madera->pdata.reset)
 		return 0;
 
-	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_OUT_LOW);
+	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(reset))
 		return dev_err_probe(madera->dev, PTR_ERR(reset),
 				"Failed to request /RESET");
 
+	/* Assert reset, driving the line low whatever its polarity */
+	if (reset) {
+		ret = gpiod_direction_output_raw(reset, 0);
+		if (ret)
+			return dev_err_probe(madera->dev, ret,
+					     "Failed to assert /RESET\n");
+	}
+
 	/*
 	 * A hard reset is needed for full reset of the chip. We allow running
 	 * without hard reset only because it can be useful for early

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261203-madera-reset-request-d61e537c5573

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

