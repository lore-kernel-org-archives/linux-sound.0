Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911105;
	b=M1/SStqbP4MVfI0XPiOx5YUhcsYz7Ad7DK1O7cOofRG3lBfLaGUVooKvFuuzN9bdUM1+
	 /6+ZxV6cwrTQsfqko6AuPAM2IdzVn1Rga01SzO3lKKtzVjGyqzaToBbEL+3TsPQUaaXQK
	 MFGlOO2rqadveUMTduLmP/4krRbqzfg8SpyPpqCnryAcn3Va84IogW04kryLT0d3W/oEw
	 2lx6V9ZZAJscEcX6t2J2V8tJ6POo9jyX39FX31W6dxcsp83jUDkRPo5ElHABvO9xApRIL
	 SyQD7qixiEDaDqHNtRv+hhj7K4yIajg527pnlE4ybINmPvTW8OcD1K8Rvq8k9+dOCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
	b=iwOTecOSp5fjryMd0p2kaMqMPUZin7CcuPu7ZQRN6vx2hdx/E6lgp3a6Xyfz1XAaHxf8
	 oCRcxpmFUek5ZiEVAK2D9k6B9cMM4aEm6VoK5WzPG84TAzhFeXlaTET7Cwvtet5j7DQ8E
	 j+hXeWFaa2QIkte3vx9nKlOkddRC99GTT6NMVVni5yN1/zKO0lsadyTeR2OQlgpHDV3hc
	 FUngVN6oiyjeijBVvzVo568r+F8mVKR+tovh+0RybZu/LTEEPwl8QTwJO8RgaUuQG6GCK
	 oJrnY+XqJM7mAtwonirSuxY55yt4b10Fs14q+eQw1VcyH0AxigESv0/SPJe05kbViRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D31606A329
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so13592615e9.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911103; x=1797515903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=TnNo0s1wdZ4bGQZdP/lfm7yHopI89B4N4a/rviCnnhh+CexbF1cYGirikhVTzIjDsp
         RyHKIuENxDjOUqW0L6anBnFdz0CheVXmWgXnS1PyEbx6LDlk0/12iY04ary/dtNt3UQ/
         w5lusZ0ZPyKn15j6WwOabH8kBtEAgzZ9UiG1tL+FynLzXEN1F+0EMzKxQNeKliYdJtFM
         NGhhgy+lXLGa1BDqhmdZpUaRKGW+arwiWerdIjauqJH/gsfEGFF9co0O8zF+0Ldqirr/
         0DnYG6AQx0r5fesCXJaGkL5Rr4tPww7e/GkVblYEcUAxUu0kaZS04HIcv4oIvOslisZj
         wUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911103; x=1797515903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=H4/Px/5IVte0IYMpp6TpC7398oCVySa+djyyFo6aD9f3QdMSM0TTT6bidIjOmr1h+M
         yDNbLK7+7WqbZD19RgLQTT1v1k5oIx1s1pdJm7kFOfVgjInukJrgo6pC5BjW4aNEEUfS
         EVe1Ypd29+UTfgDZp4FGS1QQui0vbT7e9H9urGwQ0v5vCP52aLL5dpATqhNU5aqIwYTo
         ORmU026qkTBlpzbVVJ3hM1esVL10ror9c0YpseieXQq9jfzn6Fp2W9WX4ZdPE7A0p0w2
         i+HZYYpXwPVM7UHgZ4vSCF58V0DkeszVNn211aL2TeXmGAieKmAFrCquOlpyOc57jDTW
         X6BQ==
X-Forwarded-Encrypted: i=1; AL+hErHUwBvkjPBDXyIjNdhXJJCoSy5WPqqjow38/jp6Qv8chGy2kHGWaGVTC9z0G3q441Qg1gBFcxa0LNNqYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8fn2w2oer9G+tKLbJfDjNukIEdqNReA4Nnr3XsmozWreM0Upf1
	dAw5hgvnrKlEzBxMr0ykBiTGB3GC+F3UxZUqq8Ei/WaMC1aZgKeUS/xf
