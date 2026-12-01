Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153155;
	b=3ynWOaaTdA7yG4iygnR72gKfi37I7swlHcmBipAIM+pTTIyU05LeABgA3ZbuGOINBTFP
	 d2kQNOgvPc0AMjr/w1uur+fHsFHO9QPJw7mqgBc0pYaT57Jjar8rKPupJSlAGol3JYFpe
	 bOvP3uvQfRHYAywMX5BysXV2K14nTaesSoHgmE8oms8t81nT4vvAIMgYM3N7E6YRn5hXo
	 qrujcXdlQ9FsT3U07ZBrdm0E3/Xg9jdZaVCXHolaZwuX5be70fuuKg9siYCP7uFxctonq
	 a2B4sbUZ6yMBIGYcfrU9IQgVFWVvoxuQnIAC3doZIKXHlvWgH2FDeddh+vBtbR4EIMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153155;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wM0kY1+LR3ubR/QEfc9z4ER16YGtOxq0xhmF8jGKg9g=;
	b=xno/s6AgAS548YpG45omRCYkCBKvEAZlm8DANzx5Su+sAOQ2CoSVl6G06fi0V6QMWeLC
	 k8JYwKosFYpx4EXhkI/7qfYxOGp9vC/2wRHn1Q1bGn9N+io8zoFOH+rLAJxX4kCjyz5u8
	 JNPf5rR/lC+LKd3Y8KAs//90m4eQihKSKb8rOgOe3+xzxz0cFa+4BnK0WgUwPS4I6Duw2
	 NmaM71fwHt/aI+8RkXPoRDl6sFAZrFPQKsmQLPGaQ/iw6/KGjwq4uwEFLkSrtMfjoAOtN
	 wcNYalGZB6XO0PszKnPmFlamP0/08F+MxkCKT3AmFkt6w1GD70eyHcjIGVPPCp4ileg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyJjuOJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C76606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyJjuOJG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153155;
	b=YKXBHR1EKGlGCv8NOgrmjR9Pa8+YOHLr+n7Am8mPR6hASRDStR7p5qsz1Rar4zzjX4Ss
	 mdPqmxLUUtDu7BTuq3DUf/N8CCr7a2U3SJDCV7W6391GwH3R7v469oSUz+uUC/l2PEcGb
	 NuhUJaksX69oD1xXOKrFsGp51HBcaeCICub0npcHRMZZY8ZFdWbCzoCnj8VJ7HwhRHWlA
	 oipNUTq6MWuu/VGSXa+0EBggq8A88BR3RUPrpT4LxKQKPA8HqUvETU6IJQLHruHsJGDZn
	 6/jA4RDV3B4i24pF2qzHzjVKDb7c/+nUbGIb1DmZ5ZHK6zQmaXbKeLzHallsqYVgWAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153155;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wM0kY1+LR3ubR/QEfc9z4ER16YGtOxq0xhmF8jGKg9g=;
	b=QULz+xgUDqWgh/eNcopxj6t21T7vhoeW56EoRI35axHtOEBuU81BQmROnlZrbzGtn1nI
	 CmbHquwqVVpLFUXdX5VPLT40JMWavo8RWha0O3E7TV1KaD/+GZeNWGeosog3wYQx7fJ/Y
	 5Ocz5yS67iqozjTe/3YWDP62/ALqibY/C+5EZUewlWc2mwrxac75ajgPLFXvKxDowIQ1+
	 huMF7uTBQkktCJi23WyFkRq5uGfvmnsA8vvgn9fF5E+27wPxITqcTaMSobBLjvyys7chj
	 7D88ROyNcTtGs/9jeJfSkFCWpY3yFY9RGIFxmVuYI271Hns1geXDwN1zRe229qrzwDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A86AD1F000C1;
	Tue,  1 Dec 2026 19:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153155;
	bh=wM0kY1+LR3ubR/QEfc9z4ER16YGtOxq0xhmF8jGKg9g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DyJjuOJGj38UKX2Qz3eEx2mxvXbsKRh7E5LiGYcuFxm/ycH8CMKmMqNvHzp8qrT7k
	 bEB1KiMLx8hsZZwsPHmJn2+lLTW+Js137MDbTK1VbGWL+E2Xh9zA8jynqyTBy8QOEh
	 cQrT+6d0CBYVA68Gwa6XsxQDtaUfWWW9zez2Mqhq8Lh4+LtbBv/GkwR7Bbddn1hzlS
	 7OHuGxNDsKCkrfX+apfwWDLvuXtrlhVN8suPWLh3tRWU90zZNYdkdOaPmlo538Q3QN
	 COQmy6m+CBneTWepFBlVnGj7toJm8L+9M8+GfYPQzUWHTBw9hYnYT5MlJLyRTEeLUR
	 2qSAJmkJABXaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 386204EF59;
	Tue,  1 Dec 2026 19:25:54 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] ASoC: fix devm use in pcm512x and wm8994
Date: Tue, 01 Dec 2026 23:25:48 +0400
Message-Id: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g2YKCK9irgYx6iRosPEFkG8u
 6NdvsX/B5hEFYN3dkCUn5quSwK9MvCTW0ZB7ZOBc66Ic0LjgJ8Q0dnqsa8L4YI6XzqClIQog+7
 Prmn/tm83i9/uB5znBY60agRwAAAA
X-Change-ID: 20261201-s2p-lpr-asoc-d83e231bc4a1
To: Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Peter Rosin <peda@lysator.liu.se>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Shenghao Ding <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153153; l=1204;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=xw05a83034GZOaWnXQ4qebZcpsuY+dub4HnYDG2SZhQ=;
 b=DnkeI4xWZlJS+GejMr+lp1x5qkSV6hmS/YLJHaKQOVVfcqARY+oYv0Qiu0AzcU+2O/5HsyLQw
 XYzziwneehMDcUMaZqPCo6H+POKZkLuiI/P1SjZ7uYUTYmavQaPiBqz
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

pcm512x allocates with devm on every stream open. wm8994 gets its
MCLK clocks with devm on the parent MFD device but keeps them in its
own private data, which is freed first on unbind.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

To: Shenghao Ding <shenghao-ding@ti.com>

---
Arina Kharlamova (2):
      ASoC: pcm512x: Keep the no-PLL constraint in the private data
      ASoC: wm8994: Put the MCLK clocks when the codec is unbound

 sound/soc/codecs/pcm512x.c | 13 +++++--------
 sound/soc/codecs/wm8994.c  | 15 +++++++++++++--
 2 files changed, 18 insertions(+), 10 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-lpr-asoc-d83e231bc4a1

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


