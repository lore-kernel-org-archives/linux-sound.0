Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148074;
	b=t0Okb3JEOyd5FkPYN/jAhm1POdOcVL7LK8mdLiculcnKtvvweppXBsIXQWY1nAT8PstO
	 xZ7ymsD/Z7devyTcbEEuRnfqQv4kpJIL28ulv/FGIHnCCGLxy7Vh6x+8GlBYtU50ikN1p
	 lQy9ZOBVnezYM6ykbc7sCpKlxcdDACTcqkAaa5I250xva3bxR7fjtKlekZxobfy55XBPk
	 z6mJYAfzYfcDVVdxEunz+S3lVwT8aok45EmcQVCHfb0hXqiFCOBYpxyzjrCu3vXw5HJni
	 PZVljeGtN4ALbr1XPzOJAOha5ChLjxGpoHz/MqYTUbz+HJCNZqOnUxcuZPRSi5o3J4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
	b=EWEnVY6Q5rqdmUJbVqfuTuEawkJL6kYUySxOSSOmc0a7yoiycmNnS2bnYYVgEaSBhD7l
	 avSud9TmstXhPl6NOJknYIVXyiKsLHFlCcvzBfKFr1g8VASRSEhKiorr6dvuGL4nw91FO
	 1A4zveOudN9UbW7pCm0/eXFQrxM0DAzlZIKHQZ2kpx2UvaJY92vtQX8zpjbtbZFA12Puq
	 99tDSYNhQKV2HbT/+MiwcmpkRrj6u6j3rNl2kh1K+Z5IuaqlPjM018tm1qGanoC54PwQd
	 xaviSUO5H3KIHfhAj+YakVlf5n4nni2qc7a/ajGVBzMNpYUz7xhDPdwInCk0xe8gjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8t+RYo3;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45A3606A33D
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45A3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8t+RYo3
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so22448295e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148072; x=1798752872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
        b=k8t+RYo3vXX/5zJD5pa8nbyfhvhO4S8TcHOwoH9FsCI/YHboeM3Lb4oG0X/KjIFAhX
         PrUtI8S2c/eI8sHj9RlPa9zwI+d0so4xc1PU2qlB8U4okfEH5rBBOmWSelaaPHcfMwsj
         j73hcvhrR8l1Yu0YcL26q6qzHMHp43SQ1MvVG0PA1r96YtOcDAOq0S1R3FAFRSl8O+5R
         cBCB/9RXdJuXKM91J9ZDc1JGUdy60agrgH0z8PTniyOMQUzlibszxmuzx/yLc29/K6Ln
         yEMeXcGTIKJGsZn15L9MVo1mS2WKh92n7t0UuLBfTaA+R+Nj/dgmsiHgXm1K1uVu4HgE
         KrQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148072; x=1798752872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLcCslCuyhXce7sBRh2Ylzat9d/4zNFlsivPOjp9dr4=;
        b=AuOs75UZ13pmlYjPd85Sh5YI2esG4lkX/aqvtT95u6Xqbb2oyWkUP1KUNC5bQqDkJj
         CWdfKpJm+7jZzgVEGx+r2bny7crli8+S5uaANBs3USTtRC3/CXsAHN6/iS1PCrLKC4ES
         4sMqbaxKzSIcAEJ7St4O0nh2c1ne9QfTFBtG2KH84vomcOTNv/idHpongNLfKKBFrqB2
         ha9U2DqczCam1yNlECx5tkOtCXCt7Aw2P8C+Jl5y0hyuMS6kqYQI/Pp9kRECmpvfFkZ7
         3UvAB1X5N2Ou7SDX+mKHAgyXFSBq7dxqOW6HacqpbF5Q9n+8k3w7EnR179yuWzqh0EXS
         6+JQ==
X-Forwarded-Encrypted: i=1; AL+hErGkT0JHyFiDXGZd65sk5Q0vHirP6Tt8rTbwiET11pZttManqU4BBAmSuDjrW17fvIvm1iDRvJi1NO24Kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2k+NYSnti17G+wzust0tndyQ8YWhLpEJ0ltlL5S0dR2k4bisZ
	3bPUJ24vMVbt5evpyy2y+PubRtTcbzXsPqXSCgiyi8zmeBa/cD63o82y
