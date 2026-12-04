Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347808;
	b=RzKF7Z2qzqFRYmTDaKfW/i+RoV/w17Z/KBMVAFvTIA5jOrDs+oE+vhI21bF5o4fz8UWv
	 iZKOhkGiTSGcgKlc4ua9C+fKmZ+1fOTi3RFGwvD4vWvJgvI5XPkk9b3IjwqMAkfA7Bpma
	 mELqdP0Jf2H6PNXKIb7LItC1gm4W9EaI4haeLhfgTU+qjegRx3jJPEaLRPvPxA5br6iT5
	 c9HE13lcKdwIqOd32kBIeJo79KV9d0CbFk3UnwSKnty/S2Ah34ofGNHIxO/c6QkWll+6y
	 yo41PdI6iCN75u47inF6RODMMpXwx/P6gr//foN+loHThW8UYiT9i6IHBqxgnEk1Iew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T52O6XRtiwnu2xCXhgtQksuTPOyyxmxh1Df9WC/wn94=;
	b=qbLRwfEdwpLrZLnB0nQasnO5ENVt0DxyHmT3+pwGefbizY/b5ts/MJ6zBubtMkBal4Kq
	 qIE4eRyhF3//f4Qfa5YWn+CfbuCS4rTCR0rJoCQxpx1SUl6Ccwk03duGODpvA7H+QjSvX
	 f7v8aAi4nRoXMGF0NFGRS9c1YONALhlQd+DCuQte/Gh6UW1MUhYe06BIyHQCQTQ3E9L6z
	 arvvDVnKa0uCDEtERnJDGq/3Gc8PjkdImbJDz52+aSPPm3ooFi7QBUI6bx8cT/8UiWmaY
	 5SJKdJLzO6AH/bfZqvzK/BoNsrW15b3BC8g52MCthoq5rstYMfP0km+gElyxGRgutYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhqhgWlL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BF1606A322;
	Fri,  4 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhqhgWlL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796347807;
	b=VrZkDczhVdZt4EYvRXkp27mdlYXelgos2R0bbvajNn5V3hmqCSQlgB4c3/Xi0a5EgJOz
	 yEeRzTen+bGWnh1kP5dj1luV//kXaqZAPGGr9ebXYWPAD1cHhqsC495g+yqgKcaXVU2ri
	 XjFpnSFqTV3DYNOZLcAUeYpWT4hrzqPCYEOOdlUpIlBI1HDue6zppFjIgQW+BlUQObfia
	 eUz75SpfLHKTYWlmV8mtlcNyMOqmemm/aMADQPiR5+ixeqCSP2/pm3ibS6PlRXr432mei
	 ghoEddIvP+sq/kAfGD2uCWqot8MObcgAscvLiTDpQa4hd/RkJW1Uu5QyAe2OQfUaZ4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796347807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T52O6XRtiwnu2xCXhgtQksuTPOyyxmxh1Df9WC/wn94=;
	b=EFB9Np+g7sUbRFSZPxOOKbh2IZV+zu4P2yWLqmS4Rc9rAUHvYbN7ibD+KeiSMftiq+wu
	 WXuirbzTndvpLAFTfMYrvUtB4qTGoOrYEdMbMMJIz+9j8I4F4XwRBkUx98NRaDyRFvRkJ
	 LO8XxrM7Zpvef4z+nUQ+R/AQjlIYj3G4eGgINAPDRoAsCz8NVQEptcoQb7dYDPYSrHu8i
	 iSrqIhAROPPyEHl29k0eHcbzNfbc7UARJrJQedhOkjUw8JrmyO/SfCmiiB4V3WSkvb9zM
	 RnGFz+31UmpLBCdFfwFt1WZY5Ab5+h2BlByWfKKd0KD8JW0K9pW9tHWthWkQUCPjhIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 510AA1F000CE;
	Fri,  4 Dec 2026 01:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347807;
	bh=T52O6XRtiwnu2xCXhgtQksuTPOyyxmxh1Df9WC/wn94=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IhqhgWlLx31ZxRA0GdGUU+Sp2pu+BDbG7HgjogpP1qd/dmhn4HGbSaub7xFDwEMka
	 I2XstnIZi2favp38aM+cHTdE8yxVLk5nNraGrMRelnKX25JKoHwS94ZLO+t5gjFV5X
	 ItyxGlwTrforC9NrJTMHY9StoqHs2R0yAILvQie7Z4bZ+FKx00tgbFRt2/ow1ruKOw
	 ephbIigs9W07aBy/BB727uGqA9Xxaxod3qEVqL2Ara5QZD19vOiqhAFx0NTBgMPXoN
	 cKbEqA/Bz1DaU6FNVHjnmBk26g3v2pspw5QB5UCs+oJID5gaIrVH10fq23GF612Zo6
	 QSRMQ2PiE5Aow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D10D5421E7;
	Fri,  4 Dec 2026 01:30:06 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 22:30:06 -0300
Subject: [PATCH] dt-bindings: mfd: cirrus,madera: Reference the SPI
 peripheral properties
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
Message-Id: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB3QiE3wKuIijdN2CtUwo1II3
 t2oy7f4P4GSMCl0RQKhjZXnKaMuCwgfP70JecwGU5lHbaoGf34k8aiRMcocFV3rrAvWWUsBcha
 FXvy/lv1wW9fnl8JyfmDfD+Zc/Hh0AAAA
X-Change-ID: 20261203-madera-spi-props-85878c7877ec
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com
Cc: linux-sound@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796347806; l=1642;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=Vi6hozFIgQMaEYzuCJSLCdexxuXJCp2ZH56rznsIS9g=;
 b=3VjrW2NGOZ1cArZaffP0JdX+MNFmPl2y1BPOQb0Jex6hUIAN+o3U13PBc1qJ7uBUApJJxlo50
 XwOPMHFXUsvAl0iZI7gA7knFi/wUnt7aPQX1+dn3ozXsMmpEIXI+avN
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The Madera codecs sit on SPI or I2C. On an SPI bus the node carries
spi-max-frequency, which the schema rejects:

  codec@0 (cirrus,cs47l35): Unevaluated properties are not allowed
  ('spi-max-frequency' was unexpected)

Reference spi-peripheral-props.yaml, as wlf,arizona.yaml does for the
Arizona codecs.

Fixes: 2cb80529811b ("mfd: madera: Move binding over to dtschema")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
No board in mainline has a Madera codec on SPI. Found with the board
file of a Motorola Moto X4, not in mainline yet; the vendor's node for
it, on SPI with spi-max-frequency:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm660-moto-audio.dtsi#L235-L256
---
 Documentation/devicetree/bindings/mfd/cirrus,madera.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml b/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
index 68c75a517c92..d7103c1357d0 100644
--- a/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
+++ b/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
@@ -23,6 +23,7 @@ allOf:
   - $ref: /schemas/pinctrl/cirrus,madera.yaml#
   - $ref: /schemas/regulator/wlf,arizona.yaml#
   - $ref: /schemas/sound/cirrus,madera.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
   - if:
       properties:
         compatible:

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-madera-spi-props-85878c7877ec

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


