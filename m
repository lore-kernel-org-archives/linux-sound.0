Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920331;
	b=KjyT8c0+DFQwBmWVAKeifFUdhmzEczwGFoRjBhlTVFFhN3J+r+Jcltrj00vs9R9tl7Pz
	 c1iiBKlMyHSfEr4D8HcLehfGeoWYLc7II4GB0eDrgeKR26M+zOG2diUanAdhkPMuyZZcB
	 HGC9U2dGOAUP068wJhyKVhmO5FSTIW7qFl6j1+lC9pYgkl6f1YFLN2EgivXBvUtmu69/e
	 qz/geVYapzuO62Rfibw5ELzLpXOm3FVpIEv1qcnTCF3Rjz1DOt6Je1MOQ0DZqTz3FKET/
	 GecAwIal/b6VjaSpgftMFM6qw7yjGlqEuRLkzwnenLsvDt4de626EGlhhU+oFIlCBAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DwSWnbjqRyL9x5xeZuDvKbGcfULiyzndGUSSIcDQT9k=;
	b=2Oqcbxf53V98hBwNJRXH8fvbjkX3W9hqIps+BZFdel3evXAFQsaFEP7pAu1rIlZ0I2ue
	 Lyypr0g1aOFeh5ZjAJfRsOM5g9HRhkUYFsGHEKGodMR4gcHFJ+BMwkh+L0BL7HmNIHBRC
	 6dw8Vave8+NUUbzmUx4WZw04x7cHXopRQgQ52CMHfJGE11uiRnJAc1q0MLcfwN8ccZCTR
	 hOWfB/xadP0DFmNQVXBNXXwfFw68eRIGCUJVZK7gBJw+kNLaC2IZ+Ojz7NFzam2qQ0+F8
	 o5kIt0uTpvvP1ne2rfeQj8GhbCGPivWmrIoj2bdGUA93smKyFx18G8LJMIzBpv3vA4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvmZzFiQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF4606A31A;
	Thu, 10 Dec 2026 16:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvmZzFiQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920331;
	b=BW1Bmuh8+BmRoBSBIX6FHXp6T0qnaus3bBDRKlvLxL2pwP2r4NrWszAtRbmNRp8H4mK6
	 kyTkCuTpsBYIh/etrsj5VGgwIgUUl/RNh0rnRfDo8t9prEleSg0q0mSmcIcMZEe0/OURw
	 s8ySTDfPHq7Ny7zz8BlkDT0j80cJygZ3I3wujes1ohsPXnsvaevig3NYBEme7B7KjhI23
	 auJAdBRrWdib0O2r83EOloXyls8jEmGN7OfwNZ/3EMRLGM3Mqyv2XPvusD9C57GezeDa5
	 8/PoKCl1Gf/Aa+ohBHCOSuroAxNiJtxhP4y5p9YiNex0v8DstRQ/ZBH3lSK0DMAB/3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DwSWnbjqRyL9x5xeZuDvKbGcfULiyzndGUSSIcDQT9k=;
	b=vLoWkpe4BS2C1N1CkY94BByL2zQuRh0peXJLORSvmjyfIVN6ixMVV0hs4bnfVdT5oR4v
	 hqTcYvuZxnuNDrXxh8KjZHwh7GTtKCDbKkpG51eegbBYLTYzNO4X3usNnQtAcxyDcV4c2
	 ONc6+9MSzkA8eqHsvv2NwAV27cuwEkvGYvvPy/CNGIeX66J7NkZGdcjee5/bbPHjcJyPb
	 4iEGfihwBRe7eeADvhs6a87gi5Otc8yaLmrwuTM52ML1NpaFJpA7zrGOQWoSPGeHBiSXx
	 uh3wOkZxVtgVeXHFr96x9CbdRfmMwUifo6lWH7gfjGzu54Y4MHPy217S8sxrdwe80oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4CF21F00936;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920331;
	bh=DwSWnbjqRyL9x5xeZuDvKbGcfULiyzndGUSSIcDQT9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZvmZzFiQEk3Ao1XDsa2sV3tUtxCr915AhIYI36eChvXSu4+swZGGmsUhdlaiLx8We
	 6GhBttmiMIAr3pzKZJesgvxO/TziCzGG9CzIeTzCk9Zi/Ckv8rntB7m+KDEqyxDet3
	 VFsq+jC86/6ilpYxDQRdHsebvun6KCUp7XZxUqS2TN2sWN3488/hCIXIFEwL30obEp
	 a9R43s+D40Z8H8Q9Q6GLNIppI/5gt9/Q2586aipzVW16AiL2IIhWf4JE0vcvXKAg7h
	 zfsHqhgJeGPvoz5TL5M8ufiWGxuvTvXmeuSFHUyVOD7OSJ+ZcdRyv177M6Bp8pfZ2l
	 1oKesfD19F1GA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 716A7521B4;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:08 -0300
Subject: [PATCH v2 1/7] ASoC: codecs: cs47l35: Add a Kconfig prompt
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
Message-Id: <20261210-madera-slimbus-v2-1-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
In-Reply-To: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=903;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=r1Gvh67pK0XisYGrvnTy+rPfNlDc7uABYrhRJzb9npQ=;
 b=OIXWVlHM8BdgG21T0rSLbQVq6g1KF9nKQ6oM2oBt5m4lwMTYrVxDUYiPg/m5UaKUyH2dcx45U
 22YB5c3IkzlBVqiMnDjmdtln8yfOWVBSGTENvFBVEcgvgXh1a5FVPSF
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

v2: no change.
---
 sound/soc/codecs/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51cf7d..977243955442 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -1141,7 +1141,7 @@ config SND_SOC_CS47L24
 	select SND_SOC_WM_ADSP
 
 config SND_SOC_CS47L35
-	tristate
+	tristate "Cirrus Logic CS47L35 CODEC"
 	depends on MFD_CS47L35
 
 config SND_SOC_CS47L85

-- 
2.56.1


