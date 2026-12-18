Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556532;
	b=gmrxxj3sGxKTDMiUvK9m/awhYg0H0LwrPmax16yY10GOg+RRRd8KoLx1P6cTnjlokHhX
	 Ij3UhcC6kiLiy8yVBZpIDOdGZptY80XGZSQNsg1Evo88oAiw7KgDy0GoXTeVGnGlpRNRe
	 gWwve/haEIf5MyGy8VqOuIt2iA285QtlyYAiHOyfBQCC9dfNaJ9SNnhfXPtLfb1N398oA
	 DoCdnQCQwBK39ESU7SJm6wSivb4lF76+pOkibfQqlq91z9kWlBO0kEaT2YFuZiqsxMMWf
	 RvG6JoSO9e8FjsPcm3BQAD9aVcTd6ouMdGJXv54DFnB+etbH41WLZWvFER76iQK/4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
	b=VMGnxGul6zxX8yZJi1lQFTjT9ExxKU1QQ1x2LftqgtwveUt4cSnGpCXQVUb7oh+VsDCQ
	 /NUU4tppxa810C4wW9/iuojH5V3beLuZ0kYYkQ7x2X2uQdN61pMeM3OubU+njANag9VKr
	 K8/QX9hckpoGkAMhJ7PbWXtbLOzpYaKyOuSjpN7Ht6HEiDsz6rq35F+2KadMuVdVloYxu
	 JOJEaEXnm9PaVaHxmxYzxhHo283PqLPgRIXEFDDJqomrC5S41JHElQOXkTE8D6aDtKmX+
	 2g0QrGYus81CrLCf9Jx2PE+7PAH4bepJJKXPqqYB3ThQnhpEYDTPTxowjFiaypUJAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F21606A33F
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 01:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F21606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a43c0b706so2114644eec.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 17:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556524; x=1798161324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=qSIbifTt0k+5VsUmNqVwybwuHDsUHMTXfMP+aV2QrEfC/jRaBc5xBTvKKHs3juTnkb
         d5tdZjmN52P5ENQD/VTWFdMj2qbUSPjVIX3zNkjT5WpE95wbG5nAYKg3rQU/8YUhvjvC
         pT+dSSY4NjtxVZDn+Ayp3ra0YluYR65gRE5+3BxshHSmMLb8M3aLMC+vM5VugBnz2HTo
         DA0/iyQWJW5F7csxsqeW6++K/wL4RiJzzN5PT0A7ingpABVMyURNLd3XOgZ4D65KdCft
         hqUyhFmqSCwJ0JYyLd3HPV1HqcX6FmWVIDC8hJy2xMBSPKYFfuFOcsP4/HWsH8QYrvtg
         LPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556524; x=1798161324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=yrUOSLF6mhWZXdu5XftrL/2pB4wXBsfYfXN2vAAzICCKEe6KuCnGzgMB2OPCVoHoIW
         oU6wYxFUoQHwZ9MdhzuEuNUVJkrui6+BTCZR7JM6DCotMd57vzNnJ/fercFpuz6FUbIX
         78oYbhViLXgmUwNvhsoaKoFHw71OmKkPvRrC9iL5wSXFq7GpG7CFFaFy52J/xhIA35W5
         4h779JM+oB6k6Qul++ZVfqIU35XFa7AYVH2U3qogX60EI0JCgFdeHHYPdABTg+l7qFRg
         O/jt+TjFfbbOQ0OxCIJ8gFT+85eucfKN004oz3tk3USsSVNyvjsNLFuf8lKaYXXewr4j
         6XbA==
X-Forwarded-Encrypted: i=1; AL+hErEznKKMb48r62hPub/5RVjlNgRdkYwxBhKJrfDL/67l4vKQhe6bx9/Mug0036gJNiZIjTHupGNUTvOynA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Ve4zKslDRXwurOLjomSmJcjdBi/PkvS7KOCU61jHyayQw6eC
	buzn/40yerelMb93CuMlNHEODWIwXtL+waPUosYKi1c9MKTnqTs432w2
X-Gm-Gg: AZFdTZdqu5F1P5n4d343XhrjRT4yM2ghamD+eofPWlWItiHt8YPKQS1q1FRb/SQXhSs
	IlSRjlQYI4B5biQqjRlP3XKpHt80oOaCVbk+JRUxgiMxdAPedHt/k/QV37tLDVPbLa/vfm9TbPT
	JRpcchwsxyc+1dxNOWnCJUhfiNnd60Z7V7qPpZHtoNszn8ehixR6pslFaBbx7dN8nUHydHxKZuF
	87uqbOg4KEwMzzCvFP5Xy29yYibcR71eJIHzzSYa4cRBaDuTfFzFOsQEtZgdh17f8kFvdZtaV2w
	fWYHbSyxFpyd1DASms7VWk1ECMO4NDtBY/2QDCBUDqJSwkRqyxyO+C1/Wlxaf36wxGV3h4L3/F4
	7IZUyMjIqGg5dbTzN6zlx8vB6KC/ptXWA0qf5Q8FIdSyLuEUnNGFFN+P0dZfwFOXjsH7tetvBWw
	ZEt+ql2qg8rtcVIkRld4MXAycicN6nzomjdkqgHQlpWAKx01MFTPxLMA1dh1Y+fVisyimkq8yNR
	Bz30k9F2KK1X9NIp0OOzsBAMsvKsdClcPvZDo34/GetXvviJJuVPwJSGfPD/G5e990YMG6YEokG
	2RetKJaZkXCMr8bY+2f4th84XxzVAPfYtRjT3AYmr12sAd/6zRhxidZsCxm7GKpBKpAQkY4vQIR
	wVzS/JTidTJP09NBhAdfaU3RW57rdmOOiHiChp7rfWOHEy9Zv9xHIpcWyACapzw==
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4505139eec.6.1797556523847;
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/2] ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:13 +0900
Message-ID: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail while the buffer is mapped, and PulseAudio broke in
v7.4-rc1. Commit f14f5be3c9e1 fixed it in -rc2. No test covers this
path, because pcmtest doesn't offer mmap access.

Patch 1 enables mmap access in pcmtest. Patch 2 adds a selftest that
sets up an mmap stream and then queries the parameters.

Tested in QEMU on x86_64 with alsa-lib 1.2.14. All 11 pcmtest tests
pass. With f14f5be3c9e1 reverted, only the new test fails, with
-EBADFD. Without patch 1, the new test skips.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (2):
  ALSA: pcmtest: Support mmap access
  selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer

 Documentation/sound/cards/pcmtest.rst         |  2 +-
 sound/drivers/pcmtest.c                       |  3 ++-
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

-- 
2.43.0

