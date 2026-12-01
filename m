Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153107;
	b=r8OycE7y0XVQPpfyE58RQ5vitWGCMp/9jSH2MeJ5JulIMqJuBeqaWRI1G0dBKL/kFs1y
	 7UyFiJZfRDrljKd1GO9/HaoU4ewd/ljTfr5IEFnXgUyVn8V7Ir9bRppWM33fM7qX8F3Kp
	 f8gPPktSW5i8Mvlr/rbo/SYSYlEyDHlW6IoA2pkETFaDBaB/Ee7SRD+tUle8+6X3XRejc
	 1z0DZWyNsEYvrSMsAZwRJ11RqJ9NWk4X3L7mtL3fOb8D82cjHetjReMFBItuhkMbfTTB0
	 m8Pi5F8J4dqOWbekwAvLbrZmgYmaVls7BuedrD+mYUuO3uvgqnvEIk6PBeaZynOiYtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153107;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xdGU6H5RP7LdtNc9Bhv9wDhXiVBqXoTjKGlCNg6OqFg=;
	b=R1+UJfaR4JaLNlE88OjgsBPhP08xezdVoImZ1BvbqR85fc0rpTz/3ZpGjp3HOc/bV3pc
	 by3wU3/dmn8C3Y/N6WGTTF1Ghpzib9sGS2VQO+4LmnBsQv0n/VD9vCdqjPBFibKysfvLQ
	 Xg8wD7NNq+qmrF+AU1uzeNpCb3YnKSCQnIIBWHlb5ImfJi3X/ATaOSCxB63cHah5dfFD+
	 yVbNkWObIsHRLjeTMiC7pvGvss1tNe9wRNc+FNSIK0La8EPs+FQo1Gf1LU9bP9imLN+b4
	 1hegkCbHF1edUhNkyQJ60PgB3GjPb+LZFGHALq53Tiq3j8ALRo+yU/AzlJEyKHvBs1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CL4euJX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC39606A322
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CL4euJX0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153107;
	b=k1b5jXcyRi7vRw6CJ7dNpbSHSPPvZfMvvIbvATeTtBV4pBYnlLVK3jvOsb/rzktdLquI
	 dxgy51N52vZI7a7L9KhMShfqwWNt1deErkuGJ0kM16kZMv87j6PuBwK3g4Fj0/CDDd7dD
	 dYFX74M2q9/xR/QIZ8sl1n1CoNGGDrXRoxqzD2qNds37x5CcTz6CIkuCG9MX8RpqJDE6x
	 KKwJlPkThtd3lJakPEdSfiGROTDL2bLEgzXn/8ZgxDS5M78HlcS4r50gHTZXFtaail6aD
	 WsmYi+73ssGoND2ypgt/jgGsLyuOPBgziM69I/n46j7mkHjvd4bk7kaemN1tEUuBW+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153107;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xdGU6H5RP7LdtNc9Bhv9wDhXiVBqXoTjKGlCNg6OqFg=;
	b=Y2CdUOhCH5fgQ5mfiVGqNIn5h1q4kEujRLVTgfYd7FeDyOAAkYOmeb+ZqERcWhzadxKq
	 hKUCSpitLNCKSdwTPgbP3f2jZ5xK4CLEhJgiXtBa1QrRgQOvYToScwE3wBtjjpEzACHZo
	 IVOPAi/9X4Fd934s7rMIAVXJVOaCDUNybJgQhx3Rzn6ZPs0IsCPWM35pKxJqnBoISVa+b
	 wntl9ENgDQnJPtTP8dm/89KfaaUkKLSExCM6kExOSoTcLoOqlbJYcZkPXgytXmDApni6U
	 X9JLCh+601DhQb2VZTTQNq3JbWlXj1m5I0MLf1ZL45LFfIczoKvwrDnW/9a7pDliT3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C37771F00898;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153107;
	bh=xdGU6H5RP7LdtNc9Bhv9wDhXiVBqXoTjKGlCNg6OqFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CL4euJX0MWRrZCtN2daced2HvRYj8puE11isrhiz9VY3ONNXT0bKMHh5uumI8u/Gq
	 1ADvQeFxSQZvCCfuKVYUng8dN41nD4W4yu4JWfM0XAiiScyTjcmGmiZdOwiPpA79qT
	 DPqkT9ofiyjk+7DscB/Vr42GoKfJHEXFlCBacw8yu23EdLpaYdOqL34R6KEgG2SiBw
	 AIgM0ZayBNxUcEaRLGLxc44HYlGD2E927dDt4KjPc314Hk3I6+glQFnaIu0Op92PG7
	 Kg+rkAHt/cEXxJaTiyv+XLrkhsaBhbJDkmJJONi/6DoeTNC0+B5GHn/wPHfDJNZsOm
	 Kc0Vz2hOTTLMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 551DE4EFFA;
	Tue,  1 Dec 2026 19:24:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:50 +0400
