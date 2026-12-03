Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302059;
	b=gPNtGp19pv9nzxQ0t1WLASfcrPKsFYdzCH3rG6Jod4RXKmIwzUVs/doYIUPwUVqtMebS
	 KoimapNCsBgFuFR00UzlkJtYbht2YjpMxm5cz06hMT8PEnJxcBXNWJmU1wOqSboawrzh+
	 vgvzV/IClOOnkSnBqxRyGG/Mx72iE9ndBg0sgcjAT7L44H2DHcBmRSvlM38LIMA4/A7Ir
	 qiREDvPtXiu4VfNSpROuyl08Ni8Jc2XzZRyYttU6MP5lA3qaWUM2dL9rDAaeOl5bNPf+2
	 gF9AjYEYQ718i3dCcKrSBs6eFijw0UIFPr109vruuka1mZ9L8ZTYR2g9Kp2C3CUuVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
	b=mDlbU+Jl7vptnffe3RcfGAPjbouYryZXXdYln7jLdoYQC0mBQZh7b4O0rVHcz+J2cc80
	 pEvz1zUG4kswUtPSEJ04NdQ92d/szOZxl9R5RMjl2ob4Y3HILiLqzKL8swLvitd6XLhdV
	 W9DvhF6SHYkllW4rbENIAgHG1k/D77YxImQSahjUU1hNZSgoF+zp2wW3cZyruvPzdN2Pq
	 XmE80LDLnkwvN8w8G/xBjjDbTIp80fomMrxZyMfqmWhWaKuE4C1IByv/Gm9EDz+l0hh6h
	 /3/6XM2rs7GCX0hCuXXe5yBAEUStMbwDuFtfgcVxi6aK8lZ0+g6BviACS3mpx3Lp1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE2D606A33D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE2D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so12424880f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302057; x=1796906857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=QbHilXLONQLjiuIJtGMvUGoYM8JIfj8qRYd+RenAxJpgbHyq167aP8oGbFy6msZ/6d
         NJOZK7rbuxYzptoDCYhDkD7eLYFH9yUFaUwMVzJxzBouRA3fADEM2hu5XpmXa6nDnRL4
         4DtWmEWegKA7Ktsp8G/zv3kwdaKSWpwC/4YZJgfrckwEwxceQgq/ZLxBo5555aEJIjYC
         lxD3xiC9Vs8r21J6dxyFen7s6A9Z4nYQqE8ovpkNPIIFuW8hlm2SHzEuGlVsnLHFTQMo
         BxT4H9n+J4n80J4yCOmC63x294VGhnURipyZmVOiqcSOMP/+qb88aYxF9+22hFCRRZ/E
         Pbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302057; x=1796906857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=RF6CqgX8idqC9Yi9idhUMoZphLMOT+ckEqVEleW45XUsJY5XzcviXiMGo4Ju+c5a4f
         1iNktRR+vpFjODg1kUid21LGLm2q/xC1UjzPP3ZtYYYhoL/DN294xYZtIjkP0aJ9Z5k2
         1Hdpg1Xyh0f0yOozeB7dBQxKgvfVaK7KKAB6iJQKrSjP5ip6HuPmm5MQVLGfSDq5JfXQ
         6SqNvT1Endi14IYfUjIk3obbJ0VOMlbNiR6PyQ2PE5b9Q/53yf+Ykw9bcuS1GOF1zNRY
         Uleb5f5sjNZ1SbwkNdH6tNI9ZC5U3/7JpxtGsDjYu1m4PqYsRjCUHJKOnBMY2dEB4dMK
         TN6w==
X-Forwarded-Encrypted: i=1; AL+hErEcE2HeWMnW0CXGpPi6F31nxruLg9m9AtrZJQDUi3fYQHOor2qHyh2bt2VtmZv1styk5/3rbtT1ZFsJcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUXkanSNJUTfNGaMkY0JjobQfH/OH/H9p2eyWhkARm/qD3i30
	/bXBPxkNQpRSd/p/9xsotm2XXtWOEcpnamvOOz7lQU9BblPAz6wRMvrI
X-Gm-Gg: AZFdTZd43aw1S/2vhCuUjDwVEyokyqpfvnJbpyMWvSTeakG7lxKAKG3rKZgEm3ymuBN
	bUS38su90XW83X3YVTIc1d4adfOG7IwbCw8FW9gczonxMYc6v76WGVc87bXljUjls2Fhz78lJ/6
	Tt5wPVDYVQ2xbn3rzexSZHY3bZ6sAZEiWs+IAA+NxcdWNhUgqbvLn6SPAkx9kIPGB2v2/rG2RSi
	Fa6VGrFxH+l7OHMnjBTozO5+Lk/TubylYqgyr5KKUq7mKCc1rGiE5ku/xXkK0hL7aHVOG1uC2cc
	MTIAy1+GAra2010BR4c0GuPwb2VE2SmKV4fnC+EbYg9bYhRNe6rTiYT3Ajq2hQYJx/o8EBCfyiR
	eVrqVuHVQUWckgK6bKntzOWfvr74UbYTpBRPcn+t0kQug4CGacVu1R7cJzIMoawgilE/rzCOOyt
	aZ3uzFNPkyl7hRCjJ9pKW1TPbp+v9roHAP19/JcmgdvnXIztTFo/bbFyj7mWa/clOM8BPD0X23U
	4ozDrvcOGiXiI8qzQsmuhA5BLij3qPEGhimElslXH4Fsu/ooHA0KMBkaM6+4KJAAcsqlbOWgR0A
	y1AbXpjyRoTK3sYr3RrX5y3Hp7qKxyeox2ek
X-Received: by 2002:a5d:6f0b:0:b0:4cf:fa10:2d31 with SMTP id ffacd0b85a97d-4cffa103183mr2668720f8f.25.1796302056597;
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 13:47:27 +0100
Message-ID: <20261203124733.2101884-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Add the master clock input. trivial-codec.yaml has no clocks, so move
the nau8810, nau8812 and nau8814 compatibles into a schema of their own.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 --
 2 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
new file mode 100644
index 000000000000..285dc08ab289
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/nuvoton,nau8810.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NAU8810/NAU8812/NAU8814 audio CODEC
+
+maintainers:
+  - David Lin <CTLIN0@nuvoton.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - nuvoton,nau8810
+      - nuvoton,nau8812
+      - nuvoton,nau8814
+
+  reg:
+    maxItems: 1
+
+  '#sound-dai-cells':
+    const: 0
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: mclk
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1a {
+            #sound-dai-cells = <0>;
+            compatible = "nuvoton,nau8810";
+            reg = <0x1a>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..9fd2802bf391 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -27,9 +27,6 @@ properties:
       - dlg,da9055-codec
       # Nuvoton Technology Corporation NAU85L40 Audio CODEC
       - nuvoton,nau8540
-      - nuvoton,nau8810
-      - nuvoton,nau8812
-      - nuvoton,nau8814
       # NXP TFA9879 class-D audio amplifier
       - nxp,tfa9879
       - nxp,uda1342
-- 
2.56.0

