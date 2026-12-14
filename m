Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284969;
	b=bPgIiWHCisChnRRoLBpLLl5v9327eaUz228pA89HPsf4Xae+hjmZBhl9xskALNun1egy
	 MvpqIRNwvvjsqXZKilpxmvgpAqjKef4QnGUAXRmy88hYIIPhbz26Q1n2GdnOF2gL6+wnj
	 d73VIl7MWOK2yiq9D/e4ZZmn41MsowmHQfEWEVMLYVkSKa7NggF46mT6zIfCSppTQhKL3
	 KU2gxfachPbT29xeA8fuqdn8Pz3GBFtPsDkY4FU2qJ8YZ3ohclNY5meDkdc8ajOZUWigz
	 5TdRVN9xUju/9pnqZRi5FHuRQ8KZBoO09kcq5AViBkv60qF/OMLrm9U4wxecoKJ8JYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
	b=GgYPHvWw5Qp/Lw5uULWSfr7cqatfhoG46gXWTVpDmvT4oTY/Ax47eOLaHPewrHwttwpq
	 ysyUUwKHY3KTcGI+1DfUx/dJEoznoaj4YpCt/ciQeBCxC97IlrwdeWmANYP1b19wGfxAu
	 Eu2vmIFVsZpCst65dCAAt1Om9aw29py0vRiCmaghYm9LBmwGfFrTj5iAB5Sh3CyirxXT7
	 85G4Z86cJaMrQgpLHKqLaGLHuEC86sE4Xf/SAglbvyRdv8so+pnDWh1qsp+SElJauzAlj
	 G4+jKq9dvZcewZ+VuyjJipiK6z40tKbEedJejqoPOjzN88/+jtbVcivHyJ5+sI3nchQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807CF606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 21:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c52640e8b95so18745966b.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 13:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284967; x=1797889767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=bMizRalfGxRUeTAtT2qjGR4WNv3WvHAa8i/eFImflYfHvrbEjFMaE5rDToxKNXP/vk
         NXx0xlxe+QZm8bK+9lMLoER9FANv1vUjzitQDBHLkV57o162F5UNoZRePsF9jW7oDX2V
         x1ClA6v4Z2bzY9xdP2CWr0tYtaolMpJO1x/7omU8PcmVjXDXr2A4SioCLBK5ivwbMkxv
         strniOvV+1IvMtw3ejtmcCXXbXE+ilqRsgO1QUqF6Xozx3BRHdwopwTuOOfezfAXJvGe
         TNTHsDHT7vOk9V6rEATOLL397rGrxXCWg6KLQG+cilRtbvL9/3xLNYv2bw0b8No5Zs6n
         JzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284967; x=1797889767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=djbfKX828issRcEsWcZhwtuVX2RJrclGFexxzkTPOMouJVOJMbpv/D328+KzfagaXE
         AdPyLVdIfrIV99yAeQKwicjKQb2HbFnfIwaGXRnr4P3VPeMLvaggUoMLIpOcLl3j/CXX
         sxujbAjoyuPgzt24OwKxQvTYjZrxffd2GwKTsrmU86t63eEms/l1B3SooJ/lCJhGVslc
         D3D+1rMwQT8wIjw2UQ4mB3+GzPtrevCe2KJBxMS0OPQhRjfQ/wD1ut6N5xeXHyhRDVd8
         R01U5kd2aOiw1g7bHqHZHnN1MIshurZsQJjimEZg/V+C0GHnGteYabVfQRqZsukKNB9t
         /Ulg==
X-Forwarded-Encrypted: i=1; AL+hErFhyWO40iF9KOw5rocrMxatjtseifexalkkvGvyFiBCPT11sYQyqkiWfe0eczZfzmIZGzVkmGMso8y2pg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZDc33xC3tJqHJfX7MghUeZZ9PzxYBhxCAsWgP/Q5jpWOFlt4i
	hUHviOk9jfBccYDZy04OcxAuZTLuywkGhNCovD+gTiAYSf82f1qSwfm6
