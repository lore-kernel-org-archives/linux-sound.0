Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728412;
	b=g7wu/lrRV5INRG360bcoKSyY+nidXDEV1V+sL6LKeH4X3g+uTIkPwkt+fm38F5N0FxHo
	 hnCR7LgC1CFyCMqxj3iuxwOvEEhqCc3dXMF7uot++/QtR5xCtR/Yatby7OQQzjnJ08oc5
	 EQb27now2DWVQFVMbOaseJYjwkyB4S+AYeVMmoCBcCNUfpzFMUlkbt5s5a5wf5r1d136S
	 BvB5dhVAaFrvDkb4MFdi2WZNDW51zIHYIflNnAD097exG+z2zcqCQE0xPycoiLMrFTVlr
	 D0JgdEpjvVbgDE7HqKTjhG4863Mv/e96/7wTUDdnS2CMFljzh/YGENGFt0p4rdVj0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
	b=etoJwbPNaKPe9IKviJVKrQNgLlf428ZoRCad3cSm6bt+b1QBK873KAsqPKsQKKIBeQH9
	 QnXe6/9x54KgGpQYn/LW9jJ3E5H0W/YibHEB59NAp1GwUIEa+bBDNjqJHS7CJz8s07ABh
	 R4cqWDM6cR/OsSoEqlPWmtOsrJxRKaM7C7WR1bf9/XaKm2vN2Q5VNBB/aRZQYY+akQtLo
	 T+RagtLaHWHJDUzjLhmn2srKt4CmNdbII6k0zaSNQ0RaGY77I4kIjkXyvr/DTOLd+OBK8
	 OZeJ7NFyNJUt+tZEuLxx2jWm8TDdcx9mF14l8+JFMZUxpQ2aGlbgFpnbSTa9DRKx8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNX1nPfk;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59347606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59347606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNX1nPfk
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1999879b3a.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728412; x=1797333212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
        b=oNX1nPfkJi5IQszxxNPm7nsK3BiXCrYfwNkSi/h5cTnA6Ya9CzPzQmW3uNZUYlpUsO
         KaBwber3oBDfWZ2TGWqyerdfwMuZRHXTqlYsqEHopsTYhX/uASu9YZF3SJu9cSP+OqpI
         mH7/ZQ4M1CfT6tlwsgHWNXBG31nGHPOA6rhMdIECuIpK6fXVjCQCme2Kv+rW5RXKKBOR
         xQCLfE2dZ+/fLAhze1663f//QwkfKVfIGMOtCEvYsNihxRq/+hhF3cBAEfrVX77ul6s+
         aewIAP7rSGqiYy1fl6tJ4QBrfpnNPjb+wHX9AWPTP35AHv3br71Qw1Arq/D53uR5hF+v
         68bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728412; x=1797333212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QXthks1LpY/TA24RvlG/0SYbWV56KjNhmKxWWMJdrM=;
        b=xbV5k7YusyebHAMtGep2wfXAylx0Irx4j4l8MuEHSJp9qP16Wo+c1STm6km0V/owpc
         mmiQOnNsrlOFmZ/bmH5WThN4Jjki9MImVBIpWQO5KC9/yv341T5oe3+i4x3x/OIyCzxk
         oqZMIR+vEQtMpI2d4BPks3qvSgGLFMtDKDkq8ySdwDlKwP2bhp5HXMrmVQ6skVnlcZIN
         YLsHNVOBesbYG3PD5hN9mpiyXVi/zNuxJcJIzeAX6RuCRmq+4FLJinrvAiZO9rZf3avh
         0EuxTUf27nLpFX6Gpoq2vHnqtjhiREccRVBCX+NSBy5NOu9EtCxLoVS3ZRRBrEX0+6n8
         +8sA==
X-Forwarded-Encrypted: i=1; AL+hErEtL6QCs/7hSDbLhU4bdKVf7lq5ADe51TcaxIJ+H0cPEdD33/kP68pite7aDGxKvAbr1qsha2oT46iijA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9B4LDzPf9kZWcw6NYu5HqvXCPOl+36Sc8lr0tAlAVA9SoklRYN
	eEwQNVLvMvDaoZTtNWu2iM+Tp1UYcTIdKZKOYKz74teMTxUShU+fq3BQ
X-Gm-Gg: AZFdTZeZrQqVDr0/uC0wTVwS0WOonzdYNfaxzLNPPxij/yHlrF5JpPAr2uBA7siwnhl
	hJ+36kLq+2YW6Sbsk5cNjLhwbiZIPa8BPZODrayl/ClN0lufYAOnZjoHlJH9bSyBYknQiIO6Z4n
	638quG8YK2sTvDuUCaWLmHE2Y2owQRAaL7K7rGPNzDWhRsRS0EN6Sloo957EVJjYfwdUF0cRn1j
	YEQ0Z2IYojUL1gatezw62IzTJgFIra+YkNPdzEQZ5BzwEWl7tjvfXIhiO1y7c5EMzIuEvHfBTPM
	CApIg5FAQ2wJDxYbuuo/K541ZnmNa5SCWpLAYIazoNc98KfzlXX/qmgZsZ/VMNklrYx5E6F4Low
	mPT4BwF2LD499i9vCwpycYjlranqwAgezZ0B6JQvfYdOH61yfIAfofJXuPxhafjULC0JCQo9cWL
	K88N267E5LCgDFOw0cYz4luKbu4As00agGRFdJBEzGV3zWHhSMM+Trebrge4GnkqAI9Io7s4aVv
	awK9kGZ5j/EcJbiZXQ10bA4Xn31rNkACsqrqND2XOFJmda0anGrvIHnXiKOXBeTx83r345v0L4O
	AMnUkX5eoXZ3WI4xx3iiTssSUHlXJQPXQJcMzifY6tScFEsesZ368H7rdN2JUlY7dXbOy8bDCTn
	b2dqMu0hA++q1uXO3eNjQ7L3XXzB7xkeVwTW9QOZD82Ws4xOurhySrR3q7LGHw+KsCAY=
X-Received: by 2002:a05:6a00:950e:b0:88d:20ff:15db with SMTP id d2e1a72fcca58-8de2e7c484fmr12451565b3a.54.1796728411145;
        Tue, 08 Dec 2026 03:13:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:30 -0800 (PST)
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
Subject: [PATCH v2 0/4] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Tue,  8 Dec 2026 18:13:11 +0700
Message-ID: <20261208111315.58981-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/da7213.c  | 32 +++++++++++++-------------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 4 files changed, 30 insertions(+), 65 deletions(-)

-- 
2.43.0