X-Gm-Gg: AZFdTZclk0b+dDt7r3IHKb47zjukVa6D2KkUl21wkDigLA6Aj4FgSUpBkKgCoTUN1a+
	UmFIB8T6mCkMdxKL2ms9kkv6P4dgAt+H/oS8Ej734e6WpthIXr1NLabgVV0z7R1M4irs2IzmZpb
	InYclbIfyymJSqcKppuxPKgczegFRPZ5nWMKZ7zQi+lTi6FXYPxSRQCB4QbxbX1ksKBJGe74UOz
	iC6OgWl814G5RcvjyezqKkhaZZyYr/7E3cTPrMqFwC8bSgPd1fytnRvwqDa+d1PChVYxodlfXfi
	4lBXHFtiTE2YnMr7gF38O8Bs2D3NchluisMRnejZIJ53+6MzTpUri+oIcclsh6pkbGBjXzF8SQB
	7nXGs4SgDHlZGSc0Gb12HTmE2rq/hjnJQpu9FnY4zSI8vqroe0NwydFCY634eErQYsDMIJrhaSW
	LyQ02T4nrHpjV6U1GJYLgbv+45yA1OpwQekCtqczC5mOzkwdG/ZgTpYlDg97kMcSSb3BWaervQ0
	If5mCEhS/UdcFFEoH/tseBeOgBkVe21+TFt+1BT94Gmjc06kT/iSIZkmrU7CU/rGgqvo/4k/TSM
	mNcVyDP0zNCoYUPjV1eKViSeTuW9JZUTMd2RsA7O1U/wDGKxwGVSmlmtJA==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc0ec7006fmr117027995e9.0.1796911102366;
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: wm8962: make GPIO-based HP detection work
Date: Thu, 10 Dec 2026 15:56:25 +0200
Message-ID: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Hello everyone,

This series contains a little bit of a mix of patches (2 features and 1
bug fix) that are needed to (partially) make the headphone detection
using the GPIO2 and GPIO5 pins work on NXP's MR-NAVQ95 board.

A little bit about the setup:

I'm using a MR-NAVQ95 board. This uses the codec's GPIO5 pin to detect
if the headphones are plugged into the jack and the GPIO2 pin to signal
if a codec interrupt has occurred.

Also, the WM8962 codec has an external XTAL tied to the XTI/MCLK pins and
is configured to use the FLL as the MCLK source.

For this to work, I've confiured GPIO5 as a GPIO input and GPIO2 to
operate in IRQ mode (i.e. IRQ function) using the "gpio-cfg" DT property.

About the patches:

1) ASoC: wm8962: implement GPIO .get callback

- needed because the soc-jack core needs to be able to read the value of
the headphone detection pin (i.e. GPIO5).

2) ASoC: wm8962: add GPIO interrupt controller support

- needed because the soc-jack core needs to be notified whenever an IRQ
was raised by the codec (which would happen if GPIO5 changes its state).

3) ASoC: wm8962: fix interrupt mis-firing during runtime_resume()

- fixes an annoying issue that would cause some unwanted transitions on
the codec's IRQ line. This would sometimes make the downstream IRQ
controller think an interrupt was raised by the codec.

Apart from this, there's still an issue with the FLL lock interrupt, which
I haven't managed to get working right yet. What I've tried is enabling
SYSCLK after configuring and enabling the FLL but this doesn't seem to do
the trick all the time since there's still some cases in which the IRQ
doesn't fire. The datasheet doesn't seem to specify the conditions under
which said interrupt should fire?

---

v1 -> v2:

* removed patch 3 for now. Said patch was supposed to fix an issue with the
downstream PCAL (i.e. because of the ~50% DBVDD codec IRQ line transitions,
the PCAL IRQ would remain forever asserted), which, lately I haven't been
able to reproduce using the NEXT tree. Still need to fix the FLL lock IRQ
issue so will do more testing in the meantime and see if we still need it.

* link to v1: https://lore.kernel.org/linux-sound/20261127170039.663-1-laurentiumihalcea111@gmail.com/

---

Laurentiu Mihalcea (2):
  ASoC: wm8962: implement GPIO .get/.direction_input callbacks
  ASoC: wm8962: add GPIO interrupt controller support

 sound/soc/codecs/Kconfig  |   7 ++
 sound/soc/codecs/wm8962.c | 233 +++++++++++++++++++++++++++++++++++---
 2 files changed, 224 insertions(+), 16 deletions(-)

-- 
2.53.0

