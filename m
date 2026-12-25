Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163431;
	b=FFcu7+Hf2HZ2RbNQ6HUxRwEU7BGNbkZj7mHAdNEZwZ+KtFrzyLdcUBu3Cq7lRYwn4p8q
	 GDkTwXmqYg39Zf5vV5WsPiurzNg2w0DWdHcPuFS4TAl97aH8f9Z2C4d7HRZCLKT9HBFTA
	 zgT03bFX4192WppvREfvOUq+1XhZSISrRruJTY2m4oRUvkesydIVevmf8Nl/B/XErFVor
	 p3caCXxyq7zeL5Yhw0dibd2fL9bifyRngDAa2ybGXU+Yxi8J/CfuVoQm/swfs56B3o03U
	 rtmfO3MGkq9fdO4QR4mW0wYbjSFD+y7EY2tv+0Fzlj6PNlJje3feq340HLYnP4JfceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vTp95irqsSqjhnLoHpAnUurvOoM9jdpRLVTKP2hx0GE=;
	b=aM80saxDPsrI3XlvqFf0i/ffQVSeavz5fpgy7MlFKH6fpqWPbXZXhOpTQVhgP6mL1SgV
	 +6Mb56GnKukQ7aKsdJUbueEDQVMDiUMT+1F3/cTdWITwa5mF12PA0eeJPBuPHDKwhxe1t
	 ovudTowJ2ooYxJJ0Waq1Vc5+cXkSsp/wjOit/tiC0s9v7gGJGwH3E9FML8YCvgBmtwQzv
	 f3kwwGsFaArjM1TidDNnb95Vy7AaO1SQnxzEWViTa7Z0ALC5TP5/YN+D5aEmpYhMUyvAL
	 p65aiFJJvu9qklUnClzFjQr5LauDZak5l2GfmV3wnafM2ez/bg/7WWeDrIEFy1p5G9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRg3GLdD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7580A606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7580A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRg3GLdD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso5289775eec.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163430; x=1798768230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTp95irqsSqjhnLoHpAnUurvOoM9jdpRLVTKP2hx0GE=;
        b=TRg3GLdDP8ccnqvosUKiKEW3KzluyV4z473UvC4mfJdDnDdxoDjJU85k5nSXvQ6M3r
         bhXt/FgXPqd9QWBsaIjmogguUGCu3gAjlmIaemIm7PyNQuW93PGGp4eIxk6pSCNW0SW4
         nVXhzHz9K7TzDJFnjc5tVqaxZ6lYCMhDxNmxnZSyoLcrdeb19fp5n9ZsT79DtE6DMfDc
         EsG0hc+v60Q2VXAZUJYmH3ZKC2+MT8cBZtzLQwB9K5cRMMO9Um5Ot1ZamSRfWcg+9nwP
         gl9fmHv1nV6b0Y3kp/ihpDXrfo7pwUVaeZzp1MTlJZd+hYVBcYp1nZc6s/u1IyWNHa8X
         PPSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163430; x=1798768230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTp95irqsSqjhnLoHpAnUurvOoM9jdpRLVTKP2hx0GE=;
        b=QQdkH7PcMRaq+O3QhaaMVrPtRi2GOS1wg5XEcVQM+rl1FLQ5DdnAdirIvh+yAzD5Ca
         KSIzXppMke3BdVj6elkoDb7hyIq/E1Fj3GkAygMYMPJDT0i7dV0irMVnHJeXyk21W2WJ
         axmUzB400QU4ildnRnNtdHHNrdgdg7N3lSlSFTKbvXQ65E58+xkRST6fgAqIc2NWd9d5
         2NwAHej76pkEN8TEPHbHiacgSjl9LjICmwS6lKZ+QumDL7MK0950zeuY25KMZD4uc7i2
         IvLAG9j1iArnm8+NjTG8Cjv2eou+hg31sJGr8Dp0R87r+iF17r+/QtvjWrS5T9UsxevO
         vjtg==
X-Forwarded-Encrypted: i=1; AL+hErE6timPEKADcT+uFrqqu7FffSpfwyHU++3BbV7/kHnQuDDfZKsmx/2T9eGM1PmFfd2YJa0SBbSEUNTtYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvGCofMNI3lLa/DbY9jpxC553/23B0ulC9fLW2KMy9xTGBIYAt
	AsvhkErvhtPdFp2agQRG8scF/eo0O/2YdiITjNmJltrexwAZ2t9oyjpU
