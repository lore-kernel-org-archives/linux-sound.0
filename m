Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468886;
	b=rF+i/JEAUPr2rXvjIimNeY87e0VzhE5hfg4bV3wa5obP11y1+zI4tYgY/e2J0mBtFTIa
	 7ctgF0y54rHwpvGwWMgsBWVZoXIBzWPTkcS8udodX7g8znAfLl/QGUtcbb7z/2E7QI8Ma
	 bHa2f+iVpdgjg8oiiE86lGiEdiI1TVop4KLBztw+mhoqwe7znMqWm8V4CGWSxtnQnZzSN
	 /O5plpCqr7HWJRI/TB4S2nbZ68M818DdkiJACtpdOr0ghf7BwrtzDbhPP7gwxGveQMLDB
	 /4VcI251HejkHko2595VcVAsgy3AAA0ESxbOpP67jUqJDL9eqf7KCkPV2b2nf3NmXpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uAnnH0pLAVbiAAg9Mlqr9ugrm4bRoipdSMkD6FovV4w=;
	b=u6f15oX88Ff6cBa26TYYg18D3/P5TzddfrJJ7VF4mGsjsMdmcaWe+E+YBKWD7i4arR1A
	 VVgpNnBWJVoRpwxPf8th9+8FCw4tf11zwxk3b6EWX8yGkf8F6KDE768hxmNWxzNm8RIIf
	 32g2joUnkSJ2zGSGi9m7QeptU2QDW1L5tI+Yhi9rOfvZ8y0XfkK1NyqFSMQOZHsU6uE+E
	 ZUOssvOLFN3f0Bjg5B2DMxl2aAr6rXtGieq2kaQt+Cn5C+LU2PCXVYbj2Sp1kL7AB0LZp
	 Hz1Cb0ejvhDsWb+U4hgLE4mW9ov9naZfF31+zyXriDfsMaev4YH8jneyOhCKGQAnhnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS8Tpz1g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4851B606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS8Tpz1g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797468886;
	b=goqp7CKm4doW3DKxz0SkbG0UBFfmsGApLtOhYfZjF4xc78w/l3t1ZQhpog1Rk0G9aStf
	 9NVM+AjnZ7By7hylKf7nOwwI+phUU3Crbh3lvC23raJy/BfIOR7d+v7npcTrI7vrHYztY
	 qqQtFGdtd80Gkh7Vy0z9CHlvUcgw6TEQzc/G3qDtWfAyK9LDgiJwtilgVYyXs9cPTfQnV
	 ZVEReuKQ9Y+iUro+56+U073QTFQOCFE4ZMMkGdfRwXk06e+mOPsHfnep6DqcT3rbTau6K
	 Lc+mHfOqFVp6wlvYm7bs/oBXKxHCGDsZ7JndtMOwAuWO2Vjuegi/+T+ufbiMJY7lGqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797468886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uAnnH0pLAVbiAAg9Mlqr9ugrm4bRoipdSMkD6FovV4w=;
	b=XymMY3iDmSnjI8WPwIsy1vnb/LCeMkFPMK55kzyGecyhZQzOx9AxCPSdi0q85XFDRrgg
	 EomXrsrrNl8ejI0Xk+5vpGQLIPsqU3kee3oNK2JhMdaxJtaMuDOe4s9Yema3fwyEt5XB6
	 q0SaCWuyeGgnDAs9d5xHB0NYBqKGT5aICnYuZtXtveLKgc+ogTtau1K9caB5b9vw43mN3
	 YgfVbBldxnbpmHxVgv4uzJideTOb+VV5DU9VRHMzT4nzHkSAQHghjlXY6ou3KxdIbSGJU
	 07E5EFJnexFxvzqwdfCujNL+YBp73Zx/lfpZuuxqVWcWRIhHNyKOfk/cgEjS+fruu9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F6A61F00936;
	Thu, 17 Dec 2026 00:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468886;
	bh=uAnnH0pLAVbiAAg9Mlqr9ugrm4bRoipdSMkD6FovV4w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mS8Tpz1gOE54/vtMEiRlmiaAXlIXELjx5j6r8fQi5GmlLFPLK7mwhRtqFHe0deoHQ
	 yb9TjdR7NgyYgXF5x7X+l35S+dFyW/Yk9Iyh5nnveZqhcXEIWHJpT6tZEP2zNF7/o/
	 iVMaB+irwyt5T499SSIeYcPshSLsgXHdyvEYQaBtGsM7q29q56Qx8qFGoRw4Qu2lUw
	 VQuLhGMrO6g+85NvKl0GJeUDSBUByi8JifcLdw7Ar6rJUAUf2jgMkEMOBfH5FAY7J1
	 iViE0nJxUx53YjIi9TyglH6u3Dn3EvcyNOgd/gv2pLoHP76jUeZga94ohKQFrtgB1/
	 jxNtG3O2DVkAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D758549BE;
	Thu, 17 Dec 2026 00:54:45 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 16 Dec 2026 18:54:42 -0600
Subject: [PATCH] ASoC: tas5720: Set the SSZ_DS bit for 88.2 and 96 kHz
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
Message-Id: <20261216-kbug-l2648-v1-1-d7a15859801c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANIyI2sC/yXMQQ5AMBBA0avIrDUxE2lwFbFAB4MgrYpE3F2xf
 Iv/L3BshR0U0QWWD3GyLgEYR9AO9dKzEhMMlJBGQq2mxvdqJp1mKu8I0SQmz4yGEGyWOzm/WVn
 9dr4Zud3fA9z3A3GnHgFuAAAA
X-Change-ID: 20261216-kbug-l2648-9f211d0d98d6
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797468884; l=1576;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=bNaCfJy3q2ePofwlOaICoyx9tJkW5UiGXjPi7cRJYHw=;
 b=v3zNEpTEa95M0I7ReVgJw6ZguN055i2eqk7lf3penym5o2h5qcgmU/X51wzosztxbJkjSVwCX
 UcvBCbf3wy2CtSA2tW0JWp1VT8R7pCFvG/0RC5RTkod4Dnh+ECmxtHw
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

tas5720_hw_params() passes the bool ssz_ds as the value for the
TAS5720_SSZ_DS mask, which is BIT(3). The value is masked to zero, so
the bit is cleared for every rate and the amplifier is left in
single-speed mode for 88.2 and 96 kHz streams. Pass the mask as the
value when double speed is wanted.

Found by a static analysis tool.

Fixes: bd023ada36a6 ("ASoC: add support for TAS5720 digital amplifier")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  sound/soc/codecs/tas5720.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 sound/soc/codecs/tas5720.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tas5720.c b/sound/soc/codecs/tas5720.c
index e4528b9a4494..9043be0a658a 100644
--- a/sound/soc/codecs/tas5720.c
+++ b/sound/soc/codecs/tas5720.c
@@ -73,7 +73,7 @@ static int tas5720_hw_params(struct snd_pcm_substream *substream,
 	}
 
 	ret = snd_soc_component_update_bits(component, TAS5720_DIGITAL_CTRL1_REG,
-				  TAS5720_SSZ_DS, ssz_ds);
+				  TAS5720_SSZ_DS, ssz_ds ? TAS5720_SSZ_DS : 0);
 	if (ret < 0) {
 		dev_err(component->dev, "error setting sample rate: %d\n", ret);
 		return ret;

---
base-commit: 13ad872349939d516e1ffd3d7d81ff7fb6b9b91e
change-id: 20261216-kbug-l2648-9f211d0d98d6

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


