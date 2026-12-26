Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285748;
	b=Qed0z3dvyXArt0nyc9brSH3kpO7ArO6pMCV+KC+JxdZlc7zslVpO2cs2YrahXb/3Xn+R
	 f57TBUXASRyPb5w+5xzctLyZXnZOz9Hb4VNm26yRxaEB6cnqYdjbr5uvizgf33cNVBcn8
	 GkNBCLyJfPfLcR7xcCjnx9VbVFwYj+Dl1tjI+hrn5r8Y437Vgg4jcTI1Nvjghrb7G2bNv
	 IUpDKBn+u9OJP6BQ2c4cYDWwAsbGZ6ByGEdLdOLUPSsg6cpnZ91wA4smE+7E49oBF0XW8
	 pEdtQ2eNBjV9iZKPpD8eaj28Nv+aGJNVcRXcAUC7KoQvcncw3Etg74egqu4NCTahbfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285748;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A/nGDr1fM8pIhqgPmhRSgUu/qY8d3hYWCUlxVXROY/g=;
	b=oucR/HWWlFLwctQnXX3lCPJlwREyJTYR2A6fFE2w7p+FbA1wBOiVivdXAjRUDLiNOXtO
	 g1hAuHBmLdhv8JCjOihHWXT0umsv3eNK4Bx3ZqXft3LBRQRWjHi7cZCd23+1OsNjSo/Lk
	 7Z1Un6hql09xKoRhsAtueik8CuboCg5MvbPeQtRv0/PTvpQVvQkrFR57uvPV8x2FZLt/E
	 huXB5Ev1iIpQ0klTovp0q0y3IBIRspxYH41dIheBoTWD2sNIxvTWVih7d31LaSFEEeFrp
	 tv8g4o4/1sgX69Uy/nyxg+yDKfpf3i7ZZi+eJ4+jXvXPVjUEk08tmpENQMrCCNgW1Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMfUPeo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3949606A322;
	Sat, 26 Dec 2026 11:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMfUPeo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285748;
	b=jD4ldZmsEK2D5CJoaXzql00c6gJNa2k6DEH0v8LOICUM4jSGGUsxnOXIDPfUbdf2zMIW
	 CP9E4LocWWsRzO8h0FZhn1C1HOY5oM7MRMwFc98+fdBGrojmS+d5G/VPzFOxTwDlFvZ9x
	 yKnzD7YaJ+9+CBcleM2uSt3uAnaFwGmF6+8Ly+tPr7/AGTqUTa/gu0hzNqiz3OTNbRf5l
	 RPDG41V4Zb8PmatoV/LUx6hCsRV60rPuOblt8+Z19cTLsjsMpuqpU3oP5kNveyS1z5EWP
	 PcUk+VpgLwxuzBXZqqp0EbGXsgw5N5zTjlZjUxoeZuNsgp8Bfnjz2YVCJriaDDvu/Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A/nGDr1fM8pIhqgPmhRSgUu/qY8d3hYWCUlxVXROY/g=;
	b=3oRk/smHbszU4dsZKe5jI8QIN1pAPeo6pmrTh/frxUokYadzf7OA3qHhPJ+ZiTc1Vuen
	 JPQ1vuvSS/r5f584QWILaGdYOmY/ml1PQy9QJCRTVm3ln/Gh6qfwLKvZ+xfo3O/tPrlIS
	 8HzT8KT7XN/Qm6yXwwoEuDZM5UU2shjlq2bm3dXcHf/Tl87LQcLmEsQiQOn5PDwWvliC2
	 NxoIeSTje7H9++1ufI8RY1i9XngKtGowlo9LilgcWJEivYUmHLSgRwVvSSSruLNOb2lIP
	 C4C5TX/XLs1/lrDOJPUjZq64HTwQR0zHPQ283nktylfiMYkSViw5IGc9p/cXhUWeEpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2723E1F000DA;
	Sat, 26 Dec 2026 11:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285748;
	bh=A/nGDr1fM8pIhqgPmhRSgUu/qY8d3hYWCUlxVXROY/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fDMfUPeo60RB3QePBSMTipr+jA9pp6cw6zhmY476GhhaSO3TT+tpd24Ob0vOlQFbH
	 NNYtd0iWJmoDvQ1WF3OReJ/2epFFjfhyxrLy9cSZsB3Y19Ixuj3e0Lqzusrv8nyqvS
	 BkNAHqt4wR6iATn3FPFQlPgTsacDORm3nPkF+zfsSWK9fSQFY/O3BNi11aTMusnifQ
	 F56iIxQ4opV5BpHUzcvoeHJ0nWTUexpJ1Nr2xG1g4ggA5eb09cj2BSFR8+7AI0y0AI
	 rqAPF7MnPYc9exNNmpo0F8poSxvV8I1PBBKpQ37QYm5hnqC797U5B7tkVFU/2vOiAJ
	 mdziFYhu93SSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A86AB57C58;
	Sat, 26 Dec 2026 11:49:07 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:06 +0000
Subject: [PATCH v5 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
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
Message-Id: <20261226-asoc-max98505-v5-1-d1981aeb8303@gmail.com>
References: <20261226-asoc-max98505-v5-0-d1981aeb8303@gmail.com>
In-Reply-To: <20261226-asoc-max98505-v5-0-d1981aeb8303@gmail.com>
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org, 
 broonie@kernel.org, lgirdwood@gmail.com
Cc: perex@perex.cz, devicetree@vger.kernel.org, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285745; l=2210;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=a8Oa932AIFfNVrZ6igVaIgzpKkUFut5xf7UJr6nJnR4=;
 b=O/IVFS0G82YDZuLUzwni1RhVNrkjZJWoSL/1/sHERegy18bbgtXs/LrrKjnyJUzkBhswggwRW
 6nROUFVzCw5AbQkgNeZ+rfqJhDeYyiNXqgJjz+SdbG8dtiOER7XVOc5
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
2.98.0


