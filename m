Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152978;
	b=NAGqpa80NRPYQ5mAdnlPsG9aIZG+4ZTpR3WF3eLFF2cjU+SdjYlwBddlo9FlntgflcZD
	 R+FAUVajoKXf4TZ46pFqJzPmylnLEfmzyGfygaW0M7VqTqIe7XnYC+aki8G3DdmrgmWSH
	 IBNgB4AqCfME7jy9qz6mTGLybIoSvh4LdVMPCutRLPd5z3/Bw44vWtulYwGDuOX7YSQ1w
	 1uhOuF482W+U2+8RA5ESDrwC+yE39fV6TleV1DFVE1uWd59fk4bbfYyeTp1JuTvfe97QA
	 uD08MMWJi9brXXbYniHHy5v/FkgQuCgKPsuNVvXPgNsi6Z6ZWbppYqu/GxW7IH3i9Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152978;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=n/l3wtk1YwKfveuoF8uOl5xeghU1CGFM6ll4TH7D+Yg=;
	b=PtyWxw21PIoGYtTeEVLRR0LmVwxrzi7asPbYV/2lgMSmMibDnq7f9o1uYvZHmHZ8mmZM
	 6ZVPkK3Z2m45QeJzaTiDkXhB5APB+Tjmcgs5hw4Hopx5NVt/LFwQA+/cFZGhlO3r2cm/n
	 w+YvINkDXPs3jBVSMk0vC+riyidfJBFYzt4I6B93R/k9y/0a7AtbXugSnMU0YnLYhzjSA
	 TIljtIj02DVhtEMg3MiJ3v50Ey6b9QaX2wGcJttU2i85Q+1mpHTZ5jQOfV4hoNvAXBph6
	 eiRI4RvO4Rq+UsUa/FqnekYhZjTJnMnuaTXbM9Q9XE5yVMVOvIGy/UpLqypDb7Sa11w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuFh61i5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9260606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuFh61i5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152978;
	b=LDL+YNXrMRlOr5IacuMfEAZahtupLMkynrZPUkgc9jZNErykGVuY+W0mXYZHxFh2+IzP
	 CZochYa+xeufgfGA+fBEIGg7sEFbPUdYsFc8ql8bbPHBhXxOWxzwbTn+Jmxn3L7nwEtcY
	 2kkVMh3EIeqHBGcYf/afySkdXa037pFUqdnMAIuYeTStPxfwAhWl5n/UjQz0tYDkPJGvc
	 uDc/mIxUA0XNYKgtv6Laz53CUed4A26mmQFQM9dWoa2UVvG72XKUYjTU/HBZOGCSkapmV
	 VRPbW9u2NzEpBKObVmC96KNzb1jxcLPB9XpyT9RLrdmkUKSQoplEkQKQVVGl5Kq/1Lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152978;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=n/l3wtk1YwKfveuoF8uOl5xeghU1CGFM6ll4TH7D+Yg=;
	b=pVOWkMGsYzDhqluzmnAJHQ+7DzU2MNCgT0A30+o65sxqJx7PpRGBT1mraZNxrIFUHNEs
	 /JTvQ6k4Jad1vYArN34I8eGhhPHf0BxPyXlNwIgLz5ScRDdOC1AvRhIoyayfftGDK4tQj
	 dBOGddzSh7dPi826v4zbdJTcGshhvp1pWXE5FoYWiTRd1ol5OhiZWbKAWsW/eZ+YLn9ZD
	 aqUytMGrry6iCGDKrANBGHRuNNQhmljwYAN3j7thgFGRruYTDX+mYsWDOlOtViXUTaDqo
	 3QSgFoIlnb/1SCqIzI4On5MlzhZDyaKd4+1kxe2cAKb6KClT+VEe3ZEGwhM0fUtmsHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CF621F00893;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152978;
	bh=n/l3wtk1YwKfveuoF8uOl5xeghU1CGFM6ll4TH7D+Yg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HuFh61i5TaueNU9ZrwqFY5QWlXrR8SZbhg7kszNMhOWTu3xd39wWWl04copeXGIFz
	 Ar9ZvLFKMqw1Yo8Q+GWMR1ZuhHKyaW1zlwaPgcvgM7exQW0Yy0iIlNF6MFycRo01Zh
	 e1BBDEwPTDaE6BKxuyqelXMn1cExSZ/i5v1rLM7DtFjTieOjw/hfSeBNGDr+z9FPHf
	 E+OZb+TqdjKg632Ya1Xl5CQ4AeFicGK8Tzkc7WNGkpY9pez680xnvJHT2JJ5+H9D10
	 Ar45BBuELa5fAg8Y4nRCNHmNqQaWc1nKtOKMKBo1EdmrRYl+TUEvjDKWN0oOv+u6ca
	 MSQFl/RId5ndw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEDAA4EFCC;
	Tue,  1 Dec 2026 19:22:54 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/3] ASoC: codecs: Everest: fix clock and supply balance
Date: Tue, 01 Dec 2026 23:22:50 +0400
Message-Id: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IhhKKVxEXSTppx0UiGZWCe
 PemunyL/w9QrsIKQ3dA5V1USm6wfQfx4/ObUV7NQIacJWNRaUGvJSIrOu9SfCQKJjyhFUvlJN/
 rNk63dQszx/W/gPP8AbAmNS5vAAAA
X-Change-ID: 20261201-s2p-asoc-es-6a6fc4f2b0b8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, Zhang Yi <zhangyi@everest-semi.com>, 
 David Yang <yangxiaohua@everest-semi.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152973; l=1273;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=l1NWXWE4XExLzSJPx2fShC3JvBC0zTQ9oy9CrBGdxCY=;
 b=ZpwN5iIL1DpVLVTnFgBjEZ7ilGJK0YJz9t27jBbbKo5O7O/qy9ptn/pbtVHRfb0uDQVsPhAbj
 11l1wtpQJ/UBn5Lr7+JfKL7zMwB23m5BFNpzEphIMzCQSqVY3FNjL54
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Fixes for unbalanced clock and supply handling in the es8323,
es8375 and es8326 drivers. The es8326 patch is last because it
changes when mclk is on; the first two do not depend on it.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (3):
      ASoC: codecs: es8323: Remove mclk calls from es8323_set_bias_level
      ASoC: codecs: es8375: Disable core supplies on unbind
      ASoC: codecs: ES8326: Keep mclk enabled while the device is bound

 sound/soc/codecs/es8323.c |  8 --------
 sound/soc/codecs/es8326.c | 14 +-------------
 sound/soc/codecs/es8375.c | 13 +++++++++++++
 3 files changed, 14 insertions(+), 21 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-asoc-es-6a6fc4f2b0b8

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


