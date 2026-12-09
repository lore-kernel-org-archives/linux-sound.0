Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823646;
	b=vBF7N2319SadY/eowvw3yfO/jXGje9WKdfndnNwoR3FGdlS6Iu8fyhVmh3JHxikoUrSo
	 0EPcQuBim/GJYKKn3oQBblsaKUaTqV5ALoI+VAnEoptg5M0CIHeg2Q+Nj6QFIHcoyA5gF
	 +5tniXI+VCja498ViSxSA+K9ukdyYzIEzProau4YaQXuMX/2k7QOObM+u6puT4jgHsoGO
	 /d8TANrpfUxaIYERb8zhF6IfokFxd2ImNGHPdBvytUwKjZ4izZ51/8tMmy76vwCv1uki1
	 OupBGijSe8xFFu7RQgGbrb1zswhthTRrNJqKNEVBG77zIlcp7EqNYKcPqzrMYySzRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
	b=2nvKFnZTr7gFFjSzZ4UPYQx8IJSTj3ISsKNyXoxdDKcYBh8w+2sM99Z68uwLyKcwrsKF
	 Cd898MyO0rAjrFFtPM68FwF8OmGZ/c78XQJouY3y+QKgchOKtS5AHCm72bMrBC3yqHBws
	 OEfk24WmVyDs0jP/siq0zIQ0DNQY75cOZpphfl8LvXF9oEbGUqBsZqLFU2SQuGEdu3Mxo
	 /nc6NA8C0ALikgT3P7+BgOOsL48Oo4bn+sLEjEJpYPsQEYvXuCKNrEVpe3kK/sL0iKkng
	 EBx9qgxbCZnWLTBLkrDWVP+IRtngsTZ4QW7nRRaf+fSdkMZeJcyA47zLKyC3WU1I62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp8KVDdh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C5B606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp8KVDdh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so1759329eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823645; x=1797428445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
        b=Yp8KVDdhdtVSqBCumv2oZXAhiAoKMOPIKhef7c4XNFwbwszRLT+Rq0EFyAnqy9nhuA
         uX84cz9hcuqFj1y8VdZbDEfYV35yh1tVQlXj72v+oOGfomUt1dq3Z0jk2+2ozMrkZjst
         4y5XDF/bvRGGbH1agKjxwBAGXn7nCu8SLNMRGScfhn3+7+WLyE0VRMtpWGplDgDlYaGd
         Cp+IMsyLqS840T0MaL29QPDIvMzW3H82XNA2uEqwiNO4rk9Fsgbarj4pbbD+KXRwmsic
         wMjJFwhhbqTnQ+vJDb+3VKa229T2ZOrMWmeZDAyexGT9mqDjA5NKuohdHnqmGk7dNMNX
         r38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823645; x=1797428445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
        b=uc1ZC8j7JbOrHoU6Yr60fVbOhEWf1Ck4hjtrRrNO82PHcqnkJ9iTOQeQfhNUzVifN/
         yG0AAOTm/8nw/E3oTRnOORHf1XnuNtfaQNx5cJsB5Y11qBZEtrl1uQFELNiYVGMDbX95
         FO6/hTAPMK72eGEW3hfWgd2aeAlc8EGt/FxoSn8wLKA0t7TdySAcCyq3/wkt8LUk8rGN
         bDsCIiIFrNJqAo7dL3NRtrCaHUurVZIXIgSqQxrcCyJlyHhH5ssnuNmbLmChCCWt2ZBE
         mkCykkUJiRGF4nEBAI2DorTHUJsbEbmixrYKrmG9SfwzaYRZMiCz12CEjUrKIg2Mldnq
         Zkzw==
X-Forwarded-Encrypted: i=1; AL+hErHF9YVxIo24iP+6x7n9rng+qoCdhTGKpEwtSQ06nBhwUUzEiKe7Mp2qD3L14CWFMu7IZLKUWTNDomcxGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHU78Pbl8gqvXQAQ17/1E53MEnP2AMFCUS9wlYvhCxlEgg+jtNz
	b5ozUuQEPdyf89ZveTbE3LQ2S15AEwKxafoEhI8qsVZyHDcRxrqLJIFl
X-Gm-Gg: AZFdTZfUGHVNGWFnpsDj2/kGlShXS+b58bUzZEpz3CHW4NlbzezTGvluoDD2QeQjqnY
	HXYrL51vi1iJ6VpA3bu2m6S0G1jtSuH8E12BAuwqN65tAP/U+uED8ZFPszCjmYC5pzC7YT9D+rX
	kQzI4ZDYaTes4CnI3Jmbp2K2s/oCaTSZ1L//uo7ZLPIhxSt+KYc47RJth/TFdT4kYIZmLOWpz9X
	AlURRgxd+GSbSloewFN5/afybr5YeCM33MXGaEVHmxBWdwr/6EcdE6ng+NG09ZZJEmDXBRzaYsf
	skvFLUu90PNFQuK/HuM7VwIghob1v4+RGzJjJjVpPkBQtY0j0F/fpFbyrvJ06ybtSQ4R53UW6A/
	JN5SQFDsbe7ppqd5KwL774iRyOt41q1rFseomabT+5k9k2cRlcuIctp7S5tvoLphd25kvUWd2y/
	2bJltFT/ylb9d7YwzZcKFjBCp+oznl3Ja2pa2NT6C9iQ3xUcC3BnPtrse89AT/yjg/fKpCaW2G5
	A/vqVOqxc0Y/lFQpCYmkssnXjRY1Z1bgjzYLEXDaXRHfkgfhdmc3c9Jxyd3hVrPqvGznVQtWuFv
	idYk0PRaRI2UfseZ3Jj56eaieYu/y3InZFAuXGZndV+pVhfCSJVC15Dpc/ixajDLJkXoyMq6lEv
	TvLU9dPYcTYti43vtNNTj+wNNjDiutvkfWIKARJiDPr6mk5ZWPuTFBLVKBdGYd/JYzdeabuMM8g
	Uc
X-Received: by 2002:a05:7300:d20f:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389bc42a0f5mr2529590eec.1.1796823644910;
        Wed, 09 Dec 2026 05:40:44 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:40:44 -0800 (PST)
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
Subject: [PATCH v3 0/4] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Wed,  9 Dec 2026 20:40:21 +0700
Message-Id: <20261209134025.1269-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

Link v2: 
https://lore.kernel.org/all/20261208111315.58981-1-phucduc.bui@gmail.com/
Changes since v2:
 - Check the return value of pm_runtime_set_active() and 
   disable the regulators if it fails.

Link v1:
https://lore.kernel.org/all/20261207113926.491450-1-phucduc.bui@gmail.com/
Changes since v1:
 - Added Charles Keepax's Reviewed-by tag.
 - Updated the da7213_power_off() handling based on Sashiko's review.
 - Dropped the wm8962 patch from this series, as its refactoring may 
   require more review iterations.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (4):
  ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
  ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
  ASoC: codecs: da7213: Use devm_pm_runtime_enable()
  ASoC: codecs: rt5670: Use devm_pm_runtime_enable()

 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 sound/soc/codecs/da7213.c  | 36 +++++++++++++++++-------------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 4 files changed, 34 insertions(+), 65 deletions(-)

-- 
2.43.0

