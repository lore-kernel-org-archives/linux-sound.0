Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410921;
	b=iyRWEvwOwsHTCtLmp26uhYe/yNoO5da6NkdGgtGzoUG7U3DU57+K2fQHGy0/74hVY1OP
	 Xyy6YTd+RZYb8L8oSSmbOTanzNL7o3wVwzGCT3eKlJtX6WoH8hE6YH742AZKMSfr8jvCI
	 S+4JuZlISogUB3Lb8NJBYMRMqzfMAqr+8m8HveC6+rtjz4SNLM+z35jzR6hAXU0GrupVO
	 HPpLDNVcytnZMm4SmnSA90TDEsZ5zmlwqqUQxKPdst1hSVks81caGTsFIvEPrvtVEG7hU
	 r1cjjhwLT+aA2V5RNwA+PKAOxc+K8o/o96gBdAXbtMaVDQFqz240isGNtq9YdXg0aCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
	b=MO377rddH58Rrzhrxi6ARXCmeUk1f+b3Rw0YU0ISi+hMkDCcOT3NQKH/FnYxCQ7rmGZ+
	 sNdaULzzj9HCXZNq9NfYQThS8If/wspkV9KxtzXgla/8hTkU4DkIQOG2b8HP71EJGU0Fx
	 4UDUiXzdb1XBTQrWc9xVAkaGlurPnZb1l8Ew8sArkDBut9bvsNNhWjOQFVZFTFCqSJ3+E
	 OPPb05nymZsMb+0GcNAYOvGql/kr/JuyxbpkW5KONHQZHbeFG96xxnXbonvrtkym6bWdn
	 5blMhfyeG5eeLnC5w/CnCnMsCQgQb9gDaCrqgUhLwH5B3uIrSeezXWUMQW7pSzyVrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAt9MoWW;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8BC606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAt9MoWW
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bbb1caea72so18787935e9.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410919; x=1799015719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
        b=kAt9MoWWTXLp9t987RNjq60CxKnwWl1F5FhxS8R5jjHerC7eYEIj/lVMAZk2JhmBxF
         xj6+Jq/RB0eblpskkM+/t/1FleNmImWdFQ/7nX7TNAisjRiiruxTiB/WTnLW/Hbrj/ic
         sv6FR/6Ou7I64rfUmk2jVMTvIPtqckCcCrtXcPUD3QRaMAAFwegeV1aRjjc+lxGCXBXk
         8dTPFFchuPVN9tPralH3FDQjxypdMQHx7DXNJaDDqiKjKxGMmoUQhWjsxhZ9pCxwowDg
         YiaMYDUBSZEfySI5hSWL9xyOzezS/GHinVVbdUzEwoPkituBjHWFVXKu2SSJ9sMoXFeN
         8itw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410919; x=1799015719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PobFabNV+bObBPJFKA8WDG7rxe98MEz+R16/2ceafg4=;
        b=nr3lnwFFcWfpl0YmWBqlMgut78o54v0dy/XVJN7P8fySy2L92PopfN4K0OogVv45g8
         X3jhN/i8dIKak96099WAf1eeB1PAmh5w45MhGqrHlKmTiIFKOeSXbz1j5UrZIbYUvKqM
         iE20Kb2Hl2M9nIQHl6GMpwXokhWW1Dfpa+XAIhq/ueWG0q12eMYqp6Di+vta91elKmaP
         /YIpXkHEe2O/veJOD3xYjc/C28fchG0s5ErBrro+dKahQuMPIKtJVGjG1fT12UV02NpP
         Je6rZLs7Ywa1SSpG79RSzjJTWFeSPRN8Ts2/AlTxDyZ9x7tAcJfqGhje5GLtsNQuvxAV
         rUWQ==
X-Forwarded-Encrypted: i=1; AL+hErGcFt5W39T/F/jPfyPESTZ4/PErMA2YCfG35oYn76/hOlOh4dyG3TK17kl/+ivAeXw8OjLrCQdbHofiaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGr7yuMsAfridQgl7TavZIn0G5oxzWkMjMsEdiAmNulCui2ivfp
	AXpsVNttZMAVLAJhvZz6V2vXanOCpwOJBbHgsSvMZzYuEfrLKmeX9NJD
X-Gm-Gg: AZFdTZddcgvxC+WQ4IerfBWkFnb3cw+3AnfIVjGSKKYU4tSsYZBS7oxT50rbbkevbEq
	JvzmDZMISRvX18w6PqVw4JinsbOERAWqM0JWuXLoXPPZ6b7KSvzPc75PDtNE8VB+y3QJQBbUwGG
	TlK/vDdyCTvI3PF1y3Fbp8TLIx6crqXAEFHUfw5os1b9ZGMnrhKEN1OtdrX+P/C+qOFWFq1TEwF
	uRedfNcyhw1WR7L3wSdUBqo95WTcfeV83LYvmQqTHp59qDQR4ewNA+UHjmM5qz4HrNe6zHs3Ntm
	TSwDUGHKN7YuIfMKy6QYaJOozZWPtv88NJKNhH0XWWsm1aRyn6r4FcF2I2Hn/FBLOq8mVb5u1LU
	3qWfP0IW9npzPualFpHRQncSaSRn+GLsEMqi8FFdwxipOAhxVtG7Ee54F2p1y19JF3SxwrUWpZ2
	RDAf3O9KtC6dU5jjS/7Xc0+1Ev6FN3L3FX0z3t581x74KoK24xQZ3k4SW6Jx/01HBuq9LoqerSe
	Zm7DFxgmHMYfCzBR4OPow58ZxY/K4emGWXK6ABzWA0TqsaFaugagocqtm6MI98c/uFGhBTLFQOR
	c2peYxK3SgKldXeBcYhfh8jMoHWeHJhdkSiPCvy5289ImTB+h/ZQiLrbJPhGy/A9475DRMZg21v
	PhivVoqu6zEu6nIg7piUy18eOYOGBOA0Z
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr294650235e9.0.1798410918820;
        Sun, 27 Dec 2026 14:35:18 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:18 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Mon, 28 Dec 2026 00:34:47 +0200
Message-ID: <20261227223450.3282818-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Three fixes for bugs seen on an Orange Pi 4 Pro (Allwinner A733):

  1. The codec stops answering at its I2C address after the sound card is
     removed, until power is cut.
  2. The core supplies are left enabled after each removal.
  3. Resume from suspend fails with -ENXIO.

The board needs A733 support that is not upstream yet, so they were tested
on a 7.4 kernel with that support added. That kernel also had a separate
fix for unbalanced MCLK disables in this driver, which is not part of this
series. On the sound tree's for-next they are build tested only, each patch
with W=1.

Changes in v2, from the reviews by Mark Brown and sashiko-bot:
  - 2/3: drop the register cache when the supplies go off, so that the
    next probe writes every value to the chip again. Without that,
    removing and adding only the sound card left the cache claiming values
    that the chip had lost, and writing them again was skipped. This was
    reproduced on the board and is gone with the change.
  - 2/3: add a mutex so that shutdown and removal cannot both power down.
  - All: remove the Co-Authored-By trailers.

v1: https://lore.kernel.org/r/20261227152631.2812750-1-alex092lap@gmail.com

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the pin pulls on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 48 +++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

