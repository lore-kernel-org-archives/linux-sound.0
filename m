Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859649;
	b=JjH2cFlzwGbNRqY2vw1LzVYynigl+EiqR4s5X0GWbe1uoAup1myCE+anPARHUF4aGlvL
	 3sLvb/tYFLVGKCv1b1H6TCqrxvmmvkkzYVEcSsPxOwwwseDCy1hYySiOXTKW8s7HWpgnq
	 fxNU/x+IvBySnAhrlpZWfDfubUM3R+8f3yG1zxpKAM0AT4sZzRy4fkevINrwXX+2nd7tA
	 HlNYOzfO6qAKp8mwjLpKt4P8ffgXiRnKkQZCU6PYe3Z+nOgt+5eSQ/f8JncJUWd0o7UYc
	 5Vof9sEJzWbV8XI42mleui+eShRQsIYSyYPlBB2rG8AW9BWIcXaiUK2N4YDybVouFZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859649;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSHihXzTdn7rgz2BdhoMZ7a6XeXjrXVY6lDxAQS+TSQ=;
	b=e9bRXuts4kb9g0TDMrRAfe+Dknsl1QL8DRIIGGoMJ7s9RcgnkWNiyIbbnLUrkyh1M55S
	 Yf2N8tJknaYWdCoWmRbjD/+muVww+faRDQy38WvlXZN8kOve9P7zfLsNTjlGlzt9iraFL
	 EJzDeHbCXmRTqO6ZrjB9pxFBUJrfCbfbX3sukOKkI8gc1eaNedbzsdpbq/S3g942Gq7Hq
	 o8WgAoeYsYyKFDHiHcXaKNTW0O+dD8IpYR6JCL0pnuJ64llJof+NXWs5tSPyrh+M4hwYp
	 X7gjUA5wC+DoYgTzBaeAXzXBqFsbx1sxydKMADQgDA43PavSqzt6UQJOUg9nbOgxyCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hu5T/56+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B104606A6B9;
	Mon, 21 Dec 2026 13:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu5T/56+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859649;
	b=Y4Y4MXggrwx+nHfC6rK+FjfwyEgxJrKiIE6/M0dMJ9a94x4uj32IVLVv1ZePUCyXjaam
	 1uRwkREgSdM4jjHK1eU7MYVqzEKrukF+GGW3/PED3CPaQAk9EIVHjgdXE1oSMwiC2pIEO
	 rHwMydIXrd5rnKJ9JRQqNHwAilSg6ut9TcJhlcUeXcseMGNA6zsItMwpP9C5aidqiiD2m
	 LM6FIhqH1w1A4Ta61hUHpvelMorh5k1z2v4jKKmSciJKYMY1Q1lDzVATvs1jvbMZEvAGW
	 fkurbQdNbCMqGopNdIZKZNnOroDQ/nA+a3qnBmvjVPlNhYdcrqp9V86NF7I6wHX6oig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSHihXzTdn7rgz2BdhoMZ7a6XeXjrXVY6lDxAQS+TSQ=;
	b=x8SmpUSFNmgkjvwQ2Z6kW+NvdOOsxzrRXeVEGHIZmI6IK1SMzHSQLR3DGYfle3H84YS3
	 PJ+rACLrvKGKFNp9zTh8LokCjCSkzWM+RyvAUGb4uDoXjfNv/OwKKQad0/Qg0QdmUlSry
	 0l1VGHAuQq7n+9qdEPY98iNavnxaRj4998BTNYkoVzmDnptXjCFZVAWwdFBrdJWxy2H5j
	 qULemXB6gQqwYxbzHvi5TFF8GrrkHrJ01SD+UIIaPDa7225llAMLkABKsixbWVhlqSH6Q
	 w+NnmXeGYmwSO7xJr+L493CnQMd1y+WEuM5ItgZ7SuclSTv4dmz5XsC/F8pcmdS5VXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 922EC1F000DB;
	Mon, 21 Dec 2026 13:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859649;
	bh=xSHihXzTdn7rgz2BdhoMZ7a6XeXjrXVY6lDxAQS+TSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hu5T/56+YedKGVfVg60cGHmpOVuKUIyrtph7aORpAAcDxP87grRX4Oj4mS6gd+Hv+
	 R++Eh5vajXIJSItirrA2xTfPyABntpS/gnY8T8+1UEuuc8uzV6uYBEk4UWgDIb/hDg
	 L1qHoPoaaz1PApjywk4dmB3x9M5svZuKRpshSnnyGdiifg1scLTXWfcEVI43XclJHY
	 vUTosMB76Ic4p7ecPoJaBUMhU6X4jL4a2Z5I/e0AwigcNYYj8ixiNLQw6vj34XtWGB
	 d/MVpOPqwOEpgxww3ftB4iG8S2/G9w9rPqDrzzjqGxYQ9XGHvCqKL9NekobCUSFSIs
	 anEHapEqlOrsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 237CF56282;
	Mon, 21 Dec 2026 13:27:28 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:27 +0000
Subject: [PATCH v4 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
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
Message-Id: <20261221-asoc-max98505-v4-1-3acdd3927c97@gmail.com>
References: <20261221-asoc-max98505-v4-0-3acdd3927c97@gmail.com>
In-Reply-To: <20261221-asoc-max98505-v4-0-3acdd3927c97@gmail.com>
To: lgirdwood@gmail.com, krzk+dt@kernel.org, broonie@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859646; l=2210;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=jpHRwWLujx6gGnMvsTxckRj/UkJ8Zin+Zyq9sX+oB3Q=;
 b=Bo3v/9laPotM6i5jUa6Y0U0bfO3O7uEyCVOBKtJ/Mk6+vhw9sMVS9Ci/+v4nAnpFbs5mIhFkg
 vhCg6WVhPL5B9GkvN8is3P0GkNYkaMW4UTf43MJ19nxfuJNrdM7kY4N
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


