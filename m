Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024709;
	b=vjKnKz+GoYgsDPORuil0Tg2MVCkAB5WShSqa0SeRu1QHKAP5T7fwqHlinnYUBp9mcmtN
	 pIwsE/hqe78Uz+eD40VihPoQJUh1xIFfTVJWn0fzPlJUpUJKemkkHtomnyVxE4kz1y8zp
	 RObUGKjF2qYLhwDDl/pS+8i0BJpEU903nUUB2H8HwyiHeYk2/UK9mqEeQf5Nnzm4enC8i
	 hEJ0VIYYep1TmQZw35lK5nuBw1Kt2A8Q61e4FuegC8R2uYUyvfTTIER4wgZo+kR77nsa2
	 FweK+Evhscj7Lj3Oqpmh7XdUlr5m/JwPeDaVx0cDEMEcddvkB7mQPiXGrO+OmfUtjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
	b=pOsQKrhcL+wjXVKtDKS2b3rwU3p4w+4US3rGmIVOmnbSP0Y/yKsQmSAXTetrBwMGNUr1
	 8Hs3JaXOHjtFePRxhXgxSgt9er1I8qIHhD7uP3fuDeyl3KMrVE8Ywfhab/ynZwGHvDOlu
	 EbBobmCjlm6KCLgxMZJ9me9n9y7nwrv+wVuQufXc89FMS5zRKEa9dyD4iYGh3mTQEU8cf
	 oqtPUf3f0Ur0yjhUwri9euNFJb271kgOkEutMlLCTb/CQYiikKDetqfVMkHrx30DRpBYT
	 Toa5WpwHif5XvpReUZ5Pz0/Cmy5y3evqPn7A0gz12nmcodLMGk1Vaaf48DqVY47Y3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZIU/ymMx";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1CA606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIU/ymMx
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04f61282dso46740405ad.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024709; x=1796629509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
        b=ZIU/ymMxARBnUnBagf6q1zZv2zGGHUhr+0xnyBSh9qUdqB5TjOL2NcF0KAeKw7lL1O
         NtiG3u+MRft16xDjNnnyQlPC69xqnTQldKUBSijg69zacmqOwp5V4DGNkxNXHs2S0l33
         8DN9oZXK4w7zd3WWbH8MxjCdzIbbYtsB1kOVOKqe5kK24xEtXsixSBrIQyEyWBlc2Eb3
         jCQSVbSzfSedHtfVNsLtzoxwaln2S1HZ7Hx1MmhTgq24IL6cpNtfzptYsbFWELebsCPq
         z098DYpipW8jYSW0iZChJyps2feEmdOXO8Dzrk73ZybcmrUH8PAFBj0urixa9TTHkI9f
         13vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024709; x=1796629509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LooA4Wm/X3+WXekOUfzhALkYK06TWDsAvUekNKnO7is=;
        b=ElFN+/r1bHIPvZAF0Kskm56er9cc6xhB0/bVRxXy572BgvT1garB6Z6PT2VBjRushS
         ZYZDhCykDSEDltInohj4to90jSN50QVsj98cGusYI+Tz0U0Iw4NDIPoQXVbDIHw7vxK2
         LZDo9cHYQHkQZxA6dJR8bZBIJiD4XBe+M/qXecOmz4pdizRtsIHKvvfPERM9StgSVOIx
         ZSi1TOMZey2uHZSC2ZU+hPn9hvBIU4iXcn1jHuBBjCt8tFc2r+oIc4osC7XZMdfEMKBG
         0s5CZdJ0mYUpWLQmIS10K6xXKOByQvXzX8TrySEB+zk2h/aErd59ZsqHmcIX7pt9PUvH
         Dizg==
X-Forwarded-Encrypted: i=1; AL+hErEU4rmrNfB+uT6ytYGs8WxFpaYF2tSkTfjMVYhmm82cTHjTwsZxHpAsHSLdpqK2Op8d5YURurMhkR47Hg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9nAnavZoIBLE3P8EVAKk9PQWD+GtumHaQpNM+nSg/If72M6NP
	+fZCp89YYqAc0mBXNLCENdxVUnFIM9KMFI4L5X8RxoO6f98z5BUtH/h9
X-Gm-Gg: AZFdTZexSq/4wnAFzZSnscouMxgj/lS7Mx8/MItUp1j+fOLpfEM77JH6mLJZXVuOcHf
	5SJQoQg3wHmLdvMr1v99rqubVE05xOH9C5a72p65T42MfeLz9qVnZ/HDwZtKx5GXP1099VBhO0n
	eLUN2jgJgjoKXlKxjWkmrDw6v3HAQaVPAvv8am6aEhTqYGJ3YAKkG+fiWP6NCME97GsyrYyzO9x
	+m6DEGDwfS29oquizVhqFw7f0HRCi5LSASOsrRfFb0kkxja7tPTqyL3a75kIs1v48JGfGVpSwj6
	UOTZaiVqRw1t5VjlRoV3QBV/PjjP7nSCKP2ZbsMfFJ1c0I90reHhl16InhjNP9u+eFlGTN+j9ar
	zJDqRc3vNbyjfLju9JIi0Z88TE1fZ9h/1j3MUQsVXTqicKYo7H5BmZ1GfoRCZnbm2TNlDgtp/Pw
	uS34QtNDpzaFIPowIa8TvSJUab7SoSHnSB7AM0Rn1FzdCq30MVD6kmLVjNfzAEPQQAwrN7Gu7fp
	8GA7FmkCuGDvrEBL5C18c6xdoUxszvhhQjSnG5axxjpNZdcWqd2ZUy/VHa/CAjNyWj+Gt/1gODC
	t7GfTwbXWdjVOYIL/ZKnxcIVQ/5Bed10BGdYSh53rJ6Q6zzj6C6oGJuv1MmrR0e6emnI60FxGuW
	djQ==
X-Received: by 2002:a17:902:e845:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f03ef58f10mr358509675ad.5.1796024708718;
        Sun, 29 Nov 2026 23:45:08 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:08 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 0/4] ASoC: codecs: handle component match allocation failures
Date: Mon, 30 Nov 2026 15:44:58 +0800
Message-ID: <20261130074502.98224-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

I found the same low-memory error handling bug in four Qualcomm codec
drivers. component_match_add_release() can store ERR_PTR(-ENOMEM) in
the match pointer. The current code keeps parsing DAI links and later
passes the error pointer to component_master_add_with_match(), which can
fail badly instead of returning cleanly.

Each patch checks for the allocation failure immediately, drops the OF
node reference acquired for the current link, clears the match pointer,
and propagates the error.

AI assistance disclosure: I found the bugs. Codex modified the code.
I reviewed the changes.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

Zhiqi Zhang (4):
  ASoC: codecs: pm4125: check component match allocation
  ASoC: codecs: wcd937x: check component match allocation
  ASoC: codecs: wcd938x: check component match allocation
  ASoC: codecs: wcd939x: check component match allocation

 sound/soc/codecs/pm4125.c  | 13 +++++++++++++
 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 sound/soc/codecs/wcd938x.c | 13 +++++++++++++
 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 4 files changed, 52 insertions(+)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.54.0 (Apple Git-157)

