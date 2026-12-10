Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920333;
	b=ELNFvbZMfvF9nA3Jc0aq6XeW3UKN94sixM8EZIgamrvDVXf6pG7aOoIFpKWFi16bNJfK
	 qCRulvNoBtKsFO4zk2TTPBPkbOOUQmQ+H1OKCisTWACMGldZs7K2+oHjRf5AiVEjyYwTy
	 n2iHXciOy1xB21msXWW1nmO8EsRDjxLAChgYIWrTTYjB3TduHsZ7/e7zelfPqqP2yA7Px
	 bjFELre9fB1jdLBW13ysVbCaDcwtQUa5lahavUCFFFwiiaHjWLrzlbsCK2rQmZqpUPE2n
	 tb27J+urUskhQemCdMezapIoBkmRfVPfTaIanzlmb+pRO8joklLv4bv9+GE41EKFhbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONOY+uNxt0GI9snzz0zuornrRwJdKP4FuyO/c7qKnas=;
	b=wGgkHtqh380oIUgjzNwBMxRRVAYqEPDzW5GWx2qzmiR1WiM6xmvlu3dTmb9KxjbI7SmV
	 YWUdcWX9etjnEKylI6ZPYsFaOeG5L0ettCYzLszpup7HgtsnF5Vm+RDzcL2BLfh39cdSr
	 LxkfHG5keLevQOQl/JYt+/fPijuO0FPMSp8uZl9sJ3EO9q64QDsoQu02EfNN2nCCJtu+W
	 y+gCgLb8BxQQVvHe8I3NnKvy/POToUl5hmqX7aqp/5SxlPox1kFeyXXA81eDN4WdF+6SO
	 2bs/OJZIAk6yQZmlzC8snYYaW5+ubHN1XOZgWEPdJyZaWGpeEa3lXSpN6rj5jIqV2kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvpE5k4N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C136E606A329;
	Thu, 10 Dec 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvpE5k4N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920333;
	b=PlflfWrnGTq2VoTacx/jcptBDbrV8xpnPOSFRu3maN1/QgQjZ37qVDLFOsJhdTYGX8Fb
	 qXiBrcKW0Sy2YDSFRs7u3GeT0JDOaHLoSSBdcl8+KKNewa2FAfjSTUNmGLatrnnk5S0SA
	 PO8n26t3ilRs8jViz/Ogb4wFbe/jX84L6HYbLwKYC04IHCyR/wUTGlhabY535/J+FM5zV
	 uRqF8iDp/res+zYgSTjFQi4GFvxYRR0mY5VXI2r3KrwWlGqeVhRXrUzO8EQQwqLuApvR5
	 TxBlufVCbzzygg3zebCv/e49QL2XbAPqHhknKT4IQiMbfcmABC5+UBiwvXh45DMTEkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONOY+uNxt0GI9snzz0zuornrRwJdKP4FuyO/c7qKnas=;
	b=RGJL1d/+q4DckmCO6/u5fQ6cGD/PZIIfcZSB3ZJWorTyBD3hieMPKtvyAFO00zp3I/af
	 So+RTVmpxJJLjodjS64oGe8TLRkmeSU3B9jEe0dM6IcL5AGxbI7fJqSZasmGdmD1tOeiq
	 HPGXPVwcuhl+BzupdvbqyZG6PJdSmoTIQFv76r25SiNH9vix/2DUtBbIx+jvCwP/kwf2q
	 6aiLnx0MjLi4rO7N4ikSKLPjTa0x6OOOtdVHTSYM4qz12QUhkx3pL5jW5DbdV4BJcuiE3
	 FwPelX7yT4qHLyz9Z5zCi0b0ZDNrP3tMYTUb9HPlF5JONb9qLcb9WcIRceVeAgdvkaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 57EB81F00A10;
	Thu, 10 Dec 2026 16:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920333;
	bh=ONOY+uNxt0GI9snzz0zuornrRwJdKP4FuyO/c7qKnas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IvpE5k4NAZzNhivvmdOlRaZ3mjfVz3NUbzncu8FbTX2wkS3IqGQbHzd6F4p8jmzb9
	 avbc/e8L3Pp+KWIePQGtFOsp2yzzuY8dg8W9kZVsQYDqBe9MfhK9eh92g/uSJlAgKw
	 dIk+fMiJUYedJHMSI11uDorJ2EnagNQa16hTWSff5jTtV7ee/RKOC+LbeICiklg19R
	 yDTpSmNKXreJzwhe/4yB6R0hKie6slRN+RsHcbYlTnCIcNjiKA/tw+S/jENC9a1OFw
	 fCJWUvnHa3aTpuprSBghB30cc4cjx/UOGx64ZE3m6xz1vwZN9fVwvk9r8cEK5UCEwv
	 UPRTDNLG7BqdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D45CC521C9;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:10 -0300
Subject: [PATCH v2 3/7] ASoC: dt-bindings: cirrus,madera: Add the codec's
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
Message-Id: <20261210-madera-slimbus-v2-3-dab7c9fbcab1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=1856;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=VXxAj2lMoq3u3CvU1MtyLQxPP01YQX35jJexUrIq2Ss=;
 b=2Is3WUyH9Cf0/Iiau3zS8QvDCST7AxOH35ngB0FhuZtF+phptd0sR8t3KPZAzMLHpLprZfKn9
 B+sZkMlS0FfD1Hg9nXBUKbg4dorVhtVjtviZi3RkbAgr9dSfJ6wQgcG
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
the interface, and refuse it on the CS47L15.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
v2: the property is refused on the CS47L15, which has no SLIMbus
interface.
---
 Documentation/devicetree/bindings/mfd/cirrus,madera.yaml   | 3 +++
 Documentation/devicetree/bindings/sound/cirrus,madera.yaml | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml b/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
index 68c75a517c92..214468fb4d75 100644
--- a/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
+++ b/Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
@@ -104,6 +104,9 @@ allOf:
             enum:
               - cirrus,cs47l15
     then:
+      properties:
+        cirrus,slimbus-device: false
+
       required:
         - MICVDD-supply
     else:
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