X-Gm-Gg: AZFdTZcNHwkw/boaq0EFj01H7VJ6A0R3HzttWOmVLPm7BCAW8dkHU1D75NH0RXKgC41
	7Mzkm8UsiQjHt6fz/MRB7qNJdAw5EbiayGRhvfcMFSQoC9kv3KEg+YFN2hEpuaYOxJZV9TZuwHH
	d9OP7XqV4hA+NqJ43rGM/gypyovV16cs8QT26HRkeAnynHh4it+YpWZe48YNEFGP17Rq30rVVUL
	pWuyjy3YMb+DoDtS8H7SsNvAqQbmhmTZMCO7qHXDvknStLy9Zpl3lWKUbyDYB4mQzjyAi6d6Vws
	0353xbxq309ewcl0YJUb4P9vA0wWqOKPEa560/SOvvfQSMMVNrCNq6CCR5u4IwtZSWl3UoG7ByB
	KEwBPKUJuPghhUyyHqRpf238wTV2XZH7TChRsXTSsw7MQyAFjFkf5NXDqZsk1e4EII+HNA74VW2
	oTW08nbZ/3vjXHzWaxIH032qfGherV/YhoC4QVXgyfNrU19uMbxqjmrvdqZf+3VPRWrXLGo/puN
	x1PnTeAS4ndtNVn+HPXdj5LczlYoyWRAqM5G+6kxnVmgMTojvqTp0lsJvPMLIqLVEG88d0/yciT
	tHe0BZJ3iZX0DJp9+2QYzgr4caC4rMfQQzU8Q8YvTe7eF5PbHWSD6f14/c7bT9jRbeJYe7AathE
	jqvUW6Pjc6GBPphK74r4TYH3EUYHqdvrdnYg=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr13902584eec.6.1798163430272;
        Thu, 24 Dec 2026 17:50:30 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:29 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH 0/4] ASoC: rt711/712/721/722-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:16 +0800
Message-ID: <20261225014939.58599-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The RT SDCA codecs keep a pointer to the jack object owned by the
machine card. The card can be torn down while the codec remains bound,
for example when any of its component drivers is unbound, leaving the
codec with a dangling `hs_jack` pointer. A delayed jack work item can
then call `snd_soc_jack_report()` through the freed jack, fault in
`snd_jack_report()`, and leave the work item marked running. Later
`cancel_delayed_work_sync()` calls from machine teardown and runtime
suspend wait forever in `__flush_work()`.

Clear `hs_jack` and cancel both delayed jack work items from each
codec's component `.remove` callback, which runs for every card teardown
before the DAPM context and the `snd_card` are freed. Serialize the
`hs_jack` update against the interrupt callback, avoid re-arming the
jack work once the jack is gone, and cancel the work from
`set_jack(NULL)` as well.

The SoundWire driver `.remove` callback can run before the devm-managed
component release, so use `devm_mutex_init()` for the codec mutexes to
keep them valid until after the component `.remove` callback runs.

Hardware validation was performed on an ASUS ProArt PX13 HN7306EA
with RT721 using the combined TAS2783 unbind and amd_sdw unbind/rebind
reproducer, including `function_graph` tracing, without observing any
Oops or D-state hang. RT711, RT712, and RT722 were compile-tested only.

Some code and changelog text in this series were prepared with
assistance from an AI coding assistant. The submitter reviewed all
changes, built the affected drivers, and ran the hardware validation.

Gris Ge (4):
  ASoC: rt711-sdca: clear jack on card teardown
  ASoC: rt712-sdca: clear jack on card teardown
  ASoC: rt721-sdca: clear jack on card teardown
  ASoC: rt722-sdca: clear jack on card teardown

 sound/soc/codecs/rt711-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt711-sdca.c     | 77 ++++++++++++++++++---------
 sound/soc/codecs/rt712-sdca-sdw.c |  8 +--
 sound/soc/codecs/rt712-sdca.c     | 81 ++++++++++++++++++++---------
 sound/soc/codecs/rt721-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt721-sdca.c     | 86 +++++++++++++++++++++----------
 sound/soc/codecs/rt722-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt722-sdca.c     | 78 +++++++++++++++++++---------
 8 files changed, 233 insertions(+), 118 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.98.0

