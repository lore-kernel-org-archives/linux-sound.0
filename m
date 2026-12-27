Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410925;
	b=neuoJ+SlB0UA7+GV8EsVF4p/JRpwIItqWz5H2KrdFACmet9RaFb0lYebv/STsV54VeFv
	 AtDqSnFncoAUK9D7u77R1VTRUsO79P3oJBg8wvsQkneI0Mh0oYanb0NjU9ru676SoYh0o
	 Dl0PbYqGyC00Nx3TadBuMb+PHRU0CLOYlGCMUQC00FpL5ITq7fSysYAA859k0yIqeztjT
	 Fdsm4zIen3xT0Y5OYYqE92ZZRCjZczDpz5OHPyYnkGCd4ObvtcyEqfZCnUHpzSGjQNKJ3
	 w0/8b2F3mRfXYD6jtZjQkQLnwRbX9CNZk+Wh71f9PsMAEjJqEYPdM00AFxJgZ+BoBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
	b=CCq9lFNe0++15BXbCsC+iweDEPm+eGAYli+Ge67WiJQywbzK/3WVo+PbWD13rJT7vuFQ
	 gIZtjUSwHzICVDtiY0cwwZlgXkuKoLSSqD7NEW355iEAN6tpjJCpF/Ilf2p7A01EuLrMd
	 e8AeY5Z6GxfqWlxX75HpHW55E+jX+cElbM1oxIt5wsWg1bHAoPLJt/upOXL3Ya9kvI7lO
	 8F9OP21dDFtqjVAURq5aFeFE/3B0wIRLgyT8TXviE9n1SqJqF8m8PoowUGC1iL/qWEiaC
	 Q0GiNcxVMXhgjZp6rpCmd1xhdjrcgQm8J7cGwZ8NsPwDK504lvSbkEFwD2bUy/dxUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgg510Ae;
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE79C606A339
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE79C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgg510Ae
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-4bf309e4aa6so7562805e9.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410923; x=1799015723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
        b=vgg510Aed60tGRgaM4+yxb06Ynpcb3SQNaHd4DJZ4qmmZkf81fOrj1IbcIOVg+xsHt
         fT78/KCavqxP3x7kCsDUElsCcQdkZzITEIXOG6SaiK4RJ2siZAy2n+jCqbsbtljB7Mo+
         02ja7ha6S6tkW/HrB7khJ15oah6cEr1AiL/JR4RBkxAXNNAcDJ8Z3kR6eLm4wuh8eO/A
         AXtK+J85oPgXoP6McexFefp3s09ceDc7couAEPiSn859TLl/dryVcYILKVONBL7edyaA
         Xz4iKSM0kiBTTVF3TehSxObEj1OnGF250DPvk505EP/yM07fmsVeXUYlMVAMCLgfHoY7
         En/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410923; x=1799015723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15q3xHRlsANUGJGn0KoA27+UMmQxNV2h4tvXuOA/WiE=;
        b=KIFFc5KkLmPIvsIA6codUPemJOVrdVrB5ob9zJVbPQXzxrZpGv3+cIHNyFYoVHLDi5
         6L4oFx+y1dp2uaPxMxk00HVPDB4SSxGw7xcFiwLPCYrd2OZqbUSPwcPtEfrMzweI/Qok
         RKcgo2D3UBCKJoCvbQjyQaURXLeLbUaDalBbDymvp5xw52AJJktTzYgDpWge1q1ks6ZT
         hQmazwkfN4LbpdrRtl7imCxz/J1gkkagt6cwANHJqFoJjqEyvTseDa0IvTHhMgPO7A/j
         IvSgcZk/Jtisfwn6oSP9vJTHLQIxvX4MF7Wg2TJF+rr1pqVdEi7IbR0Muo5u6Q8m95sW
         1A4Q==
X-Forwarded-Encrypted: i=1; AL+hErEx/aBW8wpujGKvi/Qvzl25ZegCmKedhK224aPhDXiXYa7ROHnE1OCzfpzYXEcpG3UBTfbE1MsBElPu4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkyzTooZIxFIkSJ1PduSEgENLD8/prQX6sVUFQtQedm9s2qhNE
	UEn/U3i/0NQxOAaxNLSC4Pvj/0yvXUv8AIfGdpa3NTqjA1YM0O5YgHSl
X-Gm-Gg: AZFdTZeX08iCjbWHaRy8hx1CnADNeb6hfsMzFGgtwGeQ9BqZVQu61nZgAdQM6eCgGnR
	0vf1HEG8QZqjsBIQdiqP6G0lEWmOQM9dHhIENlKlwjhXc4gmtAzwmHHevIJHHImdjEdHNkBGovY
	m8flMnI2PzVacqyqZEJ9P8K4+n9Y3izgeYWuS6C04jTgB3xBQXEcLzJem3L2Io0B8C85FEn66dX
	u4FbLtYa4ltrvaeoTEKkypIugvPcVmr/WAjllz1ZLpTdojgTEGnu1s/Hn1TGhS18AOGsT+q3MJH
	sJqklnQ4XQJR06RGsRjuVsDGp5qwcedGRF8b0gOdbcCNas5xm4z/SxRk70GERFK4kcBiecVw8fN
	t49NFDI5iF3k4I6JhhfWPjE083tjXkmyQMVaaI0cH+kx/bMYh5FQ8hJoVokQUSuWK2uCyeAbDkm
	2XKIILOr3vSZU5uS8hqBe9q39Qqn8hd7XZh3oXXAGKEKmwJSKjKsKsOvesVN/OaEjJEzh/XI0qW
	QsVSJjkVVCvdbyZdLvmZclnNylnFUF9T4V6IdMuKz5i2Wzj3n8PgdyJLDe6TrBOuLWQqxy6eGLc
	ut3zvGhm6WERvPgnasppJJbrmFg2fEYNzA3SKmfyHbCzyLXXh3JkX+x4EDMXwS5ICmkLiei+lX1
	SZSmQH0EoDCsba8uxnFh3NEUTKT0mJpBh
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr251164445e9.30.1798410923185;
        Sun, 27 Dec 2026 14:35:23 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:22 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Mon, 28 Dec 2026 00:34:50 +0200
Message-ID: <20261227223450.3282818-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

The maple tree register cache combines adjacent registers into one bulk
write when it is synced. The ES8389 does not acknowledge a second data
byte, so the sync on resume stops at the first such group and the
component fails to resume:

  es8389 3-0010: ASoC error (-6): at snd_soc_component_resume()

An I2C trace shows the volume registers 0x26 to 0x29 sent in one message,
which ends with -ENXIO, while all the single writes before it succeed.

Tell regmap to split bulk writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 8e1b5f4cfb1b..84b7a4846a24 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1144,6 +1144,9 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1

