Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877402;
	b=WwbSme+EJIs5KlfGqeEqq6trgd8KG8w2hVOZ8Nk1sSqCth7FOazx4lBJLjN9js44XlBY
	 sCsJpxhsNbyv67DEytIWynI0er7ibqIducDfKpY5UfomqTCDlpSLoCfA3XQCiqnYvBalR
	 hFl15TODDNH/PWmdKKHyneEC5mbMEaWDeEPVnC7HzBlvO+ZWkene4bxhwfGIQ8j8IgEZu
	 Sk0xcd7XJ0IUWYKjcAh1mUYF+1OYW08iLAk1ZeqvALqK2+GdyIKgd5qPBi3VILHGn0ZsQ
	 WeMBOHP7RlKhBcJMDAYfveZmfi1xVjiwctgWLyOuzMBAozNOfubEx5F6+fem4udBQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=AhLgBuTWNW1aikKLx8ELhxkt1GjYXNJZrHHXj9AR+6Y=;
	b=NUhPqqiJOwiDeYYDHmlT12emqqAZStw4xXMywNt5bblU3y4EzMqLYtAhHA4RAvAqvqJR
	 4pH9TToy+xYPvh94F/Uzz37zQlW0m0bjJqQpvVHrpH8kxbMkKeZxjOpgUk+96MgEeVog5
	 u90ux+ADj+Ryl0tYQ6Sd7nw5Kc7Bu+c1yf5X+KGz35CAe+HtjBBuqdIPw7JJRkSkwTbfh
	 fCUlvyaNFmM5lJiNJgdax3WE88wK7/jXVE6vQ+aR/n2u2DoTuRa5fHP+CV/msIdoxA17l
	 SNXO0p8Lqx9PrbgYfhtFPldnajE5nvja5vQjvmGiHpVpEfBuuZQPkiN4fJjHq1nEwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BnxUzKGh;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3C2606F9CD
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 18:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3C2606F9CD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BnxUzKGh
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1766654f8f.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 10:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877401; x=1798482201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AhLgBuTWNW1aikKLx8ELhxkt1GjYXNJZrHHXj9AR+6Y=;
        b=BnxUzKGh7Pgp6tndALlzOxhde+rPdDgcV9B5yU8tLf+OrE74sjwciyKAr5sg9E4bol
         Ohs8eNQV68ae3NHJpjJ33vhVPYpUsAh+JzF+dj3sNx49GJsJAUGbyFDJr5yak9OAaJFe
         vYmF7m8OM5F17kkAGYUm/2DMvY1duFCdEsdAKyN9kgWbf39zuERjUplHWDLDHN4lt/wy
         ehphX1Ki484g3ccWFZkG2MnzlQzTHLpzGUKCtHyCJug4VDYcHXJ4oI7GBftgV/H6fewZ
         O+bfhQmoe303JR8s56Rz4EvlNjrwsUFdrJM3OFGXiikfkzPk8IBhDABWVD6npzH88jqY
         29JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877401; x=1798482201;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AhLgBuTWNW1aikKLx8ELhxkt1GjYXNJZrHHXj9AR+6Y=;
        b=m29+NqigSFAszG5lo/tWX6pjWVaOhVki1qQsKJKXSeweakDunw4MUkq1/i/KSFi/4a
         MmbwrcFS73dzJ+qYRpyweixpQeT7tszmEt/q8QzsWhXAkzvc0K5vN0I8NVZZhXPgqkPs
         XAQko6kFncqR6KnbMTB4PjwbMohxKmm9JkoargpWFinpjNj38snqhiUCM9cl/ZvMMgI6
         RFpVXY2ONdk2jOFAhuJoQOYHV8pif16P5SCArQEg3B4n5/ORMyzBq94L7KOeCKGxwMIG
         7pq0BfJ9724ldQQoQezrCHOJF7ewTUYeayDeAFL7CW5vinxuM+HrNFlzdPJT7kvtY2+3
         pteA==
X-Forwarded-Encrypted: i=1; AL+hErG+tbnHwArgABIKz+2hM1JIXDyuS1NQeeqlR0QwV3mKYvwOMUI0256kSKiOZzr8B+PHr5hMAiBRHVxNCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFj3P+YZEP5BOgrnp/931E6PC7qiCsOBcKmzPYRbtopq4sy7Kd6
	+iaRvnbKb/hcHOFkAIInI50B1TQJD1fu0Fh7EwXFrJriI6rJr3MnMPcLebZAtjkRCps=
