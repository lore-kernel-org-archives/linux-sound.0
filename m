Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378802;
	b=Z2uyu9GqavU3WzdjezqFcppCdFYoeQKMs131NiS5hpX8J4jtUCMoSHO3SPbDFM4vyGF9
	 xu6nrn9/SMlhUnRO46408oS26bg2hU8Am2tnoCAeB8+svuJ3cO+CAjuWxnO33gQYXAiP5
	 s57kDXZ6a0Pw5oiR9Pw25OvAmlpSVUXiXH5SmPcYZG69G7tPk9aGgNVL8HMLO6l0Mujhn
	 ABoCTjrxkKW0pH0CJ9gtx/nO7o2PfiN3K3Y1YpxkhRK+1ihjIQJfdHCKJ/SaIy+1i9coD
	 EkdgkLTy05PPI4ue+Ag950PVnL4BhMH7dPRtNWtfdx0venUHopYiZuIXWC7DWbgvu7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=igQG+qC5VmDRxzpUJusMpppLoyjotzY1avPDBnWqqoY=;
	b=lBoA+nOlRcLBrTC732ByrfPDnPCCOKPQktBmcTQSCwd38wK40Vb8BGgnvHj9jy94Ud67
	 1hm3vjEOYtzOkLlsvJDlDlbzPCdiLPRpUezHgifgJRHV897D4EbBly1nbvY1ITCFwpeiP
	 9h0qMP5EXhleuhGw7LJCrPWuQ8VLTUmdW0wJ3EL5HnDbYveQKOJslOLQLXvqopJWTbr/x
	 gI9ngepctaXqmkOVG77E/lyKVrYyesbVceVQIcmFjp3DMwEOKwK3SdcTRnH9tBvcOavVN
	 m3125sXH0yqBgxf60RGBplyOfW1c5XtkxuV/TgivYe22NHkUsG5d6CcirPTUDr3snug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfSbRpvp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7799606A321
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfSbRpvp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797378801;
	b=z8jqpJAByEOpcG5HcJTJaKgsESB1cgHDDyXdRWjSbUTgqCDaOQpsgL1AtUOmvmHlWGpK
	 w11r2xm8cTB1fB2qYOpndCG9uVNXWVZHrPfh6fdYl1OLh8rj91Io/OtU0R5r8sSHQ2OTm
	 a4ohap6p6EVzyA4xWbuHFcKt/TDDQI6nc/R45FFKXBNFfNnL7k32aCAZp2vfxQDXnjt8Y
	 ZPlSsrj/s2wsFMiryPRiVfwkkVIqVGHJIaxqNU5ij8oM5JKYmL/73+MSIlNO/lbDJt4Aa
	 0Nn8jjc47USx9cVifDMA9vBSHbXqoC1nwTGxHXes+JuP9AvRVmXgmpkGyCoa0z22RGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=igQG+qC5VmDRxzpUJusMpppLoyjotzY1avPDBnWqqoY=;
	b=wd0gbI/1FAKpcaKU6j9NyGGh1fMGMU/tZ2UFucVo6ag1QVuiOBf5N9GEre2lSrWYtcoA
	 ai1+4seu3JUoJpyG9sncB4vG+/H4IVyxX8uml7WnbUukjqY9D1MzAXZfYyDHb6gwArC58
	 vt6i8BWjro6ppaRxfGD8BLFx86ctM1jCDJ34Ao9EWG9oCZrJrtV43bTB/K9xO0ZhKUTVx
	 cxfHpqY7/Ascp+VJt/8PKosGUCxWQAzHOF1/iawUR4/1ujM6JVIzWMyPlWhNYPlrhXyAR
	 d1puJCNZmpbE+JKu4sp9RJ11DoncNl1+xTo26MCkhTfEGslWa7/lYeTWdZTZP3KcTLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 455991F01567;
	Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378801;
	bh=igQG+qC5VmDRxzpUJusMpppLoyjotzY1avPDBnWqqoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RfSbRpvprpSQSIf5ryDUMsvdq0apL1ZtVcmrepNuh5MfFf0JkMQq/bcB1sUcxAJ66
	 4nieYwce++/7YAE1YHOFB+4KzSQjaTgOCHVd3idrGxPilB66oybtLlPz+Re5P18uz0
	 2iTJKP4zn/ccKjEzOP8aoBwKqCJpfBul/18CfodFheW/Tz+7VL9khrBB+cRW1hnw4H
	 dV1fwE+RG0d6jEqVdGasJZkzugFjy98B43z/J6GdWXJtuWjac2C1F760aGeXXk6iFT
	 InPoH8hvhlOdxod6n8n0s/dJzqxtNvsEKDJ1jp4CTsX7EnWZC+zAn0CNmbN7i9HztN
	 CEGZONPG6FDfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C8D3A543ED;
	Tue, 15 Dec 2026 23:53:20 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 15 Dec 2026 17:53:22 -0600
Subject: [PATCH 3/3] ASoC: rt5668: Use the I2S1 data length value for 8-bit
 on AIF1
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
Message-Id: <20261215-kbug-l2500-v1-3-462996521f68@illinois.edu>
References: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
In-Reply-To: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Oder Chiou <oder_chiou@realtek.com>, 
 Derek Fang <derek.fang@realtek.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797378799; l=952;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=HJlbZyXhcwLEEXftA/+4LHgyG2O0sc7kdb4P0l8ESkQ=;
 b=L/2/QihbO5KUCUGOWugxv+5w6+Mu/N0IBnjn3PkpTOA+P8hi/gA7vtn7BiUAxtiZFg/te7dHS
 dl1UcLK+5a7DvgxstqWIKcHIwUB/tXVxnqzQMRS+TpA07eR3mCMjNND
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rt5668_hw_params() sets the I2S1 data length field for 8-bit samples
with RT5668_I2S2_DL_8, which is 0x3 and means 32-bit in that field.
An S8 stream on AIF1 is therefore configured with a 32-bit data
length. Use RT5668_I2S1_DL_8, as the other widths do.

Found by a static analysis tool.

Fixes: d59fb2856223 ("ASoC: rt5668: add rt5668B codec driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 sound/soc/codecs/rt5668.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt5668.c b/sound/soc/codecs/rt5668.c
index 834f83ad5f72..b35cd8a2cbeb 100644
--- a/sound/soc/codecs/rt5668.c
+++ b/sound/soc/codecs/rt5668.c
@@ -1908,7 +1908,7 @@ static int rt5668_hw_params(struct snd_pcm_substream *substream,
 		len_2 |= RT5668_I2S2_DL_24;
 		break;
 	case 8:
-		len_1 |= RT5668_I2S2_DL_8;
+		len_1 |= RT5668_I2S1_DL_8;
 		len_2 |= RT5668_I2S2_DL_8;
 		break;
 	default:

-- 
2.56.1


