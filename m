Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437222;
	b=gb2UUlR5mIwe+FKrelmdf7nhDlYsFNAKPJqUe5/Mt9UM+7fShyIJupbW3WrUGMhC4sVN
	 ZZyMG/qAz9niUfebFDTpHmK8ze+fLY9S4xrDQSbvY/vxDlOkGxpXqdQ1PqB+Flk+Hetj4
	 OBiunM+s4NRM02HKB496pz36un3N4Qx26cLXWuyAtcaUc0IHlri7ReAhMo15xKJ040tke
	 4Yhy+KEpnnIj/fuKwydXu14sJ97w/bP2U7cfNOzPbUBsb0OnVo70WcSqljR3INN2dRgcD
	 Nmgh+nmJ6RSnjz27+3rtgrK8p0/KUuBnp5QEErJi0pgIbL/P++3IhofAomDwfSVkvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=pLGn3jz/c+Nn4a4xaOP/Sro3/hsvd0UQwYZb/ynFY7o=;
	b=sMcuhTB+O2/r/JP/lk7wf1lJ3CG5bblgGNqSRMGNxovZSxsH/ztaO1JUYXHS6xbnaf+A
	 ikwOS8dGbARwnpYSvgeQENyTLbrJjT+trH1AtdISfCkpn44ITTlGaIXuA3dsqjPDNIhJy
	 e3USmpLeo3jupI4Pi2enzqIvoSlFgSFp0lSHSN3ZVyIkytYbO98hfTyjtgFIZawJs+JZv
	 oqB+eKkdq/iD3iKSgcM1duJqd+WUus/JOyFkCWcxopEuOG9nATo6styNU6oRdDWCW340g
	 +Tf43LiYygU+d5lvUVi3QyHkuaxE371Uec1GqZv3ep4yLGx/w5Zt3Q+05D6KT44G4XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ob3zrOIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13973606A324;
	Wed, 16 Dec 2026 16:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ob3zrOIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1811F01562;
	Wed, 16 Dec 2026 16:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437221;
	bh=pLGn3jz/c+Nn4a4xaOP/Sro3/hsvd0UQwYZb/ynFY7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ob3zrOIsmB99IEjnMGQgIoMK0YC27/AtV119MrmSnYMFibQl2ZJ7gaEL+udv7/Yrf
	 eoF7kgU0QScm3PjcfJc7ifZKsF7o7RkgSL8kCWhRWCNs4BzFtI3N0EAsnbZphQn/bM
	 s3RShfIzB/1ZAssW6ZEz0ZP9yo1bp8jfDZ/omsrag4cm+ez3gEO/L3hX4OjXZTBwgt
	 wu53PEhfu1LI0Ny6o+5CCw1OUlIEL96AJ0YAz2gjTBHgDcZ65O3Z+FlbnszgPy9pKS
	 krSEcP3nGtKRXQnGmemBYEF2PhCRYarC3v5GABNqupmHuHIltaLJIu3DjPKtynyfBx
	 vK6NVhKuqxNNw==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 3/4] ASoC: dt-bindings: audio-iio-aux: Add gain-ranges property
Date: Wed, 16 Dec 2026 17:06:09 +0100
Message-ID: <c11466e185d4588b745ae9f1829472d494144ebb.1797436020.git.chleroy@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3091; i=chleroy@kernel.org; h=from:subject:message-id; bh=sR/zxXlndbH6J6ZxCRDDB8JpLLapi7uvAGsGX2+ycDw=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWQrbft3MKJgVvO34ye6HiQcjfJ8rKvvyHXO+dLFJ8cLm mYv70142VHKwiDGxSArpshy/D/3rhldX1Lzp+7Sh5nDygQyhIGLUwAm8qedkeFjVvLB3Z8ERFqT gkV/+x+6tPTHr0vby9/tb3S6u870W8Mbhr8it9ewpH+5fszhw7/97g6XN3qXC5cw7xF/7bgtyPu gwFFeAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit

IIO raw values alone do not describe the gain of the audio circuitry
controlled by each channel.

Add an optional gain-ranges property describing a mapping shared by
all channels, using signed raw values and gains in hundredths of a dB.

Document range ordering, initial values and the restriction on
combining gain ranges with channel inversion. Add an example.

This is based on similar work done on simple-amplifier, see
commit 04a1fe8e6582 ("ASoC: dt-bindings: Add support for the GPIOs
driven amplifier") and commit d25e00ecd5c5 ("ASoC: simple-amplifier:
gpio-audio-amp: Add support for gain-ranges")

Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 .../bindings/sound/audio-iio-aux.yaml         | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml b/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
index d3cc1ea4a175..91e645056592 100644
--- a/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
+++ b/Documentation/devicetree/bindings/sound/audio-iio-aux.yaml
@@ -46,6 +46,34 @@ properties:
                minimum (resp maximum) sound control value correspond to the
                minimum (resp maximum) IIO channel raw value.
 
+  gain-ranges:
+    $ref: /schemas/types.yaml#/definitions/int32-matrix
+    description: |
+      Gain mapping shared by all IIO channels. Each range contains the first
+      and last points as pairs of signed IIO raw values and gains in 0.01 dB.
+      The gain varies linearly in dB between the endpoints, with one control
+      value per raw value. Endpoints may be given in either order; ranges are
+      exposed in increasing gain order.
+
+      Ranges may be contiguous or have holes between them. The first and last
+      points of a range may be identical, in which case the range contains a
+      single point.
+
+      Gain ranges must not overlap. The endpoints must be within every
+      channel's raw limits. When reading a raw value covered by multiple
+      ranges, the first range in increasing gain order is used.
+      The first raw value in this property is used as the initial value for
+      each channel. When this property is present, snd-control-invert-range
+      must not enable inversion on any channel, since the gain mapping
+      already specifies the direction.
+    minItems: 1
+    items:
+      items:
+        - description: IIO raw value of the first point
+        - description: Gain in 0.01 dB of the first point
+        - description: IIO raw value of the last point
+        - description: Gain in 0.01 dB of the last point
+
 required:
   - compatible
   - io-channels
@@ -62,3 +90,10 @@ examples:
         /* Invert CH1 and CH2 */
         snd-control-invert-range = <0 1 1 0>;
     };
+  - |
+    iio-aux {
+        compatible = "audio-iio-aux";
+        io-channels = <&iio 0>, <&iio 1>;
+        io-channel-names = "CH0", "CH1";
+        gain-ranges = <0 (-600) 3 0>, <7 600 4 300>;
+    };
-- 
2.54.0

