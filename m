Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.238.178.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741387;
	b=DgAG3M3xXsPW4+K+H/mcf+cVFXSf5BoZ5vMhij3q9T5b9hbAUzRlZYQhF6G4PgVx25Dw
	 6tKgb9OGSwKTuFAjhkKN9m6bFZMv4dgTibQFpIlb0k4h3wKAA3uyncwVht+XdZa+g/c9j
	 VQ8hIqDEbQdELqcP+qRKvljt8I2vs/ZBgJZimKqF7vdytiYut8nlH2pgYkmpmTazKLNbx
	 ZibBSmARaP/ZD7zCX6Z6T05jbh0wMz4zf5aDl/v4yZ5joIqZ/KU4eyMIJQQ0/Ozb4XTXU
	 B5MoseOWGAmBTjZjvZ/Ivw38AzG2+DfBFtV58p/9oRiqZIcUrR6jdVmsvqtjCGjaQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741387;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=WmEzI8DRFTMUknPkqo9WGGF3pCgG/SWgeqF4thQUt1I=;
	b=bc+l234uoP/qtOBegGi0Rgw1zJoh/2aySw1XF2SfLByyI139tjSqQyjXVwF6Au3ENf5P
	 pKqQqkQe32m0hovCymavHKLSWJcDt3i7MWrigRPoanu1cw0JuSnA9dQgmMkpc2vTBZiGZ
	 nrfaHasODyKOL6aSWpYm9/AFWoxaPtffi9AVUAw8JIyNoDsBBLbX/Ejov8P2qwuQ8GO16
	 D1XgY7xrhuZv1/LkuNH3fRRF8/W3MGWYKc2eyppgXqkapcmMqIP/hFQl3YyykZjDPTJ8T
	 yM4yesXJwMNSbpGXYVgQwT/6GRQ67P3kGSy+VW33xjIB8eCXOEMQfohb8AsQ15yNcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.co.uk;
	spf=pass smtp.mailfrom=yahoo.co.uk;
	dkim=pass header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=pPBAsIiL;
	arc=none smtp.remote-ip=77.238.178.97
