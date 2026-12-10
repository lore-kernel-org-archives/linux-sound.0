Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920332;
	b=CDajAamoUSAu88q08H/O+8pqjIyOblHmlzgZTqCROUJAYduENKCh7o7YF1PU8zCJdylr
	 FRKYJeBqtdyZb0Kp15yRz3npfXu1EKZx4vDdxUMKEOpjz8LTzQkNzqUcS/m8kRiOsG4aR
	 EgoByWBMW2f8oIKv2M243mL9LtUTH3rjOqsfZQDUYG3h05nXIAVain5lD0mAptx/ttAxR
	 NjYWZNNckFhiiUOVfB8E+pCBYwbPe2mDidZvq7vH1wUaJVWIPuS60Ba4ogUAtSXlUffNq
	 6jaez6sJ7Jrl/MCP9lr/SRJZjlLqU87tvk1zU90d6q5DNIjLws59fAeMIrqfbqNbLjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920332;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r0nYvguNXz22DWRS5/LnvfRwSoZJVstN5bguWsqKLpI=;
	b=5d43F9rRyMBUgZWhRNGS2Zz2o6duc+/oqoTtlrp9xbe0mZY5pBPxKL84cR3Qemhg0wIO
	 gDzchmSNxC8kU7khurDESCU/M9u/gM3c8c9nx6/6vESMl5ex2pvL99rpH9x9SW6dvftEj
	 jiVScUTKsxhyOE0nl55OM/4FUhVmDCCsnqV9pk4pHEefYBCAobvOpP0M0+3grk9ws0Bxu
	 tgZ6W/wj73wrnYfum9Y/v+1hs3NOBVZiZFPXzmlkzdqfaAWqlKenk55MhBCBcGLb0w9a/
	 sUdeXHpvBHl+X1LpSHtA3zEndIGopikULBWgzZfWj8nxiCis7lRmyGKXkbRye5rtTgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpfokRPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB68D606A680;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpfokRPT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920332;
	b=NmvegKpSiJl4d86K9NRcA+lSeujBElIiZs6uMrCNcpOKjoGZboT/zp8rCiJpAX9KROpk
	 FX6dZ3++EFMolkTWOarG+GVU4PdauunCrD0kY5EfZiGfAfkbkfYHDB6ypJVoS+xGru0GR
	 9Zk8rPNS23CnSENXqbbhEHeTsDpLqhCcLoSNcDVWxwJbZFALuD/qZdzAGjAGjPXNPbGZN
	 gwzaCDT5aFuC8cwnsddeovTWsh+y//8mr2V7aTXqjLAof3DwTRVrEbHdxQYV31uWRcRpq
	 EAvopc7vdq0QRzWtvz7aJ0KIB2Eufxesh1BAnoD18fsokw5jhPBZ0J7grEw2mjaC9WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920332;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r0nYvguNXz22DWRS5/LnvfRwSoZJVstN5bguWsqKLpI=;
	b=cMzp3eDYO0JS2dgEycbsPs3yciddvJBvoYipmhBDaFOBv+ljsxk4xtzwfLRGJgdX3V2A
	 jLJtmCzyzYLG4WxGBA1qqxlRCPjb6+m0UB9EC9kIn8Stum3WDRlahEEOAgkqu/T/Ol8eA
	 f+d89WYRixwUVUEyrwXhkNc76IRzD51U+x4Cwqxprd9V6mF1AgqJV3gAckMVr19fCcTnm
	 6l6eixvz4W/XT2LRV3+m6N5DJX75kQbKP+GI2dtnAu7HW1U7UTNj39rHJuxodhHAnosQP
	 1QSJQgDzIDY0KU74odRqAh+m1dGvj/1PjbnOylUDrpiUB93tlfN/9V9/ar1FLpjjw/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20D901F00A07;
	Thu, 10 Dec 2026 16:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920332;
	bh=r0nYvguNXz22DWRS5/LnvfRwSoZJVstN5bguWsqKLpI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fpfokRPTexdNiSyNz5l9fZu5hHGxclSFPHshgkCbJuQsfxcdpaAVtc0KVrH5EBX1H
	 sJMpbuUGiPLJdG4cCMhWuKhpNXCUhPCJ9EdRWb24SaalDPiTnTtBpYt347mwHYoXgO
	 y1npek+9QDvXJe7hKeYxKf5SKYySOk5cMe8AiAQJv0dvCFeuUJHIytJWLV5O3d8GjO
	 pThhA4GFrJQHHu8/vcQUzVEyOv7kXp6Duv2Yv07tsbbLOM42Dwitj/CA8WqUPh0eIV
	 z9MMU5iFf9ByQ2H/YTo9/Pb7jo2023o7aXyVw/ME5V1BWXV9mwdJeOf9u2LUSfTec6
	 lMXqVp0APVNew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2CC8521C5;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:09 -0300
Subject: [PATCH v2 2/7] ASoC: dt-bindings: Add the SLIMbus device of the
 Cirrus Logic CS47L35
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
Message-Id: <20261210-madera-slimbus-v2-2-dab7c9fbcab1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=2740;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=ByB0rN3fssI9DfsVjltMvPjLY7pwiYb+yknBbjMIDTE=;
 b=T5t8YpKeEQxpsdfGf9OqHxSEyVBpbr09A66xrlo81yyigLYUKbxJnCMtLtXglLCIlc1sLQ70l
 1tTWdI8JNthAxeC2o/yL+1FN962RqDSVnVl+Rre86up6WOzWyKJovK5
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

A Madera codec with a SLIMbus audio interface is a device of its own on
that bus, beside the node on its control bus. Describe the one of the
CS47L35, which announces itself as manufacturer 0x01fa, product 0x6360:
its generic device, device index 0. The codec's node on its control bus
refers to this node by phandle.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
v2: the schema fixes the device index at 0, which the text already
said. The message says what refers to the node.
---
 .../bindings/sound/cirrus,madera-slimbus.yaml      | 45 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 46 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml b/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
new file mode 100644
index 000000000000..87211549d42e
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/cirrus,madera-slimbus.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cirrus Logic Madera class audio CODECs on SLIMbus
+
+maintainers:
+  - patches@opensource.cirrus.com
+
+description:
+  A Madera codec with a SLIMbus audio interface is a device of its own on
+  that bus, beside the node on its control bus, which is described in
+  Documentation/devicetree/bindings/mfd/cirrus,madera.yaml. This node is
+  the codec's generic device on SLIMbus, device index 0.
+
+properties:
+  compatible:
+    const: slim1fa,6360 # CS47L35
+
+  reg:
+    items:
+      - items:
+          - const: 0
+            description: Device index, 0 for the generic device
+          - description: Instance
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    slim {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        codec@0,0 {
+            compatible = "slim1fa,6360";
+            reg = <0 0>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 4ce4a9725d01..e706d4cf38b4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6591,6 +6591,7 @@ W:	https://github.com/CirrusLogic/linux-drivers/wiki
 T:	git https://github.com/CirrusLogic/linux-drivers.git
 F:	Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
 F:	Documentation/devicetree/bindings/pinctrl/cirrus,madera.yaml
+F:	Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
 F:	Documentation/devicetree/bindings/sound/cirrus,madera.yaml
 F:	drivers/gpio/gpio-madera*
 F:	drivers/irqchip/irq-madera*

-- 
2.56.1


