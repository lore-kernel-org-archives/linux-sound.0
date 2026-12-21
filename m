Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813299;
	b=4Oh0ryUq96M0bul1LpnciphadXgXFhDpIaq52NerhK10l0K9hqFnHauKy/tTReBMgzle
	 vzk3QtlYEr905SA22q5W+8GFupYrZzG7rkLkCXhNP3z5scJgTO2C0cw55Xs1KXnfNdeVd
	 bFbp8V4I4GbTaOTQdIS8s4FOb1YdcLJ9USZftcQDETdtJY29vKNfdkRh0AdcGAAftd5ZS
	 dOTJi57JNmPaMTSjqpqKmst8dzY4eaYXzqKk8AH8KAOKbVgzBg9WAye/d3zCnOoH/bDje
	 chDiRYTJHnDD1SRBpEj1M3dD9cA7Nff8ENIM8Er2DFztoFM4G+S7RCj+pHs/7dCFe8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813299;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	b=nLItHJxokgp7FaLQMUdmrhpWllJcGHBY6dmPAfF7Ze75me3fHTem8oinyCrY07uy+QrU
	 H5fNA6Zp6cedJ0t1Vtt/z4nMUrC9nWqP4X6C9qpOlvwBsamV4vEVJsJ4A6iiwD0iWovx+
	 GjIz6k+HmlOhqNC/9KUdjqDB4OuuBegv1oZSsLn9/cJ1Cs3TGfOvR0Kb6esrjsGrkta9a
	 SpiV6h11/z60i4/zqLMCx4ABEB2avLBAkwP8rsW/Y1O9tqEQqi134pA5EOV98Atrnlgmw
	 4YkVsShIX6/d7byAMXRb+0K5w764oCYwz9MN4I2syLDDDUsOYKTREhrayxrKgc1ydRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRLmku4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C426D606A699;
	Mon, 21 Dec 2026 00:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRLmku4z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813299;
	b=v9T4lQXX+xMTB8Kj1hEkoSwTrcPQJ8GjXvzyXfYJQmN5rB1/OKenhAz9CrFv7jG3ghCa
	 UuihC5BpCI8HvKvQ3/ug1xKsdJZerx1PevRXe2rF2ce7pJo4fB1jPxK8E9FQ9va4NU+w/
	 uPSPMCuDuydzKVEAqtkCLsWLYxMcgGqXHBS1/SPyLv5YKl70OEto3TTNchvbi+f4FmfLj
	 Pk0tsTJ6PAYzMIoATcc2BUkzsEUp7T1Qk5VwLLTUsPIeYFkOlpuIX4yGfEHDw55z89Z7M
	 zILQPV8SN9JNacOIDzpjKgRvKtiuXE9PwCK4ROBIRS/FvEUimt6GJIbC2OKa+Z2NRjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813299;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	b=hCKF9sJ3nOQjhrJkPhtW4kaXNaI0SfH5SUmPV/rUmKUGuWsQPTQnlYiL9XthICoiK/R2
	 thKFhexSfgddrI8CbvNNAs7QbxY2shfbkcj4tWf3hJe32X4U64k30OYEbAftz1HrNMCXF
	 qk+7CVOTrCC5CkCpyrAfYJZg7eY6XtcbXPRjmWfUMuMy12qkaVHQEwO+6YbKCjcZvFHQC
	 uAdtPseH9JxSKenBiMk4dSKXizOVoWvujpOwprxr0XOvDvDu1ol89DiCYWw9lJ21Sylse
	 fXen2SxvgGmk9rnPP+jJe2BqB9aeBil8MnK2qqWIdXFE8TE1Q/jjjU9bt+w7D5GDWgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E727A1F000D9;
	Mon, 21 Dec 2026 00:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813299;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iRLmku4zkG6IcUD5fr5hRCx527WIMUYceTFuEbOAuocSWPNKYTfTdPNCHMLiLc2Ys
	 UE+hCRgQdUOkxozxsjnHDkTqLKXfiiBbia2BT4giNocb8Zfd3Kb9nyH1ThYTbf/f7J
	 5MdvyLM4nDcmz/0OdrBzdFzSFzSAJT0D0/I/xCnM7zBZn1b5Zv766UMJvxmfOzcXws
	 nKW58NKyW/1TSA7+/OKi6/zJ8dsQ7Cska2vgfRML0R9R4YYuYKtzTWiVqavi/1LE+v
	 LGQNT9VfIMW+p4O4nAOkxSn94/zS6qzgLEJPsaGuL9J/Jid8QHsh9ASEZcFyRItiZP
	 xt0YHFuiOgzCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77E1055E56;
	Mon, 21 Dec 2026 00:34:57 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:56 +0000
Subject: [PATCH v3 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
 speaker amplifier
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
Message-Id: <20261221-asoc-max98505-v3-1-a27a0e27bdfd@gmail.com>
References: <20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com>
In-Reply-To: <20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com>
To: krzk+dt@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, 
 robh@kernel.org, conor+dt@kernel.org
Cc: tiwai@suse.com, perex@perex.cz, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813296; l=2137;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=gJWKI24g0X6OjaVTduGrojfdPJlQ9T0OAZUaM/Mvb5A=;
 b=WjeMqTSNGfLCyKy8GTkdFNLADP/j6iWsKYkx1jkMk53Ke6MTjH8dKYo1X83dgc3KiC2JE9muw
 GNpnU0cxThLBaKxrVVqLHrOxqFnO9usiN2jL+4vALlTF1zYS5R7LvgZ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Describe the MAX98505 mono amplifier, its supplies, interrupt and
optional external reference clock. Boards using the serial bit clock
do not need to provide MCLK.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/sound/maxim,max98505.yaml  | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98505.yaml b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
new file mode 100644
index 0000000..f25e1ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/maxim,max98505.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Maxim Integrated MAX98505 Class-D speaker amplifier
+
+maintainers:
+  - Jiang Tianyou <jiangtianyou189@gmail.com>
+
+description:
+  Maxim Integrated MAX98505 is an I2C-controlled Class-D mono speaker
+  amplifier with an integrated boost converter. A single digital audio
+  interface receives stereo samples for the mono output.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: maxim,max98505
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Optional external MCLK input. BCLK can be used instead.
+
+  vbat-supply:
+    description: Battery supply for the boost converter.
+
+  dvdd-supply:
+    description: Digital supply.
+
+  pvdd-supply:
+    description: Power amplifier supply.
+
+  vioc-supply:
+    description: Digital interface supply.
+
+  interrupts:
+    maxItems: 1
+
+  "#sound-dai-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        amplifier@31 {
+            compatible = "maxim,max98505";
+            reg = <0x31>;
+            #sound-dai-cells = <0>;
+        };
+    };

-- 
2.56.1