X-Gm-Gg: AZFdTZful5iR1afd2FLuOkwikV39XrmC6LZUQEn8IJMxSmFQ+yVnM/zxVXckQWzIrZY
	Krjzedzt4PiPLWK6TGsaTb4BcNgiIw4s4mtRlI8tO3qI/EwxlMDlQL3UlCiqvVkHI9gSt/tVtWP
	1UJJQZBwYBxgQ6MlPBbf3la1vaR/sms2V9JP70Nu9pDJDH6e3m0jhv34k4kFdmoIOlozKicccZn
	+5D6svPcf+c//dJpxjpJeNUSAiTnM3tZCDBITp5VtJ9S81Pb7rB1vN7bL1VcPNCdmc6ozxc7NAw
	I25oHrYUq5jorlG9dJoEbBSbZjXjiTK7LzK0O0mNYJNkj1AgOx3JhNV9ZTskzfBn+wkrUFMMBKZ
	7bs9dFkRwI/MrNFgtRTLS5v2HMloOLvQegdoxLQYXnMlFkXXH51bf60CMMQq+kEdeDq3AwEwhIH
	iqPttNG1YDAznaCEAcKupq6lsKWhAwt59IHHQOROTlz6p4asc91NTMVLwuepKhGarG3dK8PxEmM
	zmVtfHvFfBYCoqanIyYH8nL7g1aCVCxrqIAU25TMEt9JHEwqYvHU5VSnMrs6YJOvmmCVkJ7dEyl
	vrtUW9/zYqII9Wkt+Y7+Djk0/ABo7r9tG0KjE4jdhFld1MMvBT1yyrsrGqhTTE3lSuR3kVaie9X
	JcAz8ugZ1QEroRo3bzz5AYaHufeZZHi5viDCXAg==
X-Received: by 2002:a05:6000:40ce:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4eee32f1b04mr13591190f8f.17.1797877400880;
        Mon, 21 Dec 2026 10:23:20 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm19652447f8f.45.2026.12.21.10.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:20 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Oder Chiou <oder_chiou@realtek.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH 2/6] ASoC: rt5677: Drop duplicate ACPI device id
Date: Mon, 21 Dec 2026 19:22:55 +0100
Message-ID:  <17a4c5f3f53a3ddc3cac61826a66abe5a1650463.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=GL94cvZCCOUQNbXU9HCKdN86DB5y0qs5E1q8geIVZSE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrKW6Ch5hFcWJGgqMbU6NP0tDfDvXtU68uzQZuI AeCUm+QvsWJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayluggAKCRCPgPtYfRL+ TqdHB/9IVm3g0NpPuO+r6eBQ5TFhhg0WU2hB/Swq/4ULL+DbxtcEsq8hRzsVH7iUubO8QhOU9tc sAQn138B9s5j7RWSBlF/ME8fV6/DBbHpIEL8jXY5iYNr8gcmDqwqmpYY5dY1fVlimzV9Mg3ERoQ OUtnsXdkrSQAumiuVeDL5Ai7PMwnwEckZ/3q+v1pD/tvkqSlVXuRalMPEABKSmJDBr+iMv/9dyz CYSe6YtLhMW4+zSrD4GcFv0TrZVPJCHLvVZUuMkw8Fzik3r6Jdvkd+csoLBAiuwkeoIsgZG1U5t JEUvn9R/S7j+O2q2nyMH4gFuAqzRbTFeLQElbDL075QpYBS6
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

"10EC5677" was listed twice with identical .driver_data. Drop one of
them. This effectively reverts commit f43aed8dfecb ("ASoC: rt5677: Add
10EC5677 ACPI ID as supported").

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/codecs/rt5677.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c23a8..ea653cbbb650 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -5239,7 +5239,6 @@ MODULE_DEVICE_TABLE(of, rt5677_of_match);
 static const struct acpi_device_id rt5677_acpi_match[] = {
 	{ "10EC5677", RT5677 },
 	{ "RT5677CE", RT5677 },
-	{ "10EC5677", RT5677 },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5677_acpi_match);
-- 
2.56.0.rc1