Subject: [PATCH 1/6] ASoC: codecs: aw88395_lib: Reset the profile info on
 each load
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
Message-Id: <20261201-awinic-reprobe-v1-1-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153095; l=2110;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=3lyS+6kec0QRVzyHm02d+/C2aR963bYfKEth8kFmvyA=;
 b=YEc/aJbTiXM6DUGHPwgVlkwO7IaAy+e5ljOuy0tTKRDz+V95WhAUSM8C2KscbemDYxySdN5jy
 N9hBqZTn+rIAJs5J2876RakgCh37ydeZaiqfCRN2v9q0TSt2eXwyC2B
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw87390, aw88081, aw88166, aw88261 and aw88399 call
aw88395_dev_cfg_load() from their component probe, which runs again on
every card bind. The parsers add the profiles they find to
prof_info.count, but nothing sets the count back to 0 after the I2C
probe. On the second load the count is twice the number of profiles
and only the first half of the new prof_desc array is filled.

The profile control then lists the extra entries. With a v1 file their
names are NULL, so reading the control info dereferences a NULL
pointer. With a v0 file they have no register data, and after one of
them is selected the amplifier fails to start. The prof_desc and
prof_name_list arrays of the earlier load also stay allocated until
the I2C device goes away.

Free the arrays of an earlier load and reset the count at the start of
aw88395_dev_cfg_load(). For a v0 file prof_name_list points to the
static profile_name table, which is not freed.

Fixes: 028a2ae25691 ("ASoC: codecs: Add aw88261 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw88395/aw88395_lib.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/codecs/aw88395/aw88395_lib.c b/sound/soc/codecs/aw88395/aw88395_lib.c
index 7d0cbd3574f1..e25d75030bb1 100644
--- a/sound/soc/codecs/aw88395/aw88395_lib.c
+++ b/sound/soc/codecs/aw88395/aw88395_lib.c
@@ -988,9 +988,18 @@ static int aw_dev_load_cfg_by_hdr_v1(struct aw_device *aw_dev,
 
 int aw88395_dev_cfg_load(struct aw_device *aw_dev, struct aw_container *aw_cfg)
 {
+	struct aw_prof_info *prof_info = &aw_dev->prof_info;
 	struct aw_cfg_hdr *cfg_hdr;
 	int ret;
 
+	/* Drop the result of an earlier load, the parsers start from zero */
+	devm_kfree(aw_dev->dev, prof_info->prof_desc);
+	prof_info->prof_desc = NULL;
+	if (prof_info->prof_name_list != profile_name)
+		devm_kfree(aw_dev->dev, prof_info->prof_name_list);
+	prof_info->prof_name_list = NULL;
+	prof_info->count = 0;
+
 	cfg_hdr = (struct aw_cfg_hdr *)aw_cfg->data;
 
 	switch (cfg_hdr->hdr_version) {

-- 
Git-157)


