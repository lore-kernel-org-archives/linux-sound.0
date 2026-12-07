Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643594;
	b=5ryxQZLBPvh/n7CZ3XuCOHk3If0CZxIT7ZF74sDiWOhPcq09sloFA9sEqUKayKxnOVmr
	 qcLOvqmvZxhWHJbBMhtSQeFofK6fVcXqVqdDmZu9P7QgiTi2C3K0QHrAk6ieGpJAjopYu
	 4GdMZAqh3+Hg6PP49tcIbocT16buzhH8AvnuKzxSkiBY3umtvZ+5WbSSJvbhaHdsW5Old
	 MNFOvjFoGYPea2QD/h+uaVKZmisiZI5P4dGpc1BIkZNBx0sWJ8bBzpBADMUrznkGdAXI/
	 vH8Py+62/tma0TYRdjL5kP4KfbiCuidPQty1YMeYmqA+JfRW2NgylLm/7xj8Hfgzp4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
	b=Ay39Z30dRxL0lAfTy3tLvfyYRpvO5gGoaoU+DF1PFVZETVEtxar3b73PAqufw7yKbMA2
	 4I2Ihq8G3cE6KCxaClvvMm6V0GSTzKLE/XDoWmqgCgOt9baY6YEkyXU2NFxRDN6pwZN/2
	 JzcMyzYs8I33gO8/zPOt91X27y5A63Lb2VOJp4KdHMWazbtKDPlP0AUv+MNsVCpqBHqHb
	 2vyLTVupQfO6GbJGETbrNNHj8dJnaVfScklxphfbs1AEDijBCu6p3U2Gl5HyqgdIEmd/U
	 zk/L+ohi89+TjTF45dnPm0D6ZSnI7/WJ1kyg54tRz9NbMItXZGsvEgI8ai1zy8DvBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifKvvzWO;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893E9606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifKvvzWO
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1787779a91.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643594; x=1797248394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
        b=ifKvvzWOzCUUS45njewJhljELcYbOepeRpp0Ey4I7+pGyzP0ovchUBJpx7DitmbPKb
         Nh7aOv6kIhCH68vfttaVZvzd9R9rjudBDIlBet7qrx6Rg1Oi6TwmmjPWix94s3HNdXio
         bumWi5qfxiDNrU1D3CMykXZhznYel8j+2Vg8GSVYkGJgtxUfxLvI2kY7WBvN84tuNFxE
         cqp0M9P1OFeaitUrasdgw4igscDdjzrPsBUAh/9L/keb42ARHon0rbU1fksm1iluPdH0
         g0hYx53WZpqjWyKmnERVDv3enkK9INAACWkHrwZaNGCSrGSC65wwzadPay0nJXaScrof
         +QKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643594; x=1797248394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
        b=A+XWua+sTwF8dMKBQnjMdAbVh7ENPq4Q+ianZTnUdCUOLudPz77Lb597k2a+C1Fv8S
         L3fwuM9tvCmFB+4kiPviOX+/wB2z3VWyYRBd7UqJd5/79zIJdSF2JPYpE/YHSnVSP4+g
         8dtY/E7TVl/BqArPZ6/z4GkXQdS5bd3bcVaJ5NmzI7HngISHRLEnJdBsuMQT/utIBh1V
         1GTKpfq0vf6SVvAMFAqWqnlROl0AMLQIom8iJRDYeR8/Xm3Aa/Dd1LH85rjKDFU+Aj6q
         +5vk3zN5v5DYU41yErYzfaXHNCipVavLgANn+ogi9H4apPAbnYyQCbEqXGDrFKkpFLM3
         Ox4g==
X-Forwarded-Encrypted: i=1; AL+hErE8XHRjUviCZ9tZqtl4DMjTY/bSeLS7fHvH7T3zIAamRSl9ntC+rn6hOoz0vVt2vtooRWTW4x6zLnw/CA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIEUGBv4fPWN6M9kqVqtDKq5Y2XLJ+i8kbjb62xT8wIGbH0xZD
	7C8Sjy5N6BNIJDgKi6if+79VNYy+e4HSBSYYgDmFiTWG9Ii41GvgpwfY
X-Gm-Gg: AZFdTZe8SEskdojQyM6AvMTqINDU8MxiBVcw9izRsQDbVC9Dx197WkfBEO5mKiJF+yw
	cObts6Ku9/8JAfWxz/3ZW8vQ5PPJryA6KtcS/llKn8Ldn8Xw1DZob6psRRprePgjp1DcaS9Km40
	zqJJFScnHFuPUfi4GyneHkfky7kPL9TwXpq+eRpEZ1kP2sbrqYwxRY+ku9qKX/f5pPYOOUaIJYo
	qEjNa8x+F+xW0DucjCV7XBVffuT/jP0KyZl5huz8jvc2PR/0sXjBlZMsmBbsFHXlWarYNiiza8o
	qoh8XXHsqIc3YujgrE4oiSf0GFl5Wgdphft0k8l80aA8Rme8MQhwpdPJPU+/qLK2mfRvDLz0Vlk
	OorZD4NEs4QOmHBZ339xIC6LIgqFX4676d6Wv4Ge5rk5+I7ct/oCxejfuDGZ5uH5EE+IsA6GvoW
	gSTpdDOsInR4ZLog+UZqeb23ggJ1p3OhYeDgvHPUssJ1JPapLyT6eVqIWVh08laMjKuelDYGQFr
	I02SUpNbpPR6omeUsUTuUn39jOTwDxeWQCH0WMthOuUygH6PBE2gH04IOg6DrbNNuzRkSFxp/lf
	3v/+WVmZVctK+oPGNuqVREJlyxBtw01Rd+ibZV0bRXf4BCs0Y1QrDKdJS/nhRztHEmUonXVZRkA
	816XcY6eh2PMBn66AWTO5dAU4NcXv56yqX0Kvt3Qd/l9O
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr8712963a91.7.1796643593762;
        Mon, 07 Dec 2026 03:39:53 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:39:53 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/5] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Mon,  7 Dec 2026 18:39:21 +0700
Message-ID: <20261207113926.491450-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in I2C codec drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
  ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
  ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
  ASoC: codecs: da7213: Use devm_pm_runtime_enable()
  ASoC: codecs: rt5670: Use devm_pm_runtime_enable()

 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 sound/soc/codecs/da7213.c  | 20 +++++---------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8962.c  | 14 ++++----------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 5 files changed, 26 insertions(+), 71 deletions(-)

-- 
2.43.0