X-Gm-Gg: AZFdTZeAVMPnr0nvfjVHp2EWzM/Zoiaq5LWzvlNpHpw3WTBpc+i2FANgCBFS4o5aa21
	5HCYmc24P8ybsQEbk74QZeeKpo9TUPh/ffKKIuCA2/qZblzrNm4xROpwG6IQWTZhDIX7d70GY45
	VzTIM7aojHo24Ta078R/V+XF+o1aZt7WgPgbAU+YJWFqvw+nSgqk5amRAuzaM6Abgcfu2W2/D+0
	1sZjRU9xhC/r9rlKr890NpHO60pX4pbz1r3zkh/GHwWSVCNvmqvwXBJYG0sV5QITWQEPgAiNus1
	/Q0rzqwEPxnSN2W11o26HRnT4eb6QLzpXCEoq0hEoFVpByJdA3pt2pMKjrC5UGeEIUM+zb8GM0l
	MDQgpDUven0n+dMRRLRsY+ARrBLs/dIKsVQd1KXbUgXq4rTk9KvIh6+NR33NmyzedL2W16Wrbqz
	x51VWzJ+3NsnIxTKx75KxpQmLz6vKTs4IflbJB2h+J5j7yqYlb+1gvN95y6Bg0yiSJ2+2nVJuCJ
	p6sWGLMwbFPWq+FEt2DPAa+3s6Qs+7t/h5vJ7KQB8xqqdEh2W+6hS4gbmWPmkyCx32DFqraUM4z
	wVvV9LbHF/dNBuTjFCPA/Cy8jqv3xk/zy55+UdDvmN0WKC9yPaXhRplpJhw1
X-Received: by 2002:a17:907:72cc:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c55f399d38emr510029866b.27.1797284966663;
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
Received: from localhost (89-68-83-101.dynamic.play.pl. [89.68.83.101])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ccbsm230992266b.32.2026.12.14.13.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
From: Michal Gagos <michal.gagos.dev@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Steven Eckhoff <steven.eckhoff.opensource@gmail.com>
Cc: devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: dt-bindings: tempo,tscs454: Convert to dtschema
Date: Mon, 14 Dec 2026 22:49:25 +0100
Message-ID: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Convert tempo TSCS454 audio codec devicetree binding from .txt to .yaml

Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
---
This is my second kernel patch, feedback is welcome.

 .../bindings/sound/tempo,tscs454.yaml         | 57 +++++++++++++++++++
 .../devicetree/bindings/sound/tscs454.txt     | 23 --------
 2 files changed, 57 insertions(+), 23 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/tscs454.txt

diff --git a/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
new file mode 100644
index 000000000000..a169e16bfd17
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/tempo,tscs454.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Tempo TSCS454 Audio CODEC
+
+maintainers:
+  - Michal Gagos <michal.gagos.dev@gmail.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: tempo,tscs454
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description:
+      Phandle of the clock that provides the codec sysclk. If not provided,
+      the bit clock is assumed.
+
+  clock-names:
+    enum:
+      - xtal
+      - mclk1
+      - mclk2
+
+  '#sound-dai-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - '#sound-dai-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      audio-codec@69 {
+        compatible = "tempo,tscs454";
+        reg = <0x69>;
+        clocks = <&audio_mclk>;
+        clock-names = "mclk1";
+        #sound-dai-cells = <1>;
+      };
+    };
diff --git a/Documentation/devicetree/bindings/sound/tscs454.txt b/Documentation/devicetree/bindings/sound/tscs454.txt
deleted file mode 100644
index 3ba3e2d2c206..000000000000
--- a/Documentation/devicetree/bindings/sound/tscs454.txt
+++ /dev/null
@@ -1,23 +0,0 @@
-TSCS454 Audio CODEC
-
-Required Properties:
-
-	- compatible :	"tempo,tscs454"
-
-	- reg : 	<0x69>
-
-	- clock-names:	Must one of  the following "xtal", "mclk1", "mclk2"
-
-	- clocks:	phandle of the clock that provides the codec sysclk
-
-	Note: If clock is not provided then bit clock is assumed
-
-Example:
-
-redwood: codec@69 {
-	#sound-dai-cells = <1>;
-	compatible = "tempo,tscs454";
-	reg = <0x69>;
-	clock-names = "mclk1";
-	clocks = <&audio_mclk>;
-};
-- 
2.56.1

