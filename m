Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153137;
	b=nZhkqawXLmWK6uFV+7HCBmpXzZnpYPLu1uGIxYiPIJ+t6y9F0uNJaa/imju+akthvPN5
	 lUy68De8NxyS7fIh8GXWaypIOfjwpl4TOshBjF8TxA/EGk8kyp5kkDWVaTeo+6JD4qeCI
	 Q2UxlT/i+Uh2EwrTyTVNF/OcFM/glCiZmmNY83JKB50ar63fLssCovZNKXZB9RIrvuPX7
	 ShF6F3mcY/GBFMJ6z+Bbmqm5i3xVYYi8BzR1yhn1UICffQuUe7aSo5Wrj++LQzAMTJcls
	 Mf1/IrmwNafCCjSCE/7ZIc4ySgylMltkTPHhv0z1uHWTTtl7k3nYMIW/S0NY4Ynnmig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kp1MTjqxkpyN8jXz+4tI7zX/DxmrRJmT/6sHLD8S8rc=;
	b=DWZj+/iK7v1AqxgmQ4Rb4wMf+YIs+V3UKHhnnLp3bhx9bKHu6rzHnsv8y99Au/gMt8h1
	 S4wLuMZhBXkj3GRal+GETnqIyvdyio3BZ8hv76PhoY99Nl/pkivQfwlZOYTeuMhsBcpSX
	 AtFD9viqTC7bYEVeJK1sNdK6DNKGm3Mf3VI1a08g8rNgMjhzmLh3LtpLvKFxoZT9oNbs9
	 OkM2OGUJfmxPVx+7KplU6Wl2gx9//tz5TvbV+zqjkSjRadsuGrEuHxS2GxxjBqQeqFTEM
	 9rOY5Fhr36Vkvm7McY/uOLR+A/9OC92JDADWzHy6iLMQbU7d70wkvF0EnBsmk1XnPIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaKJzel2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5357606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaKJzel2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153137;
	b=f/Y3iGW2MUu8lyACQYbkAnGJ4KAB72z5dF6c99o0LO59HMK0JEDiq5BvlsLcoMANomkQ
	 spp9CnH1Mlm4OQsjn7BvKxsH312lHKRMfZ4BDvN7jBMdm0jbhpRD2NplLl/1Pxvk2i4u2
	 lSibJAzjiCQpyNYn8ivB6TDHTS3hI2v1C6iJcC65q3dOzSZkq+JzRoQNYhxO+XllSshz7
	 HE8A+oiILeALgBbCByzIEpqg9/yx0BY/4VndbgMoz9EHzLPBV6UqQobMWCIHFCmdGzrC8
	 xWqr+27Cjxa2iEDLWEDvT2CcB5wUYnpDUfZcn7S55OWYmwvcJwm76BTe779VyTm+Xkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kp1MTjqxkpyN8jXz+4tI7zX/DxmrRJmT/6sHLD8S8rc=;
	b=HLhWmMxXMTBKRWz2u8Xxh2vdKyDEWCy+THyvacMCVZAEef4uMfjVAw0HWIB5MAU2BERE
	 vbWbjS2BhMHWIDu20Ba0aUn5NT6PAYdtBJDmPeROe4wo7UMjXTSDcWmK5CbBlxdmNqhSW
	 4xLeju79wz+yhVpjJkWDGygf3SBPeG0uHjVOp4yPJj1DmgMXRCoowapvgWKANYGHhr0Pr
	 9TyV/EcW23aTCIlbcF2C5zLnmFJZpqoizQeBNcJajVLobueXHCgQE7446Cu1ngOhGLW2v
	 7B9wWDFSShn4YgMR4Zec0TXmM2kGx2H2ctxoYiewvI+YlhSoI1b71oqce/+GQDshHCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB4B01F0089F;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153137;
	bh=kp1MTjqxkpyN8jXz+4tI7zX/DxmrRJmT/6sHLD8S8rc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gaKJzel28le9q54/ETz83m4usfoS0c1RV3WO5eGU36ahkXhtYy6XOD5mxBTCbZa02
	 nbjDI5zUTycBX3+GnXmv76Abp79i/Jyy1f6VRYu59Nx25XBG5ylow89a2i05K2uHen
	 Gj8ehARXfxxdC9boAMWBwPFNvQiuBv28HGNya9xliM9PNbGHNnzVeQYwPFOS3ncZVg
	 WABqrLmaqi3IJqsFkq5nTwMkE6lblLMJFuClmAiKM/kHVvQzMt8fJfTNrD03WXDMKw
	 4r4ihfuav1xaTG7A/RemOJCx3r+gBOmrdv0ERNSnk+SMGAftkHDVxfqByt+qdO/JVv
	 ScLEjBhbyVB4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CA094F004;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:25:23 +0400
Subject: [PATCH v3 2/2] ASoC: wm8994: free the Mic 2 short IRQ on component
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
Message-Id: <20261201-s2p-v07-v3-2-c6f80695b6dc@mbzuai.ac.ae>
References: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153125; l=1190;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=0WI+OEcOTVd8gZEBnjB4Vczain+1yip1LIbRqSUNWcQ=;
 b=9MJP5h2xc3fPLD4j+4RAN04JtFfAZ7BmjILkiNquA67EwQTp+BA21WJueG23GioHmw0JG8FSH
 0ULIzGqicgcAzuA8tDM8TeDd022V1/IAhiL2DyRHX73bYO2PUVvhiBy
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

On WM8994, wm8994_component_probe() requests the MIC2_SHRT interrupt,
but wm8994_component_remove() does not free it. The handler stays
registered with the driver data as its cookie. A later probe of the
component cannot request the interrupt again, and if the codec driver
is unbound the handler can run with freed driver data.

Free it in remove() like the other microphone interrupts.

Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wm8994.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 20b78dc56fca..6fc42ceeace3 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4654,6 +4654,8 @@ static void wm8994_component_remove(struct snd_soc_component *component)
 		else
 			wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
 					wm8994);
+		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC2_SHRT,
+				wm8994);
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC2_DET,
 				wm8994);
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_SHRT,

-- 
Git-157)


