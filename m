Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153064;
	b=YLT/j+8luKDDt8qVtVcvFw6BiNfIYLiAMZmtdQFtiDSPv7JZleF1HNUUcgMfUKi0orBp
	 bClze5pc/m+ZisIiAWjzwD4OcKGD0SkFV1Ks3HJcbFVSy1pV2aJTtCQ0Wkn/FhRCUyXfy
	 9eGSGDqpRLEuz3NtGIvRRcOocZYD1maDXJvyb9CCHYjGuYGgdWzmKNjz9SO05Jmxhr31E
	 /bnwR7Qy9brGutC4nyPJ+rTh6t0Tf3pyT1+QUGLj4U4cErewGqp//fbhjPhS+XWAz7n5t
	 ChKCsa+NkDWGXijzRJIXG9Ui3+Ytyt9ZA/SCEwb1XPaaNMs2jND/CB1Banj/2kdotRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153064;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3QsAnATkn1Dt+vNCXvl5lnwkifT2Adz5OSdhzNsXNEk=;
	b=TuWyJGLPkLtuKKi2KSnInfoQAEWXu5i+Yb97gAyaanmxXQ/SnrOQ7CCSPh6c1WL8KxhD
	 kdyZPzw74UPezt4w/KaYFmciDQND2lQucbm3PSi+dl+Yy7h3jedbYNF4DamXrF2TsbYvs
	 diT9NXIcbf4SHWwFYsHFDfmJL8ETaUw2fKFRaReoseihPK6achLHJM6Vs8Mn4y5BqA1SS
	 /YBJuuE9OFyHJMpBuGMx8cnCUSE0SNhlmjYENUEND4IxltYmSUyGnld2tSpnmma3uGeuf
	 cVGitPK9dq0Ux2WrMulrqbCfMPlV4M4GWU8WlyHlb2vRtgCre1rdJAqnvJ7I++Num6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfO0yLyM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AC5606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfO0yLyM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153064;
	b=EsFg9tAd2dl8OUhHWvjhoPqUdk1wEkHvQ9ic1t7uv4/btZvR42Jbk7r7Y972LehxMb0h
	 uxy1IDs4qs7KJYP4kFKUn/YkrBalmGep5dnr/JDE7RSqyV+y5LIvhjB38iWNkJ9BAhfS8
	 8PQdIJnZ2zagcL7kz5Rq+q9icU1EQEuy9k5XGJ1E2mqExTUjifIAYWIfIKzFva1ngBe9m
	 HXFmm1Xxeh2WWTZM+QtITYcsfcId2glvtO337IC+vE+1mCPl/7F49tR0CO6IIccjW5W2c
	 /3J+tCPbKa+4IpJsq9ZJ9L+MYks6XVNq7wUhFzYOeFRcbJIloBMSpvn10ssB0xD7V3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153064;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3QsAnATkn1Dt+vNCXvl5lnwkifT2Adz5OSdhzNsXNEk=;
	b=lx6kJlNmEl92jKd/5URa9FBnMoXzY8TixJl0IarE8qJOAzX8G7whlJjqvtvSvI1r5d98
	 /uiHZHNvLTrlHpQNf8CwRUiScqNsvSh0b/hwuLV+/LZv3uRqNPw8+kQzGs/+TlroJloEp
	 x0YAZOjhmejd0OuwdpbC7ry6O4/u9QW7s0L2MWa9veefK2R4IhELeK+lASBAzfYs3EYyL
	 n1DHAsmgsVl8jdYgewwp+ugPO1kALJ1H190CxjRKfsF831nvGAN/DWrl0b0JOOudhFMZh
	 7g66OTesdrHi35xUELs9H0Us+DoosZKpeyyJh3c27VDzZkuzXS4Sk0Pd6X3rko1nhfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 594B81F0092A;
	Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153064;
	bh=3QsAnATkn1Dt+vNCXvl5lnwkifT2Adz5OSdhzNsXNEk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LfO0yLyMh0QPBogZiQXDo47o/5HVvIX/gYMP7C5NMzSd87idxLW+I5WKdEbMZIOXe
	 RYkA6eXn1oybW14b+vmVzb4RKSB8ZUHx2q8Cp73jRjzfmrMVRXIMncmtW0O9YLW3+p
	 u+Uaz8P86OG+OB6oot8xfu5rNCf1JacJoMMnXkkcQ89cuAb7jLl2qWwmKnqpKAAEYY
	 R5gorWdiXIgxLbDD1fjYbzBLsk7Uf/C6Td91f8WKIrwQKEGDcQnnMCuHEk2aqqDdr/
	 60zpdi37dTzw6jxcPmNskoLogOmS3kZhEQh6hWeWSqKbpZCz2zHjtv2ap4YouoPc0g
	 mJGf+0Teuer9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D69274EFBE;
	Tue,  1 Dec 2026 19:24:11 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] ASoC: tas2552: Fix runtime PM and supply refcounting
Date: Tue, 01 Dec 2026 23:24:05 +0400
Message-Id: <20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqFMAxA0a1Ixhaa+AHdijhQGzWCHxrfQxD3b
 tXhGdx7grIXViijEzz/RWVdAjCOoBubZWAjLhjIUo5k0eyNUpaR8dtsUoeFa61NCFMIxea5l+O
 9VfVn/bUTd/uzgOu6AbpC6fdvAAAA
X-Change-ID: 20261201-tas2552-rpm-4d19db003214
To: Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dinghao Liu <dinghao.liu@zju.edu.cn>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153050; l=1313;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=WS9jjyTP2yYxo2rNPYoxVcuOCw2DdIeC4I3MxHN6d+Y=;
 b=Wrc6de/gU9wV10IiIrKYpyvcfgGFdUa3ISRIC6gMA/3bQ9yqvFztJxCu8df43+9yOME9oqdW7
 H7fSXn2NChoDcI0xP8/drVemXilOhvlFxb/QAbwaPYC76ihFsv2G1QC
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Two refcounting fixes for tas2552. Patch 1 removes an unmatched runtime
PM put from the I2C probe, which warns about a usage count underflow on
every boot, and disables runtime PM when the probe fails. Patch 2
disables the supplies when the component is removed.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

I noticed the problem fixed in patch 2 while reviewing patch 1.

To: Shenghao Ding <shenghao-ding@ti.com>

To: Kevin Lu <kevin-lu@ti.com>

---
Arina Kharlamova (2):
      ASoC: tas2552: Fix runtime PM usage count underflow in probe
      ASoC: tas2552: Disable supplies on component remove

 sound/soc/codecs/tas2552.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-tas2552-rpm-4d19db003214

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


