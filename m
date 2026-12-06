Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588969;
	b=WWcEbCMJ1SoZgkDhX5usSVXPfu3rP9xJYN2XvAOcaUdaFo9IJP6h5n9dd5HQdf1/c4fp
	 147ePOAe2/Rs7O2VC6c/bcqOkDrG8RuBSFG0i06R5sLqz0T0l7uSiLMrB/SnVq5j93Bs2
	 9gPajmi7kMknTqwRibfzi/P6GqUzhxNgCf/8k3DYUCIM52keUyjI0/1aJH7uqeH1h+9pY
	 pTUmkDedC73h179s9eYn6QMHrRub+noKYI+A1XX0PIJOYNKCDNqo+pzvTE9Pis+DY7AlF
	 WeypUF9227Wutbaq42S5vcaxIjsKsvXoPomcJWtIHTWaXz6q9Hd1ltp2dqcmJyDejWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kJN7G0wxnr6MNc+E+8bjj40oFRKxFoTFIvgr/QGeuqs=;
	b=IvJaRdRQgYCO5A3+LRfnFr233wiFH+/Y01b7EElGqvcT3IzA+GKfpjMVYoJEhGGN9bz4
	 qCHRakrztVD3aP9Xgu7Ec71hJ2H7QgLBqTWCSMziRTjcbXkWUPpMLYoK/imtqXMkbs5oM
	 9T2nKj3ILtWlTmvOQEk51yYwShFX2BwRYcUPXEKLZ5f9fpCHzhDSLXqEM3oW1Gr3evoq+
	 Ww56qk/Np2kEGLE0X2D+gCP/P/8Uhpe1EMiLiMj4zDVR9QOn9792oYvp+J1uGVsyVcjr5
	 qFyawtdGkgRst8EDvGE7LHZhnluOQB47ZOsKyK9jXp5sMf4kOehV2VnYiFlRBzsUXLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Epj/ZdXJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39264606A687;
	Sun,  6 Dec 2026 20:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epj/ZdXJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588968;
	b=XmRwhn2q3uGPhDCNhVpLRe0mdYmie2WfpxZiVNFTYsZ/4p7nm0H+Le3/TBAzek237vdl
	 3rodUZB9zjxNwVuvCkNknBRCBU6zT3y/QG7+stKZqv+5bSjYMLjKtIlbiUkvr6PnybBrE
	 oLS8B4SJwzVUuaxSh9Wt3BfY9F1InlxRnm7jRCBTAlhKkqbdrBoD3ujfw/NdtShtHrada
	 +B16vKQlBjFiLzut5ywPY+AbdmK+22dHAXZyLJEzLlC8PEwEarZaL/0FllJBj51JUJxe9
	 I1MsonsmcxW97uqJWV0npFWRd7nkIuDya1KAw05E1MDqJvMJAoJlzpS1ufm5fhBHfbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kJN7G0wxnr6MNc+E+8bjj40oFRKxFoTFIvgr/QGeuqs=;
	b=cuQw4pJdRH2A2qrd5sAtR7bTZPNJ048UVa255uDE3RmJShynPZmTmXG7ce0qTVVkXvqe
	 WxSc7QZn/9uxUwgisQg/J8F4JCRBRd+ys+yqGGyToPhSJzd11umgEzm3kuvx4itegIDsv
	 DqFMcqVQsIyhUNDAgTQFi9v/NYa9HGFMIpDxv4QMSE+tBPZ4gtNHmhFlHqF4ehyKL4DAU
	 4dqX8dlUsKNZoaOhafgPt5XZFxwvLLvxnhzXqXssCHDVstcnqRX6kG25qJlDQkhlGfwjD
	 6C7r84wZbbL2RT5JR3ozXJQVnM4pxM0YEPBoN17QX9sXJFPsLMCf2NW4qHkOOGhz6rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A94E71F00A10;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588968;
	bh=kJN7G0wxnr6MNc+E+8bjj40oFRKxFoTFIvgr/QGeuqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Epj/ZdXJulzEP96sI/IyMICMJIC4zJPXmlFsDd/RJBxybpI+YWTYOTD4OdBsvWniA
	 IDVZexiTE5ZEPhLMn8yfRn4QXWomdQp+ER9Zql7vuadqI/Hh62m4gTR73zv1yJVyH3
	 gtL2uI4oXA62vvu95ebW3BNWV7FQE+HBK+Y2F+04Unbno1PISFVQ3MBnFChOQ0bSvl
	 bk4Is+3rxUgyguRIo7TvPNzcbUxtNFYi7GML5aqaQW73XF0QqLgvsCAcHU5yFU6Acu
	 BXbl8Swf3sT3uld9Iud5/LNBBzJVFJSSX3pBc6AVmvn3RWSwPNvuyqOYUkodJif/1q
	 DkorYeEa3Z1EQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 368DA50934;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:29:26 -0300
Subject: [PATCH 3/7] ASoC: dt-bindings: cirrus,madera: Add the codec's
 SLIMbus device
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
Message-Id: <20261206-madera-slimbus-v1-3-0ac48aaacaff@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=1163;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=N9l04U+EwHxI0m2/vP4DwAvPfKV1Nn9OiY6n9ODoKeg=;
 b=53zdLHVdvzfReV28s42qOsGp7w2vyA7LZmG2gkLodb9X4OR7yQp4Hey8CNvqn+A1orsIPLTLe
 +kWPawbhFBbDd+MoyB1Xo1hzl/NdgLRIke7C5cd+PJ7zxLtVrmixjYX
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

Madera codecs other than the CS47L15 have a SLIMbus audio interface
beside their control bus, and on SLIMbus the codec is a device of its
own. Add a phandle from the codec's node to it, for boards that connect
the interface.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 Documentation/devicetree/bindings/sound/cirrus,madera.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/cirrus,madera.yaml b/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
index 014d4eaa8793..23aa8c3fd4ca 100644
--- a/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
+++ b/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
@@ -31,6 +31,12 @@ properties:
       The first cell indicating the audio interface.
     const: 1
 
+  cirrus,slimbus-device:
+    description:
+      The codec's generic device on SLIMbus, device index 0, on a board
+      that connects the codec's SLIMbus audio interface.
+    $ref: /schemas/types.yaml#/definitions/phandle
+
   cirrus,inmode:
     description:
       A list of input mode settings for each input. A maximum

-- 
2.56.1


