Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223867;
	b=g4L5pEVJIDSOYFeVbZgQJjWL6zYx4kco9oEjay7FxdWb/N2wRZhuBCrJyZIrcvGxr4vA
	 D+dMm/kuKyiNz3F/HM6pJUrUnD/dSis1bhhXcMWJMemyexEAc/bnla5TyHGZ3dEQkqICS
	 Z7qldl0ptrRYQfh6qRFzg43yFwYtKcC7cjfFSfMJJHW6xxAjNdpH52FtpDOdtPbgLamia
	 bf2QCh4gghK8NIXGH+2TCmnEjiMcmKcqW0br4K9ZzK2gd8Cg0LEErwco5m/Z/BErG2kdu
	 fu0biK+1gl9q05VlGpx9qSXneXtZb2MVIWMfrUQN+CWrnUdrc+h57BHqu9OAm/tnrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
	b=4IgabnYv+XpqhvvAUcKpFuzHbkhyxTk8Mm0Eh6M+sZGC1IjtWZBryZWwlQjRR9iPcvEz
	 +UiWDv8aQ354Qq1Z72HyXJsPkOon/T7Ji69jOg6yPSGxZf8Xd/ovfX11H0xAqnW6HXarZ
	 cN6+Vh4ZgFG+cTM1+KwtnUAtLYEE1Ime/ElasEw9oGQUAB39VJjSNh8EkaTCiGpGf7iQV
	 PsqwpzEeV0HuJsz20CuMN5LUx0YrZUEX6l/w3isWWFvzvUHarn5JaSHVqaltEhP4QxP9A
	 ybg6uNu3B9giuW46URnXBohQs4zJHpwusRwZ7+8zvuVjFwGemeDHZuh6+kuURwZ5uog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=i+UVijAE;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D06606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=i+UVijAE
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7814221a12.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 07:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223866; x=1796828666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=i+UVijAEVQRAu54Kb0KAox6iVah/hZVtReWXLWmw7ftpU8Td6zEsQ/y2jKQKw6gpTT
         vAa+GptaoEwFNzxOkFpiEy2YmaYRhd52iMf7j4kkesmbczTLrnp7DdgyhNUE2mJSlxCW
         b+CsZHCODdlhtZToVw9B+JSVPW7wM9DH5Cw4zUDaTEgFGIQda3d2FPY0K+1PJPKqleUf
         VDws09yFOVgpkDYLXG0F/puEkPib67ZmDFjakW4MLK26mSSESb3s81K4Z2VbijJfTQmL
         pbLnJ0YAesqzlj9UvfGE00oZQ+bjbzsFkw7PcTrhGCeqDtQPJ+xgTqKJbgtdN8rgeElQ
         Qm3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223866; x=1796828666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=y9pXK7x6boE7yuuAUmsTMfdWdLymGBnQe8x4Cb8bw5P/r6uJiD7/5R8bH5hiHyddP2
         wueuq889Yq8VmyzUz8sgsOaXehSklnuMyADVPeLPaD0tWQsysXH72tYNe0aTQ1bmGlkF
         T3zW9wT7DjcIfUgOI8zFL8xCNU5g3D9JIgvh9pzF6gAATqrtXJezLRTHPqjz9lpINk1X
         Unq5BigIpN5b3aGFGZEetgZ4LjU+d0geGg1tHPCX4S/hpRQR0M+RADOeSxnazli48ln4
         2BRDK4OXiiObCm+kQ2yauWz52IvZAysRnoriKiTD8P7MyXzjjiiEBk7zQ6VaoD1ldK/2
         8YdA==
X-Forwarded-Encrypted: i=1; AL+hErFH73OVGPdedKvnnD358AQ5mxcHW8quPlIiGWK0FnD1GuykIvupKOWKpkwG6O5o77HkRfzP5nMAfQKR5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1BaacOJtTImgA3XqJd3jgA8/iLn8H/e1nBPYvg0SkosEYkYa1
	pW/ZaXUM5z+6s6fWEUonMO6fwGsAaD4lbGiuErSxryll+cQ62cm9f3dC5KgnlqGleR+afArTrZU
	IGq484g==
X-Gm-Gg: AZFdTZcqQMnw4SRkSc/QJhTnVLhoch1TNlqiK1eKTY9FbPcIE69G73ckkK5XlXnNyqM
	NkNxMbNXGYeHMB8WT/y+naPVcqXDqUGOlQe3ytRUWStM9Y03pzxFTbs9Xnx1Ibgb/pIDqL74hYL
	Rx/vg7XuD5QSTzArJ+Lx0Wmb6sHi9b5zJsm8HoDkqoD9wsWoSl4j7YvAfi+l7LdnDkMb1DdEAcx
	pP5LcbJ8deXztM7aD7qLB4kh1LeMAwdxxy+wyIu5K446bvR2oLvP1zRCXSXZe4uRHLq3TUgN3jn
	O+6dM17vBaXcOmAo07JDTw6qVE7wDmPZkyuwW1H8p0jHlTX1JJz+020ucs1OzblgsldGMyiVMGU
	xa/yNzZt+UN2HP0XWx9z5wZcGIA2VCmL03CwVdjX000jjTrgxZ8N4UM9vJHfAmQTwO3kaD5i242
	bvqe0uHJY+0O/y48K4LarR312txW2axKHWpwv9qmBfR2G8xRzrL7TrZdtV+xDiCrKdipBBL08Dg
	Lsq9G7w3NRmLFo6m020pjmbkY62dbrCEnmgJ/UrP0KkuLZmZylvT2sLZ0lE4n1JuAHXs4gexE29
	hf0TfiE9Xxmm8q0bCDXL60iZFtLtQ0ke2FPwgG0=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr42309434a91.28.1796223866314;
        Wed, 02 Dec 2026 07:04:26 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm62687492a91.9.2026.12.02.07.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:25 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:16 +0700
Message-Id: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 I2S controller shares the D1 register interface supported by
the R329 variant. Add its compatible with the R329 fallback, retaining
the existing clock, DMA and reset requirements.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
index ae86cb5f0..2391d1cb8 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
@@ -36,6 +36,7 @@ properties:
           - enum:
               - allwinner,sun20i-d1-i2s
               - allwinner,sun55i-a523-i2s
+              - allwinner,sun60i-a733-i2s
           - const: allwinner,sun50i-r329-i2s
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