Received: from sonic312-26.consmr.mail.ir2.yahoo.com (sonic312-26.consmr.mail.ir2.yahoo.com [77.238.178.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C2606A684
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 18:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31C2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=pPBAsIiL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s2048;
 t=1798741384; bh=WmEzI8DRFTMUknPkqo9WGGF3pCgG/SWgeqF4thQUt1I=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=pP
 BAsIiL0aGol/y/z+vjG0yt+KsCz/Ec1D2Iok47d09xg3JX7wa35xO5L9zkxnlqDGuYBOVx56ofC7x
 haj/LnCTm+4AEVDxEJa3lvF3e/QrXsYJE9UH4cR44tpJyz0IE2ypqQnQnIGdM+g31xXnzaGp+YjgL
 0C9+t5x0QLKmPK4iMAJE3R9KTP5LUE6WyE7UyywkcW84M9krRqTVUvhFFgFmvKYPvPu5VBKJGBhnI
 5UJ8pXC4v2eukpauUXUL0t90/rvwRzmXgYnqBawIxu+LJ3gc/OrJ95+3MRhF04i8I6WZbs5+92Iur
 OGMYMVN9uhXhDXFKn+V7T1jOQfzmrB9Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798741384; bh=LkaMAfcjcEhG4fjgrrCIgmEfVfj4upv+6VbYDZAAbgq=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=hORVzhNcKyw3PDzi21arn13916l
 ffMYny6Vsb5r461Zv3IP7BdSVp1qNjtz5zAIbVs7rUW1JUr0loXmpzVf8wgxTgCD9EinBBXJTcCdc
 MxgcOdD1BPY6PbQgyUMhi/ivgGntDzS93mEMBrSIrIQvzDCWwRxiZK7OuZ3J7PwFagPfTISKolMix
 U/ltTyNeurz/kMlc/VgGmg3tx5w//hza+VFK4h7wCi1KqnaYmcboe2BIEuHbQTTMsQkVHGSxTjifI
 +8Q4kDiu3lzNwLLUBaOB1HajcOSWt0hkCb1v0RwvsD/UJXV+HqKXyFlRNjYlj+Np7WgTwsPupxLPQ
 RpH5nww==
X-YMail-OSG: 4dz0PTwVM1k0ugRArxAb68GYG7pTykMToz_bzRfQcolSrQ.hCK94acjqS3xKLll
 W3PLLjjG2KE92JQ78VOvgkebSQzW7.8rPQJycWRX4d1jFWDG3AU4QUqYpmKehbM7u7qtp3p.xXHK
 LlRTx5wIHQnnf8C03BxzJGbykVE4eAxij8ZVGKa9TKJa90OwKNX_M2Di0h.BryC3YUJrJA4v21HK
 sJoy5jvejriZ39vXMJbOVblgowzyB9Y8IS_qa9D8ykKcU_3ModY0v3FnYjvsKGxc_lYbA.5g6N5W
 kyvxyIzadKCcVBt9q6XrIbrAhT7OLgHSsca6jjfRKOTTTM72p7H.nffPeNwypqCTiDDySZ8qL1hk
 4DNvHoh2M.bE1JeDHLKCcBrYDrJjZs0.CU8csJlbfqn_4TtlgwEov4YL8A8UlwcNBnR8zGVHH5TC
 2ll4f141NFidO3Xfs9NqgZBRj9__RFvL0sJwts43n0alEt7oFjjiOgHaZKc.zoOkallm5TjpMelt
 wHpppM27wX48Kc7HJPor63iRkp0R3RyI2G2v_iUpjukte3lrvff6rPJLS8UvX5CudbFeDkBD1NeV
 Kqk1l3HEJJQwePBybzMmIuSBfwN7TeAJ3s3SPAigk3L4Flb5vdB.k61pGGwYMSSGgDw_7je8OJwD
 sMNUFyLeB8i7IGeEDJ0mTHqfPHQkfV9smYMPZLKvfKG8IiVFmBkD_nIvVsstgZBYkIEXY161BV9a
 NNNQcDnKD6gGtfDiehXfdJpG_2a.X.KULrGMEdRT3uiJ.cP.E5MVYmKZ4EZs0OiMTlJysbQbgD5I
 .Pm11a6XWqfWT_8WLy0YH2kBs4hRkInYvMaRXSZrAMK2y90nG_3Y1Ry5tGEDwZ_90ZLmxHuTDL2c
 pGRgWqaj4jn8yQg5kc_AsNrAzA1M5G79W3BLOB2akRS1tg.V2G0tYGw5m8f6so4gDFv28EymJ4eT
 OpXKgfPSt.A6HNHK9oa.um2Ta6LnQBd_Lekm_8AIWjR8VgNLYwff8ndlTVepXAJDiEs29IwccDjj
 BOuxVwTsnMumlSGBip57DfcPjuWvDHbhOs1mmL4oBlWmK7501E4pz6uYFF7f0mlQozNbPqUOR43a
 mLWTu9Yopj5lxO58DY6tiXyOsdZotbCy8ee50Xr_oIDHIZ0rKrFks23TXDgBw8QWZa_dgnt_5BGo
 n49aogrPJ92Vfk4Pbpph7zDaD1I5syUx.4R6rOgUmQXjZ29ey5qzYsHvAikv.nOgUfs2HDdJxb_L
 069xRys1rBbp7Dq_144khtMJLnRuEkn9nXAglMCvgMk_5i0ka_HCAQKWHsQugqtybfh6gfV_n_L8
 xdljwbGZgktxUtQmWIFpgTd92nshtHh3q4eQF5wNs4VNCSTdfzKIzOFztwyPVHfIEAckPEY2wCTl
 mwA5SDeF.CnVdTSaHB84BcYUXdgJ4B3fsTzeZMugtvcjlOezPQxbCCm8jltIf3.iT6o_0TKEjfdf
 UoBMcbepYTCr7lJNs2nKDpVDmVZVgbnYDc0Wkt.dg4mbzCdDw2CiU35isf7le1K2Pdmg1AISHhD2
 s3k60FFtaBnlLsuo.D2xs6dtBr5JnhSf0REEDK1ganrfcv4ZuuRAr5EpWkX7TSlMftBy6Gn8W2M9
 6vk4MxqdfInGJijlU9vxy9BaMdULSu85YyIxS_WQ8wWk_fknX4AUPW0Ny8AeRA48KipKuKuAvNBC
 YD6l3LdYsjU1JHQBPPZpY_a6EjbNg11pqipx0..2w_Qv8iorBXBwrwp0lXLuKIO1FdT0c6CIQB1i
 1yrREN7n0k_2HR54IeKJ3cLiXSxPDbWtR5F4ICfBK9cNvSm8Lgosmp2U8QTvmOWBnF1HanRplw5f
 g2ZHv.K.tpA1FtubCAK7FUbZaNPNhvt5PylCxYmCTzLRKxcoDnspa3kJR.HLTtWQT4gwaP7ZtsWi
 5szQ1tU481_6bKvlZq0crDsvZ97j38vr8FzrX0IjbZ.y9Y2Yh8uKC49aTPZOW1lZw5kQIRoQhQrL
 Aa_mZ0gN5WyZaeus2NB2lfhVgyXCaqOZdpC0Hr3MV.6pSgPxFPbEzPhveVfwhBkUhH0lURbCQYQn
 adw5zwf87bfrbHL602JIP0BFTt1u2Uc68s4nqp8hQ3hf6m4IkX0iqFGyJNqJQCiEXi2QrFFv.zmZ
 te9.THkC1EA5mbnGeanYtdjp9jnEkgTW.7zniLeLOCQYraIpB718JSRcULvNtfhqcgZQZMnYLnoT
 ULfC5vOQs65VPBqtXKNMZbMZYC400yyvb6_dR_LC7Kfao4tlMn1FxHP2fhqTG66l_Yt20Sq0V.yY
 miykGcVuzqh7F7c9D2p2305XAtvnmpe84J6prPtyCRZYR32I-
X-Sonic-MF: <robbie_cox@yahoo.co.uk>
X-Sonic-ID: 54810060-8716-48d5-8ec0-da7e6444bb28
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ir2.yahoo.com with HTTP; Thu, 31 Dec 2026 18:23:04 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b5816951b4515badbb5e72e01af38b52;
          Thu, 31 Dec 2026 18:23:04 +0000 (UTC)
From: Rob Cox <robbie_cox@yahoo.co.uk>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Rob Cox <robbie_cox@yahoo.co.uk>
Subject: [PATCH] ALSA: hda: intel: Make the error for a missing codec driver clearer
Date: Thu, 31 Dec 2026 18:23:01 +0000
Message-ID: <20261231182301.60282-1-robbie_cox@yahoo.co.uk>
X-Mailer: git-send-email 2.50.1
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
References: <20261231182301.60282-1-robbie_cox.ref@yahoo.co.uk>

When no codec driver is enabled for the hardware, the probe ends with:

  snd_hda_intel 0000:00:1b.0: Cannot probe codecs, giving up

That reads like a hardware fault, but the codecs have already been found
by this point. What failed is binding a driver to them. The message that
said so, "Unable to bind the codec", has been debug-only since commit
c0f1886de7e1 ("ALSA: hda: intel: Allow repeatedly probing on codec
configuration errors").

It's easy to hit, as x86_64_defconfig enables SND_HDA_INTEL but none of
the codec drivers.

Say in the final error that no codec driver was bound, and point to the
config options to check.

Tested with 7.4 on an Asus P7P55D (VIA VT1828S) with a GeForce GT 1030.
With no codec drivers enabled, both devices now print the new message.
With the VIA and HDMI drivers enabled, both sound cards are found.

An AI assistant (Claude) found the cause and wrote the change and this
text. I ran the tests on my own hardware.

Signed-off-by: Rob Cox <robbie_cox@yahoo.co.uk>
---
The test kernels also had my pending RTL8211B network fix, which this
machine needs to get online. It doesn't touch any sound code.

 sound/hda/controllers/intel.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 1f754f04e..adc70e069 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2429,7 +2429,8 @@ static int azx_probe_continue(struct azx *chip, bool free_on_error)
 						      msecs_to_jiffies(1000));
 				return 0; /* keep things up */
 			}
-			dev_err(chip->card->dev, "Cannot probe codecs, giving up\n");
+			dev_err(chip->card->dev,
+				"No codec driver bound, giving up (check CONFIG_SND_HDA_CODEC_*)\n");
 			goto out_free;
 		}
 	}

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.43.0

