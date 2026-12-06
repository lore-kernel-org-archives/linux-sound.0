Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588968;
	b=rNwtDN/gn2Rv98QBefxK1/fgQdrsepv/NzNNGVgFYfABDucf7AMNFRV0C9Xiy4RkLQEh
	 lTQinHipjcZtO2dVUrI5ReD2pHAnPK6RA5G5LDXC95Q/W4fvg4E+xVnX/ierYmnqCHdmA
	 QauAIWFphTBqmvDBGGYbAWMVnKDBca666ULprbkX6JeymCA12HREke4xBx+E7BDGh5vug
	 8vrgJpx8DG0pw2qJIq9F9HF1DFqevTGQr2GeXbOjG44cBTNHE7aW/tWmGTrvUNe8ZVJ6l
	 Mfsfh/es0NLNEk44+GKswZv8OgU6NQ9ItnUxoBoQk8eqq1bhD/O6+Vq3Kij2J0rFMFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ut9O50eZK1nhCfEonHM+tO2O7yA/9OCfS6Q9UeqgzKg=;
	b=ubQOfSAw9aCwuViy6qziq/x1aERCE1IrG8CcY3HgRq/HPaiW/P+89PnmwAn81h+hcf+h
	 gcJf0YxDi0AN6DxxNncg6SWbZ9GOGu4XooXlPEn7EVA3SCGoQ7XFWu/FSpwSYmmvzJfYZ
	 KubuTPt0Ztx80rGV/iaMD8UI0RuQzqmhwkFz51DIby4qEZSGGUfMRqINiWsNAcyfNlouV
	 AozD8JBf2nT1q+AY2RoS1CqvN5IXuaY8hkUKH/Ow03ADmi3uOkaD7xWxY363tBo4Ufjn+
	 86pjQ5C53qq3LIudky3Nb0OubElE5zjocXAEGYOmSkAW7DYa1LxQWBDSLtmHEAV4B6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs3X6n2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F9B606A31F;
	Sun,  6 Dec 2026 20:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs3X6n2a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588967;
	b=Nene6wu3BV6UH9BmGtT+aNa/fPD/xCBe+U3SgJ62cdPlMERR2wDzhUOLtRb+rg8NJ8pH
	 yhHuEN1LIutiiGgmfiN/FIy+z/Q5nK2maksqpMDktXNmaYUE0sSe+6mMAE82IfWHn4vd/
	 ssV6gOn3Q7H88QdayXnPGaZ8cg4D8qGcuDXA++VB0by5iQBdAWugb6MDPjdOhl4HB0X+w
	 crdQxJf4uSSf/rvlNMJHp+QHrwyj7eJAGIo6bmN8sO/MiweMuy+Vaz7Gt2P15bq8d40s7
	 LG25dp/b420c7RfA2ZIm2Et5a2e6/zXia6q411/OeDcd5t+/8ZFcoYs65kuret2RYtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ut9O50eZK1nhCfEonHM+tO2O7yA/9OCfS6Q9UeqgzKg=;
	b=V1ZwyPuOjo7OJ0NlPWUQrwGmESkEYmk/4Wsbu/cgIFojJyaO1+r0rqSeHtn5SlBNHLf7
	 7CC97VT3UgmZ0IyGxQ+0i6Miz2NqLyayllLIt1a0UVhjZd6irFjGPqHOMhtMF1ncrvSjq
	 CJRVC20iaZz1BYTAPPZCaZjOL3KXOaaikUyb9ObA3EsxRPYNxPMhxH4VQecXZzFm3k1K4
	 BD1OZV1S216ksgGdHFDe38AkhqUiK88LSNoAGiHYEZ1zYbq8//IiG+DjnaT/xBIU811y/
	 Dp0Ks7B61mVriUn3PnV6bvZ6m3mWWlOwpKo0Cx0hBqS0K9YbOp7Y/ynqO929YKEDn1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 549011F0093B;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588967;
	bh=Ut9O50eZK1nhCfEonHM+tO2O7yA/9OCfS6Q9UeqgzKg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xs3X6n2att9lHCDCCdlwUKaaLR3Jva6hNbjwwn0CtMImwUwQU5BAyaaCLyRE8s+KQ
	 2lqxr6NRcdnqATBnzHehsJb/vGL0oZSyA9gyIBQxW8dtrFA+1J8ZS23Aj6zc0FlxMP
	 f/XKwMVdL9iXHHayxanMPPwtS69pH3RILBN0hb9RJ6iHKNK+pJk+QOI7jeszVCiERP
	 wfUn6ZL4M/RuTmDNzySPIjfQFTkOpCaWH/qrrspXKpE6mszMbtrooan25TuWeWDC8M
	 riSfsMrr5NzLRvS+pVAHTtgq4g0PrUO02EMgOchjHQ/86L8OMthgC3YychYHk+2JK5
	 3AVXTE4nJFbZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5B9D5092F;
	Sun,  6 Dec 2026 20:29:26 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:29:24 -0300
Subject: [PATCH 1/7] ASoC: codecs: cs47l35: Add a Kconfig prompt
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
Message-Id: <20261206-madera-slimbus-v1-1-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
In-Reply-To: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=885;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=fPrZqa+/OInKOWnI+1Wuqsux/LgmKcei6zkbeWcWugU=;
 b=/XODhb79FsHAaGfS3tfU0p2Mc6M7DkIFLiUDkpbMitggGCLcSvomDpEAtgYOGQXdMcOdBkcJ+
 Pg5ZzIpOcv4BeYsHPv2XABFAKw+0ZaYRlcyXO9ZUG2F10DAt6AOKDcm
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

SND_SOC_CS47L35 has no prompt and no machine driver selects it, so the
driver can only be built through SND_SOC_ALL_CODECS. Give it a prompt,
for boards using a machine driver shared between codecs.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
SND_SOC_CS47L15, CS47L85, CS47L90 and CS47L92 have no prompt either.
They are left as they are: I have none of those chips to test with.
---
 sound/soc/codecs/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 169427d43898..bd16947b747a 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -1127,7 +1127,7 @@ config SND_SOC_CS47L24
 	select SND_SOC_WM_ADSP
 
 config SND_SOC_CS47L35
-	tristate
+	tristate "Cirrus Logic CS47L35 CODEC"
 	depends on MFD_CS47L35
 
 config SND_SOC_CS47L85

-- 
2.56.1


