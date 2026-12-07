Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643656;
	b=VhWx8y+P4x1mp1KTUqm8RmOIFZbYvb3SpqkPxX57iRDiEwlQaSMnS+BBFfZ+JHHdFvoX
	 2hA16Cu8+hcr3VCY8Y+l5NSQW9U+jK1KXwdX9ToHs+Pt0GjyFPpWRAthAoASjXNKA9cVU
	 n0jlsMNbhbp2SQ4R+vt3xUy4ZiLSRM85omvdByG+KQCvM1vdhGTgLnLO+PkPblrnhly2w
	 sdMgqrZVSNB2Daj4LuSJO2rHvvBP2zd0ruvF3KvUyXZ9Hg2cjhurs1UJR4Xp9jRuEva+t
	 DO8SciNcrF1//a9RUg77PBcKHt7Sl/iqmL0H3g9E0tyBOFOOn4UPKxPlNYHESPu1NLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
	b=w/cBzWPMs/+/bUGpyVidy55h3hYznu2cFPpWyRTm39bxAxoFpkodqDOLYFc2YxB/yCgy
	 29hp1VX5oT+Vl8D8CzzmwS48UpEiA7qc7610Av/3neiAMptF++tMFJwgEiTeR9JDVHvaX
	 +LWWYUt4nEj051eAEJLqEUYEdDzp80LkyAUrDvosg4xzB75dYlKcqUoQ6TQnS2Y+M3j6c
	 yasWF10DXFB0Y7ugXrERo/PjgFkJWw6VpvvqDZ8sXoH0RWuLBH1dSIKxHzo/qy4nK7DFz
	 5nX11Jk+Y5cI+kLdqNdbCgwHKdLn1tTV7TMi9D/zjtllKN3Ta1iB1WnZ3Q7AE3tPLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fAOEtJ/Y";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AF9606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAOEtJ/Y
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413997581so1877857a91.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643655; x=1797248455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
        b=fAOEtJ/YCXYot8+MXqfglQ24KMBHPCu82NYwZs76GDbE8wJe0j0YC3ShMXhqWZZM8d
         /bYvoX4t8kz9CUnzCbvAxR4weDW7C1EJGrDs6S5DBibIC78f13owyqT6nPbXjnLZ/BJp
         cpLjgdbQad6Q1g5WGt7mGofZr6oUn3N+Cz7ftOCJAMl1BEfZDYad7w/gEmmCSUl70dDC
         elDJwpW7UnzWv/6bDBHCfsi3+VIGCVkytsXDUuHKUSB1A4Uh31y4uGFBXwYms9fonWab
         5R94SmEQTiYEekhuN3VT80j93fXo82qChnCImTKTWrci9XBMOw+wh9hatf1qSCEVimCa
         1NVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643655; x=1797248455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BG9teHsRS5FcXJvEIc8idLwvV7djZDkpVryhMVFB0hw=;
        b=zKRdkbBsmAyGdQovK/Rz++9Rv8ZhVcARS47LKwpuIvxqEmTlAD71LZUcHz5o9C8vW4
         bZfMMVg8+jcSvm3B3h4F/0xn14V3BpdQ3yUrvTT+ymT0Jw1l8qzhmYFvfxJEu1Abed/3
         fi2mcsWZ979UaW3OkdxmWIr46YBzM9m4UeIO2Rqx7zqH6+QKk6ORstIzI0ivic74eY66
         m+hL4ktvjERF6XjMBeOlLY9vWerrv5U8PgFYikaMvKnY87ddr2lqRVsC1KqjDlVFoFNs
         gPqD0qaEz9xD4KuUQS0EasduxVALPEQNG1oN1RBQG691htLvuUT6pdEnX0EljoaH5/Az
         aW1Q==