X-Gm-Gg: AZFdTZcI5BKJzdiNgSwIqCGRELVRMZy/ac6uaMDaSsgTDD7HzJDVF9+QAuB3rXkh+e2
	Tpa3ZSjh8bZztk7pwWljXQ9N4ovaCvrCzGXUJZekZ2lLTWT5G4JUpEIkMy1YbctCohRKtcm5ncZ
	yaV6g2pHIJaZ/UxgyfAqXpvz2WK2dD7K+zfi1nIVDK4hvEkGw/j6qKGHMQA3DWHCfj0HcPX1FsQ
	An8Fq/e3QtI7YAxCOg1icf6hc1hsjNiiM+68r7U9g/f04+UCCkr6KljzYE8krXoSMGVnVjyH/+v
	QKOO8Jv4I0pyqaHop1IGG7tilRRwBUzztVgnmoydR56mT4xRmtt27Or0OC2de3ePLeXRbSH9kRY
	JOin32doanXxhEglKjTqoYvtPlCeGiiEPJfoQv7UksED/6213CHrgbc1RvdK0v03KJWJnNi8w8h
	no3SKEeUKSpcfs/TLoPT8ueRUFmLLekTWD943qI95oVvKLc6J+bNtFw4RnWhZR8nBpp4iVVcYg4
	1kA6DbPOlu5S135L4iPs9QQR+cWlUTNa5l5mJ13X/SnOlH7QYdQshfvm//g6AMbrRwKBbe9N+G3
	Cjua/v6dVcz2QGdGljNGHXk2TrAXUStVKN8surAsuwLDh+pr5CqdC2FfHdV/HLLmVxE7JGH3khh
	W2tGG1AcpO5f0ICk4HUCMW0Jl3o1duuJwrt4=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr178718135e9.34.1798148072045;
        Thu, 24 Dec 2026 13:34:32 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:31 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v5 0/7] ASoC: Yoga Book headset buttons and GPIO handling
Date: Thu, 24 Dec 2026 22:34:20 +0100
Message-ID: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series restores TS3A227E button detection after a headset swap
and sequences key detection with RT5677 microphone bias on the Yoga
Book. It also restores the codec GPIO outputs that control the
amplifiers after the codec resets on resume. The companion
platform series instantiates the switch.

Please supersede v4. In particular, patch 5 in v4 could wait for
D0 after legacy SST had already suspended the card in prepare.
https://lore.kernel.org/r/20261224022004.1746487-1-mauriziocasciano7@gmail.com/

Changes since v4

- Release held keys even in D3hot and register a late jack outside
  the switch lock.
- Ignore stale work while waiting for bias and reset the retry
  budget before waiting for a supplier notification.
- Expose the RT5677 notifier through a component accessor and
  document the callback locking constraints.
- Limit the machine PM wrappers to SOF. Keep the card callbacks
  for SST, which suspends in prepare and resumes in complete.
- Serialize GPIO lookup with codec unbind and defer if unbound.
- Restore RT5677 GPIO outputs across suspend. Patch 7 relies on
  patch 4 propagating physical read errors through rt5677_read().

The switch uses mutex_trylock() once per ALSA registration to wait
for card bind to finish. A blocking acquisition under the switch
lock could deadlock against disconnect. Would a nonblocking ASoC
helper for completed bind be preferable here?

I kept the backoff capped at 1280 ms while awaiting D0. A finite
retry budget can expire during deferred resume and no new interrupt
is guaranteed for an already inserted headset.

On a YB1-X91L running a local Linux 7.4 build with SOF and the
companion platform changes, the JBL microphone was detected. One
play/pause press before s2idle and one after produced exactly two
press/release pairs. Bias switched off on removal. This run used
an unsigned TS3A227E module. I tested SST ordering, delayed D0
and fault recovery with simulated devices or test fixtures.

With patches 1-6, GPIO3 and GPIO5 reverted to inputs on the
first wake. With patch 7, both remained outputs across five
s2idle cycles. I sent digital silence after each wake with the
codec outputs disabled. GPIO5 also switched high during a separate
silent stream and returned low afterwards. These tests used
unsigned replacement modules.

I did not repeat the physical sleep swap or test audible playback,
capture, dedicated volume keys or idle power with this revision.

Sashiko identified issues in previous revisions. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 62c222565af6c8af3b2cee6ce60ff7b53606b60b

With Best Regards,
Maurizio Casciano
