Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757849;
	b=meFDq+OcCqBW9MxhGo0UB26xSYfYrZLM0ko5xx+AMxOrgejYLbTv6aT9jOC1Me9t3LIP
	 vY9koHwW6Fm3LV2UoCGVsGHEUtnOwe4zH1dWMZjgobGrL0DfOsHIr4a6TPfWr4tmiP7/O
	 dIrFsI6RHF+SHM7/XipdiIUtRzZVpaPPzV03RyL668ACWwzU48OUmZOjHnE6lZI5ng01O
	 8nhoFPZFpdxLX6m2c3RHT8azSRUUwzJF5984/4AcDDbQ1kyTEcJ0QFLVcVzEsGFWqkuC+
	 ayJiLSJrGNNnW/1LtyTVYn6hx92yR2HgrI42OPdXGE6Ig3+mXo6aFeqAuQZMG85i9Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8v5mfgWrOimh7F9aabpcPwXS34b6JjcAYRNgyy72mck=;
	b=SIWaVwju8nNM/7NfBSnvz/dnSJ7MYb34r+2KXZ6bNU+SiYS3lDzz7/dMHcTfLR7Zk26h
	 /kZle6wg9mDbqDYhn4GF8P5hWlcw2ocQVyIDJdrAdyPK/ikeYVFOwi9txUGnTVgUcwM99
	 ymQPkb+QRkFljBslTHCw5AYuG3hf/gWdq4GjD0uzAEG7xItJa+QK/SQI97skZz8qZHCah
	 vCxdDrwSs94MBeHS1G23YRE2PQPSXfiEDmVd+bJJKImHpcOqQL1ob7rvjB4ItMuk6ork4
	 L9AkccRiuaJJcAfsvHL2mi/Ou8vS4y2hMGpPlqnhXPAkqQfpvcmxT2S43uAGOi8ZQgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfpxYn1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55530606A31A;
	Sun, 20 Dec 2026 09:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfpxYn1E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757849;
	b=t2gckvpNI8Mq8U9HYcCASxQnL1jVCCw4CPbMiupzXdqGKvT/OuaZwMH2mIo1ENB/ftrH
	 Rm/QLb9MYsFRnk3KybNZPZjjiwKzw4w8ORNtvT7JzhVZKvaZcZfSx+TdpFB0kt89EsLlv
	 Ga3GxBJCXYgutcNY9I1E5Wvf2+d3u5gKk0zRfpNL+H7rqR09XocIswfxU6fnMV9iP7JJp
	 t9vjFh7eGjK/CFtIV7R6HoUgSo9EBz+I7RzlTGKu8JudsVPR5ZJQGV3cC9JRQkNbGBjdd
	 XDPAeJ+w8SAhC1EFOWQWZR42fg7wSfl7jtI0vDEnYMZ1KzmVyzT/QMPXEuPGoPRdziQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8v5mfgWrOimh7F9aabpcPwXS34b6JjcAYRNgyy72mck=;
	b=PIhbMQX4INfXuchUJnAcjQtuFKwHb26rVHnyVRPvUoRarwShAQvX8txykkcI4wczTMGQ
	 88rX2GbLLnGh23rGuTahyzQJuALyh1kbVn8Nk31VzB7NWccE/LJD55wi4n4m5aUsznQWZ
	 LAzvZAJ6fsxds/EdD+OJJ5rcSuQwx2CtFWC1zspDLXPwgNX5eo10CD2VIuMGTOF2QgkR9
	 0Wk6yBNND9m6lA+VNdIVfWQpv7hMJEB9U8TcLBSYwksCaPFG4sUGCtcb5cAQrVuNOB8c6
	 7Xzgm7Ov+4ycujP5MsY5Ilm5p7DJ0hWBwUNmHN+Fntu2sgT49meRnKqgLv/dTg40ARQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A847D1F00AE9;
	Sun, 20 Dec 2026 09:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757849;
	bh=8v5mfgWrOimh7F9aabpcPwXS34b6JjcAYRNgyy72mck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JfpxYn1ERYt307t8k99kO1IrpJ742zMDj8gGXuwGT4K2RKJB4CKdPm8ymA+dquT7o
	 ov8qdeh+1D56uccNaLi0kFa18UO8tIWzeA/kNVXtregUGEqGCMvXo5gJYtYsbWKjwp
	 heDU10Ma97P34PtBm4Tg5ZkkHPxiYHXkfYzi2HUYeKhqgmnHs1Yt7GLZGSqDViuMI8
	 oNoEKbBi/m4kQED6Xy+REtwNdtDJ9yjya4JrBl215uMuCH+26mcB/65pGr/eitLT/6
	 dyiL6Wrx/Tg62mbG/wqNR+Ke08TOQmTutMyh/qYsXIsPgAkScTmp3jVTwZfK6HPRQr
	 XdRmdOsHdfFxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32A7155C29;
	Sun, 20 Dec 2026 09:10:48 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:10:47 +0000
Subject: [PATCH 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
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
Message-Id: <20261220-asoc-max98505-v1-1-8ca5333fc93a@gmail.com>
References: <20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com>
In-Reply-To: <20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com>
To: broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org
Cc: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757846; l=1704;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=WpqVNcDY7q1bKmDP3bGsji3al9QjNeiWOJ3phvg20KM=;
 b=D/lvSKJKIfTl8aOXeFmXruSn6mPzLjnQCgIhk+O48HRXrY72t+xp1q3FUqxvWMNi3l9VXHAWy
 BrNZLbYAPugBs2KSp93/EjVihgPWiQPwNP8ACWwgbF7u25LbtZC7PJu
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Describe the MAX98505 mono amplifier on I2C with a single audio
interface. Volume and digital audio parameters are configured at
runtime.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/sound/maxim,max98505.yaml  | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98505.yaml b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
new file mode 100644
index 0000000..72afd70
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
@@ -0,0 +1,48 @@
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