X-Forwarded-Encrypted: i=1; AL+hErH50TVdtE+hRg1e7y3mVj3HL2ozWZ951nex+fx1XCQtIySzx+L5nwJFkpSvn9aO6z4/yvEPg1u2wAsAPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGj5fzxwZ9eigbyzg4IZZ4mXOFSb9nwNo3HopPeBoICwndCcRRu
	wlOYC4y4GvcEMSlFf+trH13yKPFUSk/FyqmBJb6LRM/ry/ERTSQDP9X9
X-Gm-Gg: AZFdTZdPW8TWVrqSvO9Mfcu3VSZvfZKVy5bmAVoo52ueG22V9kuMkq7THt4+pL2lXnt
	JMNeXZdBydSkiY1ltZv6Xb4+yMhB90t0hhAAnMbuOg9hkGXo6bf7bX0RrXKoMSr+cG94m9l6mXA
	EokiBM7JfObwXPAnr8sd7k8Lw8b/eko76VkKDkd53Q36cdhwQyVA9NxM0Zo03iqKAWMbwmnunOj
	oUEK+tYKIAYxINxOIwI6up5cT6qufga6TwcimNTMwrwQwkfpTC3vRWsrWBuwD8PLefQjDsO/sQC
	FbnwLfRC9895dZLwqDnjM1G7707xaYTj51BDkJNnjj1x1rMkdzZqjfAaC08JcfWbDX//l4BQXlr
	xuEJbuq3XL7KKZ6Smr5QOg8sLW8WtVjLA1OG5qqOdZN2G3wv9mrRCv3FJnI6lhCRsbkxKBvz8/y
	FEkd+OUkuIjTwsUc8BPQgJXm6Kvc6uq9F0x4EZPLz+fHnJLwt+2zvolwhQC5v7itD7Qs99y2Alj
	p82jc//5OUlRttfVMAue9WY+lyfZpCO0UA0NIaKIkF9F/qh5a+BjqlfBiwoLwDGhEoYQeEkinVM
	dB+u1EGVIav8eU61MryIZfGBxlkLZiDNxAiRTakFfqloNjAkfFt13HdDMRs1wvluQKjs99EXLbu
	osG6jPLuiBJHjN7OdwRlCm7/0CYFrbpW8FI7nMglWY5km
X-Received: by 2002:a17:90b:134f:b0:3b4:2eb:d9cf with SMTP id 98e67ed59e1d1-3b5e063da1emr8547471a91.19.1796643655221;
        Mon, 07 Dec 2026 03:40:55 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:54 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/9] ASoC: codecs: Use devm_pm_runtime_enable() for SoundWire codecs
Date: Mon,  7 Dec 2026 18:40:30 +0700
Message-ID: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically in SoundWire codec drivers, allowing their
remove callbacks to be removed.

Also remove redundant devm cleanup in rt766-sdca.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (9):
  ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1316-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
  ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
  ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
  ASoC: codecs: rt715: Use devm_pm_runtime_enable()
  ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
  ASoC: codecs: rt766-sdca: Remove redundant devm cleanup

 sound/soc/codecs/max98373-sdw.c    | 12 ++---------
 sound/soc/codecs/rt1308-sdw.c      | 12 ++---------
 sound/soc/codecs/rt1316-sdw.c      | 12 ++---------
 sound/soc/codecs/rt1318-sdw.c      | 12 ++---------
 sound/soc/codecs/rt712-sdca-dmic.c | 11 ++--------
 sound/soc/codecs/rt715-sdca-sdw.c  |  6 ------
 sound/soc/codecs/rt715-sdca.c      |  5 ++---
 sound/soc/codecs/rt715-sdw.c       |  6 ------
 sound/soc/codecs/rt715.c           |  6 ++----
 sound/soc/codecs/rt766-sdca-sdw.c  |  6 ------
 sound/soc/codecs/rt766-sdca.c      | 34 ++++++++++--------------------
 11 files changed, 25 insertions(+), 97 deletions(-)

-- 
2.43.0

