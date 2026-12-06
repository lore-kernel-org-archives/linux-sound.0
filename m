Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588968;
	b=WxzYclxaoEGHC+gx4HCTLEwNV1LiSRIwuVDMow8LRf6RttpzjfHCGPINf8pJ1Ws/6kRX
	 wEBbehq6UfDiOPjYoSF65d4ZMbq4sB+F3Il46EEXe3OBm91Qr0PJlkWFALeStY8mLc9L/
	 6DrL5x62W5t2mik51e+++9tP1aLInZPAf1HF2dZl0iCx3SF8SybIsOqEVr0eZG/+P2jdm
	 wklvJnWMEXtLmHr7GbHlxIj6zDnju757MVSBJQCY8Do3+sAzS77oXqJ1zr3ytD8kUBcf9
	 Ecw1lYRu5X7gpDrw3XVZ3k3UDne6VbaersykV2ahiSRHC9UimcDHorE6gGNs0yCM08A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rCnQq6gmAUk+yprQ20Dgn7fnkCodbRCzV0Mi7pz7Wvc=;
	b=Cr0LMviGNGfLPP/W9uIqVRiexU3Vrja3NaaVMvvp0UXUaGAs1Yjoiw0RMgnWh83rNsrp
	 JW06bMUcip7snaFI7fdL9Lji6wDF5W3PpN/H+XQrjE2uTm4UoyWBIvjn6E+fF5yfZ7X/G
	 oWhnFurmaJhNanaIgV+7NmwSPrpwa251TnliNP5zol8vHhIiwJm2SNGsAYPJddz+HjZmm
	 swdIaaXdfLerlrEOB9hYaYr4Pjjbdkd+hXUh03EvZnNnWXDavxfY+1zB3W2qNQcMuctxh
	 rLjfO2bkJEJf1PM8T9CT6TBHqX4gqypgK3uK9RzkBBByY/AWQP1YvD65OuFG/47C2lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bBmwKAU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1C7606A322;
	Sun,  6 Dec 2026 20:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBmwKAU/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588968;
	b=Uj/ZhQXSGff+5e7f3iq6Kfj0KWzVbyAkt+KKbf77weM+/UeiPzNdRX28SIsr1uohmzZ5
	 mzcXaDzTiDwBGZKwJMCrAUUz3UC5v0wUtEmAlHIO2WaIcjQ2bbdVTbfC5MjNWAiZv3vOn
	 2DCMagkgS1MsLwvWzwk5DiLtjZHkdygoAJIcvMQkXov0uBqjbWa5c+e0BoAFY6Evw2/SS
	 azrm2/ep3clyEqvs34fmMsHS0OiTmTySAD9jEpFnmDmbXYqYo/0/d2kumVHMa8xjU4ZrN
	 huMRfkmSA/SSneKRzFbKDdpUUQp9SkdwWNMBeGJt08qn1TCLDNfPsrCv+HEkcbu5XNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rCnQq6gmAUk+yprQ20Dgn7fnkCodbRCzV0Mi7pz7Wvc=;
	b=uOIz4LsTNnYFEFjCeRerQL7X1R6u8oGwy+3NZYvl+ABwk8WCmGnkU0D47OKa0CDh5Y7G
	 vw56v8EPAFeEsHpGDLmnkfalhGLqpb2ySJnytY6AhFbr7Puen8JWDaxQs9EFi6wm6/k45
	 G4KjewV/rpXjEwWDgfgnbS1HRDa4PqJgOx7cCD8imSEmUD6CqaNMPSXHUHi035JUmNKCH
	 arrO8y306/7pwX9bYNK7v0ginLOTcnbEcHe+QP0783/k+JB7T46BAjGKVV0Tiskgp7yne
	 yPeYS6IQtafNHU+4O1otEpd9tnX0SCqGoyVfBxDonFjldwWLjoxZeYWuHpxKSfLqNuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F7B11F00A07;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588968;
	bh=rCnQq6gmAUk+yprQ20Dgn7fnkCodbRCzV0Mi7pz7Wvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bBmwKAU/SSvUWlppAVnYYVqT2d8F9UsEEL8sH8itpXZgvjc6VzOSH6k2b3Tw/mFRg
	 uiwtwRwKO7MH1tI6B45T+SdswIArsLcRM07ApyvK+y/VN0xgVFO8Cnq2ltRsfclLrs
	 SeOgm0Ihwx7EQinIwdZayw3jkR+MNgBuj5rCahG5HH4QcKYuA+bR5U4l39rrAcovOL
	 ITZWnMO7XPT94/Of0m6lLhxmSM8Psdzw1QsTKcPpkMZKNRMYgbIK6HJWtRrELAJCym
	 AEAuUr93cEY5GHTlwEyFhkHPQElE0QsUbaZjoVgxPEQK1ep8RGL7d4+6PZCr8d1Frz
	 sxvz1L0gu2Dfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D2AC50930;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:29:25 -0300
Subject: [PATCH 2/7] ASoC: dt-bindings: Add the SLIMbus device of the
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
Message-Id: <20261206-madera-slimbus-v1-2-0ac48aaacaff@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=2412;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=1s3OQjO0Y4ttIYSsqCwIC+xTmcbR62nciRs8RW/BF/k=;
 b=uzDdHvne4u14mnIDI6JXG5U2vEns67N6wZPzEtgrYCpNYHw3HjZGnLglncRo3aXTAjWVV3ApO
 S5b/5IWgwIJB+kxMR+vZV/aY0Mpmmgm74w0GC3g01whUeYruVBwLrq2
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
its generic device, device index 0.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../bindings/sound/cirrus,madera-slimbus.yaml      | 41 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 42 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml b/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
new file mode 100644
index 000000000000..6dd4c828384d
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
@@ -0,0 +1,41 @@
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
+    maxItems: 1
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
index bb36b126e531..9e07bb1072b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6575,6 +6575,7 @@ W:	https://github.com/CirrusLogic/linux-drivers/wiki
 T:	git https://github.com/CirrusLogic/linux-drivers.git
 F:	Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
 F:	Documentation/devicetree/bindings/pinctrl/cirrus,madera.yaml
+F:	Documentation/devicetree/bindings/sound/cirrus,madera-slimbus.yaml
 F:	Documentation/devicetree/bindings/sound/cirrus,madera.yaml
 F:	drivers/gpio/gpio-madera*
 F:	drivers/irqchip/irq-madera*

-- 
2.56.1


