Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153112;
	b=zCY3jQ3EYaq0Wod8DZvZDE4hERj6njo4L1h0o9HuqXO8/6UQgaGaj45Dee+enqb6+S8D
	 w60UTshEvsr0VfK1sS2Qrj4v9dpfTDnB0tulxhI+/cwWAdzUe9zgWohWIm8z62M61m4HR
	 5zZ8Un9CWPfIW4imalERWBNEOW4TnE99MYSLWyxLI9FExOzFSMgyhGg2KvQs6UVqXmtNh
	 eqTCRwwuBuEnvc/6QDIR91sndOaMUpu7leBvNw3h/D32ejA5kdwhjkyaDbW1qq9L1G/CZ
	 f3amVFrNi6sBVs07cYS97PmI4wEhyocrynNbVysuaihlcmjnEeAVI+OSimPSC818Spg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153112;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sOitwY4joCBHa28GWOjY3I/u3bDirJeM68cEDhIq4wE=;
	b=zd33WDOD2Aue/jEMiMWgfxSqZeNHqxgAtgQub/NptnrshsEWpOJku4T85LvjI/PVfIoi
	 KSpnRDSAI5G/GxNCm2MKUJrQQRm8FmyVjgxNKHqBW2ky3wazCojM/jt1OdIqJaI7ui/o5
	 FkjwJYpVkRIZgovRRaWeOZ359nmuzcwhaSk5Ly4/vwXOSCUrU8a0ESg8s73u+qA5h/jSJ
	 C6xbghdrmnbRY8bO0A2CyPlWycvpepRrJgfhTXCWFT0tza0WCwnQgmIORFXgaKwWApWzg
	 DRNk6To50rf5tkJazwBk788CYd7v/A9oceDOjqbsLrGKJYc6MrGEEom3uUJA+/+lgOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1Zo62mQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9B1606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1Zo62mQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153111;
	b=084mPb0vPwSLIt/u21bIzEWlazy7TLEix+O3REu3lYuSAup85Rp14QQJnbA3WN8F40KV
	 qqePurV1GjGdgQM5ZExMuQOPo225wzeDC19BRQyo05hO3OuKgIKl9c9ooURPwdSF2gwKC
	 sET79e6+3Fm7+9HGIHVpxReQw1XUwe9XZc/g5br501AeUShdwoVkfOaMFpXiGloNVXcmJ
	 6J/zpqOdTCQZ3aPtNxYWxCAWEnWyqVWa6PTf5wDLZkDsM6AVDbnsMbu2bwfnxeMmGH4YE
	 e047+aFyvpdMDtPA9RfLjJOFlDzLpGfQU+k/uZprQF/xv3TiACnktMzDRRT+sU2b8yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sOitwY4joCBHa28GWOjY3I/u3bDirJeM68cEDhIq4wE=;
	b=MHw0HXry2w/z8auck1NRNoEIBQwiwc+pNa/5v9Cd4Q3pP4qMzXA45gu+pXLQ4S/fpZSd
	 AeMR0OPZwhVe/n5Ly7aBDmw++paGWvFrnIzNqEz/MdR+sxXQfUuw6BPxt+Y8p+xAlk3gs
	 9Jma/lTVcnG0tYyBoMZzDNqdPkX3pjTTfq4radUt22NRL4sXkMhdIpcwiUMD8pu7ebk4j
	 ZhmVEhi9uI4IhIfyERQhGe28dYVJyxOz0uxxlQwC5iYSNsVTWM18rS9XTYGz9ejsH4DVE
	 A7jSEbV4kY4YnyQYt/yvKaT9cc0Oauc0Rpd5cczdCHMbi+1KGdhWfccqKOnDgYl8/eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15F521F00893;
	Tue,  1 Dec 2026 19:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153111;
	bh=sOitwY4joCBHa28GWOjY3I/u3bDirJeM68cEDhIq4wE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z1Zo62mQfNsz6bAXDbuoeLEx0Xx9o7zWStf7Z/ZvFAVCisILyioWazgTeS7iUNTop
	 i9lp2z+Z9HVSFAsGSlXodfcWOLejj3EjVhxxGvOkGk6pgqUNm769hPyLNuvmBYPKM8
	 HzshICl1GzWzz/tIITgvz3Op/8zvfG45D7LQM06Y9OSlaIAAQU3bDOLH/5jajLm7lI
	 kFlj/r5nILHzfcAfe63hJioPnc7EnfvvU6gaRfW4FjRCTpqYVxUUoTg49xsBLuFHWl
	 Jz5YmD3bsm/2yTT6hUDHw9EuF6uCYdfFXtEGobo6MOzRJaWJB8eGNFVEwlecOhIm9i
	 foFctk7rDGswg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D4924F00C;
	Tue,  1 Dec 2026 19:24:58 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:55 +0400
Subject: [PATCH 6/6] ASoC: codecs: aw88399: Free firmware copy on component
 remove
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
Message-Id: <20261201-awinic-reprobe-v1-6-febeb9df7d6a@mbzuai.ac.ae>
References: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
In-Reply-To: <20261201-awinic-reprobe-v1-0-febeb9df7d6a@mbzuai.ac.ae>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>, 
 anish kumar <yesanishhere@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Marco Giunta <marco_giunta@outlook.it>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153096; l=1858;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=/99Lf5ninJkl+DMvuPkeckErr8GN2mnXrpdTu8O3lMs=;
 b=odqFCjN0sgFYCWww9a64gkkiyOGU5NFmznPXzR4mibCceCg5wDNwxNenDC3DOOo/Wb1O3egaZ
 1LKBZrG/Uf5BsF6snyD/MNbdOY0xfe2DuZaf7GIF6bJOKrUyvFgw/pX
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

aw88399_codec_probe() calls aw88399_request_firmware_file(), which
copies the firmware file into a buffer allocated with
devm_kzalloc_flex() on the I2C device. The component probe runs on
every card bind, but the buffer is freed only when the I2C device is
unbound, so each card bind leaves another copy allocated.

The copy has to stay while the component is bound, because the profile
descriptors point into it. The allocation is in the library shared
with the HDA driver, so keep it and release the buffer with
devm_kfree() in aw88399_codec_remove(), after the start work is
cancelled, and when the component probe fails.

Fixes: 8ade6cc7e261 ("ASoC: codecs: Add aw88399 amplifier driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/aw88399.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 28a9803a693f..1050c56497d6 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -728,8 +728,11 @@ static int aw88399_codec_probe(struct snd_soc_component *component)
 	INIT_DELAYED_WORK(&aw88399->start_work, aw88399_startup_work);
 
 	ret = aw88399_request_firmware_file(aw88399, AW88399_ACF_FILE);
-	if (ret)
+	if (ret) {
 		dev_err(aw88399->aw_pa->dev, "%s failed\n", __func__);
+		devm_kfree(aw88399->aw_pa->dev, aw88399->aw_cfg);
+		aw88399->aw_cfg = NULL;
+	}
 
 	return ret;
 }
@@ -739,6 +742,8 @@ static void aw88399_codec_remove(struct snd_soc_component *aw_codec)
 	struct aw88399 *aw88399 = snd_soc_component_get_drvdata(aw_codec);
 
 	cancel_delayed_work_sync(&aw88399->start_work);
+	devm_kfree(aw88399->aw_pa->dev, aw88399->aw_cfg);
+	aw88399->aw_cfg = NULL;
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_aw88399 = {

-- 
Git-157)


