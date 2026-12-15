Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378801;
	b=vCGCpvHMboscd0nfAVc9X359j/6Wu9zM+5jDR6o47+6UDbWMZ5hZzaMiPBZQEMErpK7r
	 QVco1J7ZFs4wgnwgvQOhJLqm3CXhkJ8e2iImrEki9stdZwyDag+9MnIUCOcZHkhJPrLod
	 zg+uPHFk41//hZnI/LG/VLwKXo434OVz3zw3IDBMeG7hm4ERErvbdC8IP+nq04V+20wKN
	 7iU2BHxmVfWKkssvtEigKR8zK1m6X1TXc31jcEvIFuMR8EtPvdLBDxW3NVRpnbJXPLdN7
	 XJkSRrmCtEyXY5EMHIpShQuW39zSISmQE3A7TGKa+3Pl2OpCFyJJJBep/Xhbp+W6kFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=78FJxuCCdaw9/z0zBNyn0VgXFxcENctQMjbHLLu3LRg=;
	b=ZOKloKwsuXhUQ/+GLgphKipJ+Ah9ZNnwxOCvUwht1E9E8t4cdSaDD/0mcwjxvhzHpu0H
	 ejBrvRoeLffl2dwEIghUcHhz9l6kWvVV3xjJnVKY+9uw8KVyYb4fvLjzrWASFUZqe/YtI
	 6b3mp3VFKuYo+a7SEaMmUGhVJF9klnnUKbEXqy7+yBA+58fGUW7n6nCBWw28A2PY6z1ey
	 CvnYpUPy/HKizvNDpV84ahLLWPpgGZuC49h6BebbK0gVhXZjCj+UiaRqnQwPzYsQ43/h5
	 t8aQQ/abkb5MyLR7jD19NFd76yAb2pMYdRgkYdE8HVlCJkYsqEIIieFJzKbhnFthadg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS+DfJJj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBA8606A321
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS+DfJJj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797378801;
	b=m54v0ZnEhREgtkItiXC+bH3EabNhCoEmULqcd7f7FuwC4PQ//k9uDkXh9/aPKrxgOh/c
	 gkX7iMwTh7esKeodunER/iZWp2HxmjJkjboz0yzQf0E/MJM2gh6iDNM1P5LFx+V+plZ51
	 I7DkUzHdkYRnXFtomsVuCphCZtEzjTJD8l2wlum8ERBidSMRwClE2r2ClrcxQAkdZH0PK
	 uzO4rZ8+v5pkrJyprpsBmiRemDZdn/A5kis96pNyx+Za4EP2hzHW4IxYya0zvrvvsrU4h
	 s6ytABARA0STdYuBd5njaWDDDibsoC2f0uxd8VqwDfFaUnmKa3DGIhwnSiyAQ3vBgKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=78FJxuCCdaw9/z0zBNyn0VgXFxcENctQMjbHLLu3LRg=;
	b=P9psBClcpB6bFCr3bhMKd72L4SWp71Gtas9rDJav7If4oEV1a44pYVsXFOYeAG5DOaEX
	 onGBCR/DGerj9grdgNPtF/FWpEjf74RCq5JT22Tf+KMve7Uan/8lKxcsb47lfWbpH0Tom
	 Mu5IHaZWZjpm3N9RFbUWafGJMMiuIo5xgyhvKOIGlrmRf01I4d3igAb0m3WkXz9iu9omZ
	 wzcBdSYB7UOwMGMXK9E3iQmJpv2Z61v60bdE5sNem1Wbu8xr0WGwkAGMmFxbOnM8vdgxb
	 1DRP1Hdjn1Gr5gZ4X5wxPo42xtrRUeXLk25zy5W7V1+kmpSm1+V+Da5pz+laLyQLGgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1BFD1F01564;
	Tue, 15 Dec 2026 23:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378801;
	bh=78FJxuCCdaw9/z0zBNyn0VgXFxcENctQMjbHLLu3LRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CS+DfJJjD0xPCjzuxOPhpGoOUblQfXg6y0TrHQPEgidkUqJ2nUqfISzNyWBtPeDdD
	 QymCnPP6mD5kzEih1sLaBRRQw3u/iuo6AG/T+jqKje55hlazxaJO3wXQqazxuFQhT5
	 IgzU9/u3tUISOAQRhdT99mrEt9FLagpIUlO8WgtRU1Nz19HNK7HPBflgsOJpZ/QeI2
	 WQ4015Symi8vuWr/hN0ZTAGBhlHHqp+RuDpNMC7j21Dr8qSTYLom1QdFp1rBttBARn
	 7+fBdfMUcqAmTGuBxaBHO64HRu63MlpxYCS9W5XqNkIn2A/lmKBwYYM02gs2soEhQE
	 0yE5xwO6ZCJoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 633FA543E5;
	Tue, 15 Dec 2026 23:53:20 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 15 Dec 2026 17:53:20 -0600
Subject: [PATCH 1/3] ASoC: rt5682s: Use the I2S1 data length value for
 8-bit on AIF1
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
Message-Id: <20261215-kbug-l2500-v1-1-462996521f68@illinois.edu>
References: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
In-Reply-To: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Oder Chiou <oder_chiou@realtek.com>, 
 Derek Fang <derek.fang@realtek.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797378799; l=974;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=hSE6gZd5MuPdl6B6r512yz8jZeVuM6X+jgBz9rgmVbw=;
 b=G89WJ58AhLplQ8hKoS2qkmiMffcgYtjOBRZKmZ50P8DmjKVIdmCfX8Eq9rzLwrfmxak/0H3y/
 WHkjX683zDXBquET00EZ2+y9SIWxasKEuJitjoZcgW8ob5g+ARINgs2
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rt5682s_hw_params() sets the I2S1 data length field for 8-bit samples
with RT5682S_I2S2_DL_8, which is 0x0 and means 16-bit in that field.
An S8 stream on AIF1 is therefore configured with a 16-bit data
length. Use RT5682S_I2S1_DL_8, as the other widths do.

Found by a static analysis tool.

Fixes: bdd229ab26be ("ASoC: rt5682s: Add driver for ALC5682I-VS codec")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 sound/soc/codecs/rt5682s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index f72c5ea7225a..0319a25985c6 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -2089,7 +2089,7 @@ static int rt5682s_hw_params(struct snd_pcm_substream *substream,
 		len_2 |= RT5682S_I2S2_DL_24;
 		break;
 	case 8:
-		len_1 |= RT5682S_I2S2_DL_8;
+		len_1 |= RT5682S_I2S1_DL_8;
 		len_2 |= RT5682S_I2S2_DL_8;
 		break;
 	default:

-- 
2.56.1


