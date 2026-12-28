Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453509;
	b=NjYgp3aRZauWs3AolEyStB7nt31Z2ULuU66FBaHPMNhGV+Rv6PW7RDAdWgaAf3iX9Irg
	 92p3LLrVLxEXWTWneLH43zHyGSN41uyNxCxAsTZL9x2tBXKJIb84NyZjpYKqGKy22JHfz
	 bSZoyauwXO3uTxjQ2yhDSM7Wmk+GjWW47gHzzrHRxb0PFHGcDTyRC2tTy4r+nR9Du0hO1
	 kdCb6ZMcm0E7+dPWyXEVrt3Y4SHJiFZAXiM1kX0hcLnGkop0x3y9PgKHzoKisj9xR766Q
	 rtDVf/BIddOQe3I+0jcCKnIBasBpkj0t37ZVQSAL2l0OEpSxTY6HVK3HZBxRRlVmYGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
	b=xW/Ml8y2mmN6wlPQWI71E6q7q92EBctd3yNZRTBB6NlyqPsibd5FAyD7wRUMyTRyvdfx
	 AJP9N35RZFpzWawtMPrhJe9PrK9x2VLaP1oTRKc9TqCTAMybHvJ+K1qdkZjD15uNXfzwA
	 a85CYXX/xhIjsEJbR5P4B1d34IwWEWcIwZni6QGjMvKHjtj5b8h5mgv9yhONd7d3brGpt
	 tm/7qxERCtsBliMgbY6Q3qwonfIUjPYqNMBx9lbgGHY68tSvs1/aFYE4/dgK4Rr7nwz1D
	 RZEC5IOOXvVafMD0bu766xsM/FSxND19F6w+uFRV3jWCHjEUVAASpb/m9q1115QHO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r13w2g55;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD6C606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD6C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r13w2g55
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so8934735e9.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453507; x=1799058307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
        b=r13w2g55ONSbT4SZSbdka4DiSA1xdJ+UGngVKjf49LS0m7S6VDo4BFMU//uloSCbNr
         JRBTT5LinSKOYpswqcc7u+HrHYvDGss0GLXifHcDJruVmxPO/LG5glwLJyAHe+4hv91i
         ii95mdxX7UzjDHr5QD9tSlcHeh6TjU4r+cH2AvYY3JWn7yfMJKm+SpUgdvRUvzQNMmvY
         kx85T+Gt/W1PfOaxvMYCVaquKBx0QUY3m9PWN2iiasORF3Zkg8fMQx4gxgiHLIPxLjiH
         PtMtRfaJAnoqGLCWsqkEVUvdw8m+mdG6/QOupw0/JUsHIpQQ5pByhIOjnujZUHcCY9rM
         a/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453507; x=1799058307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sG0syDgmPGBh6uynYD96xKgZD5v4x5DAvBXTqH11H50=;
        b=lWR59n9NPm8HygUbzd6aqe3kBv3J1mzOyGtXjoMdTYKrEovnw5CJfZgvjZGaR7KlbS
         tx6BgXYJPSbOSnKv2dNegkSNv8YTWQoOCJX8qgOnvZ3h6501L90JeyvCGsicgQDTmwHM
         wmHnFtxfbcRZS+/khaR5ejfMi6ls4DainmHbClGtPg51aKtQ+x0wi4kEUh4oU6rhMi4y
         7LjshfSQ4Gm9lU2WSN3mWr91RQ3wSFBgxEXE6+f7KZo1XHWQ0vBjmh9lIZDnGu0TmmJV
         d1uETIe5iHJ+JBguvmEDMG6nmyZi3mh6liphC7v3giBNFP/GfRla4iTw80rPSjuWPWje
         6VzQ==
X-Forwarded-Encrypted: i=1; AL+hErFDcUKwUBnVqjGg4KS9b1G/RrM7OeYgUfWXdzXCFcTIeR8NmIRQ5pbkSWz2aOfG37c3m6s5WzFZHXTP8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5roHrwnKrgFZqhT/TPDeMQW9NR//ryjHBzOeMCMq93b4aFaR1
	A2wlPEFYjWNivt45NyKEhjZZskMt70DjKVeQGW8OXNSFKxXYK52utNmR
X-Gm-Gg: AZFdTZdTxIahg2cskY/6sOByReiDxTPBXisy2bVE2cvNLYfxpRP/c867z5aE9rXCRv2
	Ak/ZDfuB8HTdph2wB2y2WdD6pWF5+ZLZyKxtB7M1fCv1hwrwg7kppIINcvP8Us54Xx3+3Z1Q0Hr
	FxfzOwBrnhEyYANV48bUeWC9Ww6w6c4Tf4qSMagRTLnrq29zYHatfJKKYv4u7v/OxaEYBUI/saU
	LVKcO8i9dhnR4Soqo5FR5P9lIl1j41B/n9IxjPojFsjSlL+JjmRmpcO/EAJx+UKrhg4rfhMLNWE
	isCLS5rseS8USrLnvNi3oNWq8j9BfGTzuPekEzKPe+ogdMK9YQNfvGuRXzyY5qnEkQGnITdnHK+
	pjyynoDCicLF2gGDQ8mWHqiJ2ph6LqLIrKwrRdi4nlhO7clSMMpAXVCV3VlZyRMBaeHcn1UdBpR
	mxTEO9/JqD8G/tTesmzPoy7k3J0fP68idIHx1EHNG+BHGtQ8WkcDoWSs6azKHjAcjnGr+N15hWS
	vS4YyPV7xsvX9Ti/o3bxQVPq8Nq0W/a6aN+uvItUXgj1IsebuJnyIlArRczCdGYr9m6u7KvYse+
	a05vE8yIvcFvEatJvwBpq8GbpdkadQaI2ol/hbdMCpyl1HXXM1d2hDyYRx/iR61VcNNnu2NARxG
	odAjTHFpH1+uW9aAigh55X3dVPPpNLsXK
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdcf85bdcdmr247989535e9.1.1798453507219;
        Mon, 28 Dec 2026 02:25:07 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:06 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 0/3] ASoC: codecs: ES8389: fix unload, rebind and resume
Date: Mon, 28 Dec 2026 12:25:00 +0200
Message-ID: <20261228102503.3804047-1-alex092lap@gmail.com>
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

Changes in v3:
  - 1/3: write 0x10 to ES8389_PULL_DOWN instead of dropping the write, as
    advised by Zhang Yi.
  - 3/3: set use_single_read too (sashiko-bot).

Changes in v2, from the reviews by Mark Brown and sashiko-bot:
  - 2/3: drop the register cache when the supplies go off, so that the
    next probe writes every value to the chip again. Without that,
    removing and adding only the sound card left the cache claiming values
    that the chip had lost, and writing them again was skipped. This was
    reproduced on the board and is gone with the change.
  - 2/3: add a mutex so that shutdown and removal cannot both power down.
  - All: remove the Co-Authored-By trailers.

v2: https://lore.kernel.org/r/20261227223450.3282818-1-alex092lap@gmail.com
v1: https://lore.kernel.org/r/20261227152631.2812750-1-alex092lap@gmail.com

An AI coding assistant (Claude) was asked to bring up and test sound on
the board. It found these bugs while doing that, wrote the fixes and the
changelogs, and ran the tests on the board.

Alexander Grec (3):
  ASoC: codecs: ES8389: keep the I2C address on power-down
  ASoC: codecs: ES8389: release the supplies on removal
  ASoC: codecs: ES8389: write one register at a time

 sound/soc/codecs/es8389.c | 50 ++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 19 deletions(-)


base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
-- 
2.56.1

