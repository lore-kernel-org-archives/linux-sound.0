Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223895;
	b=yG0tTOPtVmM7D9WijyWjAJhJsZVa4iMFunWrjXfJ2PaYgEwdj6dGO7q1y9XSiD+zJNyD
	 SbZ5cO4SRmZ7A8HukHkeMjuJetSX2mYE+Pj1ngFZFtvb3+pNtJITJiLXHnbgFcFprFLLa
	 vp4wMIJ5rDPdY/T+TLnWXapri6Cc5QIn6n0CIcqejeqEs/6SwG7i5cO4JFMOvcnKG8lyk
	 ncmOgntmfMF/MOsHpNIkqKwTLwU0UtRZbs+sBX2F21TW8ZuiaMaPboDg9C/80bz3zz+4T
	 BXBK3pBXPapZaTEaPlwdgBHD9ox4+7/WWxr4IKslgpwKwqbTdAWNvvCMyB9UzOqEMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
	b=HdQJBEx5flbUm7f4Av+YZXgoGln+G4G0KcC4hdqhhAKRM6PfQaHi+jWOLK+mgHiz+cEq
	 ErrjTUBC0Yvojf1GZRJCuZumyGF1lan9cAkpPe+0UquI0q4gtzzZpESCzcwSVJN0D4yFf
	 /kj27de1RP7I3PfZCILAjomlx9mgxCV77f3xWmWJtv+8SP3SBXFt7Z+IjEfY5+f+w8WDd
	 SV9wqTu9srNzd2+TVL9KJkD/qifud8RgqNrdi/Y58HVlclIzzrRyjUNj+bkliKXpsHfCM
	 nZNN2yiepjf+BeKJNTFaVtZjIacB6j5zq47Iet8M3ItkNFh4ekHuR5jtV0N/NeKIDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=cawEI2WY;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C2F606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C2F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=cawEI2WY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03eeda984so71489155ad.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 07:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223894; x=1796828694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=cawEI2WYq2qBIuO3OSQRgYtS1el8r0Dbg/N8HcaI9oxzlYuCQ40vweN1uBgefxgG6m
         SsyWiVv8+6oWvlyRHmCYvaQgHvGcLklHUWVI5OkKiiDsv3Yvz+NzdJ322Ku6U8NfUd4P
         +o5wqjQcsPu27Q7FGakRRHhk82oS9OWyUyijHWmRXdc8Tk5wW/WwUNu/5Nl1quxwqjJ5
         Wi2ZBNniDxRbq3wOhIQ5Y/NJI5Rbt5DmETkHzyh7vJuGPuWPgqQ2FcW4DbbDiwTnt//1
         6j8HTJldEtEt2V+VGFKy5sAcr3XJ9izWiAXA09H3w5atkg0DEnw+NUTJioLUARvNSCQt
         N22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223894; x=1796828694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=Iw2lqPRDo6xqsFFfByXKIP+UY/zd6F5xgi6pBQHhODZGpW+DAswPRiFzAkrvJE2q9t
         4fVTF7EMp8fY4ar+/mEryNsJuDb4Yh5v+Ur4DzSkkk72TACD/G91hNsm27MI6jpOoeV+
         j6CUpzDEK8fX3BSauATBb5JIHwUz7dImbLVH+4I6ohQTqzDO47RurC09BgugZT6GMvVp
         /3KR9MD+g7OW4D5D5ufx25Ul6AqeQziJWB9iJmhMfMm7RF6VhemCu+41SusVwDC4I3KV
         kiD6kkf+iII1cK3tAiXxSZpiDnMFmxwIBWGY9j7SJoNBhQsR+gonrWARDI7H2JUDR+zx
         9XKA==
X-Forwarded-Encrypted: i=1; AL+hErGWCOU6l5xntTajkje2tDi2G1vNxVk1u6LptGbUmRDh+KmdSN2k6XnfR+6+T96RJoLf88L6+k5Tdv/qeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xVAQNCV9ZBihrscfU+bd9SOoGYp3cM7vWHj3sqiCOBFRz+ITU
	EGBe5/9LSGpPwgsUflSLLPt0T9DwaT4YVjFsd00JOALzKnx3h88GmdCekEfUpRwux+D5
X-Gm-Gg: AZFdTZeDRa5HCc6PigE4jEFwZHqrIZv+8X4LTgQMizQClCLYlYdJuCwWAJsc8PE3ddK
	aRXNaxvHYUkH3XDVarK9b0kMMDK/vwJXEo8qU57P5/hhc/0dyP99UIiZpa3IdJZZi9u41YgcVoX
	EwIzKw+zveQzumZDim2ZFf3q5YbUZsXyV0gHZCXI5d+g/jeGwgpUrlszQNNs4opgP6psvXGEqwj
	W720zca/ymTCRVr3Jk9ZTbnw+kKJfUmYHMnxNDgspldLum3mcdC6C3eveiVF7RREP26zHfHabVu
	2jeF3lVz/SbRO/LQUNKH4udjy6MhgluqVkMRBbcPeJgbekmfvPEnNPZbSI9fIZA5ItjdsN5iAIn
	urbdwwYAA+ZeyhAgbEjWSR2ZqYcI6maPlzBVu6NabwJKqycuoCJKWDXWOKX4PlYe2m0K8qKR0sN
	+QD4oMvGoT1lUuh49TGc/chsVbc7Y4yIDAhyHMrYdptnC5JkF3aCji+pVa+DzC8e28xI1kB7PrE
	gpgl4edG9sbROGKZ+06DniYSwpTQk4+L6aVp0M+5DLykIPhlt5EDQh+MqNuPg8tlO3Sq2pxokuH
	IVl1BkpTZW6xK0XW4milt+SrcX0nsw627JLv++Y=
X-Received: by 2002:a17:903:4b07:b0:2ef:de9a:e59 with SMTP id d9443c01a7336-2f03f1a1767mr393098535ad.23.1796223893791;
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm145454695ad.31.2026.12.02.07.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Ban Tao <fengzheng923@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:46 +0700
Message-Id: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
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

The A733 DMIC uses the register interface supported by the H6 driver.
Add its compatible with the H6 fallback. The documented FIFO-status
reset value differs from D1, but the H6 driver does not access that
status register.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
index 763b87604..2dd107be7 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-dmic
+              - allwinner,sun60i-a733-dmic
           - const: allwinner,sun50i-h6-dmic
       - const: allwinner,sun50i-h6-dmic
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

