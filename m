Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296377;
	b=YDDxg+X688c3+PD6Q8d0ybslJleJKlv6rsOFnUwaK5uKskD/slSD+OH8OWDExiLGq5eT
	 dh9CUVgAUdZBpSrR7WjWmjGiqmTn5FXuGaTsBKLS1z8wEI0fG0gB4oUp7wiQeZ32yG4hP
	 2QR6lDB9vL4NWEm1DU1ji7On206xzypdv9Qtst1zJEY2fOEV2/q51aq0ComzPskzH1z8X
	 Tp8kl10+FH3LPzO2/eA3L0i2JgVlXgJz0QBqGfVSKc94ZpqJ0s4Qf6chl+zNzNC38SzGL
	 5vbuOB/PDpj+cvPxelZz5Afs2fw90NvJEEw0QRanUKNVShxS0AUWEA2mAjc/61LvhPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296377;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=s/3U1f9VKOJvF3INnZZECSDxFv6Vg+Tzh0of5jIUP9I=;
	b=H7NF7uTRi81N9neW8Ljt58tsrK5e9USTNxc/XDaVZm2MSEFHagOsMmIchoV2pr9Qd+YJ
	 Ev7b/hh1F+rLsDMrpY24LYvWgkyOjOMY0KkLWZp4iNnGtMokbuFZsjTHOxj4WmivuJ6T3
	 dYciJert4P3TqIJa8BIP9pLrZZ1gd9N2S0ukvU8J0XLpvs0ADmJkH5W7OaletNUb0t7/K
	 aBqJY3BbK4mHAImKAzf25tgz8VH3CmxRiz2a4McHH3CbQe1kwo6RALAcawCoJZjg6TkTz
	 WHMpPlQOMAIXiIAHk+7ftIP4R+FOdYbPsUaU8U3xMDk/Wc6sMjNhBAWBCEyUqwx44rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR8MVDDU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EAE606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR8MVDDU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796296376;
	b=aics+o8pDRUo7ucFrom9buXK29V0ZNj139I5PczMbDVXCoUXme/dYlhnFMCEG65YgM3g
	 w3pnyumb3J+M2RUq7SraV71OBGVrcqNe9QUaN7g6wKExOWLexbuASXVabx6nYdd0933VO
	 mmlHLqg7ZDH1THE2k0VqEi9/2W8AmYa1ykXRsTY2zR3ShGQkTiXT1ov6PwQIzxcKDyBac
	 4PSe8yFrL1qvnYFwQEvblChQ3aw6fA2cqNnRFLxulMZDUrUw7ufPPXB+Ah6sNApBf0TWT
	 lqkyfpixdP+kOJN26lrunMaatY/9Vu6NiDNP4APEfYxvcYGA/1cIDkVndm0n9wY2ckw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296376;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=s/3U1f9VKOJvF3INnZZECSDxFv6Vg+Tzh0of5jIUP9I=;
	b=G38V2mD1JguUrninxFc235m8e5gtMGdLpI+uXGez09PscxJpSH5HRJXAt2RrjwGNG1g7
	 8H7lhej9AVpTB6x6RR0tHuWcrNsQmr5/n7Ldhb6Bim7tHL23ZzXVxWfzTmLzA3i6niUdE
	 ea1prrTL4ZDKuuto9ReByhYu1wchPi2RmP2nLN713JbfGA0svsxFIEPCosFegWFA1Qrub
	 LFT45UjeEEXMq2JA+0b0PS3e4FJwCuooSjs9nrBBplA7itVnPzjMmbP9ZzMJo8PE+xjdS
	 5Ft6kT2dn01M4Gj5MJAfmaNV/5G6f1nGB2m9NxYgMfbYxUw26W1HvuJJC94jpxAaiVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 898321F0089A;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296376;
	bh=s/3U1f9VKOJvF3INnZZECSDxFv6Vg+Tzh0of5jIUP9I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WR8MVDDUABqJyXDKPF0UeuLl91l0FZ0AqmeR7w/rFsvVo8AU0iwcqLx0ZmIoVaQLG
	 AQ3iv2kb/4jsfn2H3wMiAaldPXQ6cvXPWe7LylwplGxotWj5IwymS0AsPmL4IDCmVf
	 htfFdA5sIHscICA6AWDK5uuYwbN7wcbNMEDD8QNomKR5QiS49qpCBshPAhcJNDrs1p
	 evHEm3cr+tOmN14G2QZXk/8hMVnEvm4Jaso9krsOmDAVZPEYf5XVSaESi47d47l5Io
	 JomaY2XlTtMxe9emZ0ytrl9i1MF8BHmRESEfV0b0Cd2aQIJK+ZIttVfcXV5Hw/A4eO
	 lwGCd6gjOGKgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13FAD4F8C3;
	Thu,  3 Dec 2026 11:12:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH v2 0/2] ASoC: tas2552: Fix runtime PM and supply
 refcounting
Date: Thu, 03 Dec 2026 15:12:32 +0400
Message-Id: <20261203-tas2552-rpm-v2-0-7292beb88b1f@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2pJ2eERc8R+GRVumMiY80gJRC
 f9uwa3Lk5x77gaBPFOAW7KBp5UDj0MEvCRgOz08SHAbGVBiqVAqMeuARYHCT73IW1W1RsoMVQ5
 xMXly/Dpr9+bHYTFPsvOROIyOwzz693m3qsP7X16VkAKNtlnuKldeXd2bz6I51TbVBM2+71+i/
 DfKuwAAAA==
X-Change-ID: 20261201-tas2552-rpm-4d19db003214
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dinghao Liu <dinghao.liu@zju.edu.cn>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796296374; l=1660;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=M3W+bvrkTgIYDJ4tT+Uyt0IUvpn6EDJ3BLhN/bEamXo=;
 b=UFz7D27ql5ZY8GhrzIw6QcZoM2GQSN89kaKk5hi69kkSFictUkKKyfEBPEcH89Aok1RHbEZvk
 glxRrfQcbyJDGPKxEKpihie0viLnPMFftBc+hIo77sC3CeDH721M/sF
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Two refcounting fixes for tas2552. Patch 1 removes an unmatched runtime
PM put from the I2C probe, which warns about a usage count underflow on
every boot, and disables runtime PM when the probe fails. Patch 2 moves
the supply enable from the component probe to the I2C probe, so that
card rebinds no longer leak supply enables.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

I noticed the problem fixed in patch 2 while reviewing patch 1.

---
Changes in v2:
- Patch 2: enable the supplies in the I2C probe and disable them from a
  devm action instead of in tas2552_component_remove(), which cut the
  power while the device was still runtime active (Sashiko review).
- Link to v1: https://patch.msgid.link/20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae

---
Arina Kharlamova (2):
      ASoC: tas2552: Fix runtime PM usage count underflow in probe
      ASoC: tas2552: Enable the supplies in the I2C probe

 sound/soc/codecs/tas2552.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)
---
base-commit: fc7af56b230b39863ea6727449269057d85c5253
change-id: 20261201-tas2552-rpm-4d19db003214

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


