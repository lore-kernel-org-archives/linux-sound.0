Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558062;
	b=D0pp7cVvCJU7jLKOgk6sSeewe1VnwtHJEQZuL/yHwrywlBOIDyrwT/MvBdkydWbW3EkS
	 CBDtyzmpwhAvQrPuQDlrQ164+aFRPq6AtN0J5SUL6dtRisusrVW4b9zZ5W6bPbm9VcuWE
	 EmllZRhXFbJK8naNuaJCVur4EWnr3Qty6KOukDGo3V2HFtVeEDc1LRLLmy/95F/nTVLFj
	 Xy1AWz1q6PVHR/O7aOIjH58D9/UleLsXw1MXCPolF69gl9lcrCuKKaUE4Bs2mcum5W0pJ
	 htICiSGHGlfCy/du9JDvb/oequvdBb2pOhc8h0OhoJ2S4XGXRuXm3CIspR5pIj1iTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=yvhD/OUhrLGxba4BBg9sfMJKY2yDomUeHzN43Np1Aghf4JFyV9F2YRgkRABQrldV43Bt
	 DAemBchR7St3e9hWlFGQHOYELwmNXtZHBuLEw/yyyud9bgmxa4Q4k4956c7+dyvniToOd
	 E9wZ5M7m1IFVFWwIjGtqGe7JhUAPLY9xygI+3v+L/oXbaO51xITh6/G++uSYHxiS2HY3Q
	 /ck3eBw81eM4ZLIcqdjOx69mePGx3nm6TvV+5hWMpV93Z1j6qd3yeMYlFhgd5PdRImkC3
	 +yrbOdtTW5LKaFCnZ8j4j6Ctfna5QruJI6ruZCqG5ZzKd8kxM9U+CfDAy1ZpwR9CWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DAC606A691
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DAC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso52686935e9.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558060; x=1799162860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=myXyN66ssB51t3GZ02jnh9qg+cp4kV866XBZ5bX47asTAH5FSHbA9AT1AwLm4woNVK
         4ikXhw5QYoCutMVec1GjrFpQmqm3RQD8PithdTdUAmrVYFPELkWZ8MyfvmC+5OGhfv9Q
         Ckx7ZqtKn0QMEQbjfQeEjds34PvCo7iEMOPa29F5uzyY/btWT7mOmHZabLRsv3t6NtBM
         UNYGkygN2zztYmYvAZa8/x9lyTTiuAS5tFj2xqZAJx5yB+dPQgSXWctY7KgFtWNFUA/C
         ICb4y6j/AxqS7aZXMYeP5bHn0NgzKCrnLeD570bcRZAjTF8WW38ZmpG+DalrlyY0ibit
         UD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558060; x=1799162860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=LzTosQbH/+ylWUaTdiHlJrWRL2Jw9Fuyf4LC1o5D9y7EpJgooihf3fNU+jiB/e0FlY
         uX/RL2PXpt+g0+XGD3NhyevPDwLgwvcKZWZRoahnBsiG8ZcHrXUfZslC5xAAhk5LugDh
         sDiMEJtEwcbDnuA0Ia7J54tdsQS9K89PZQ4bOErEz4ZepW18I7rXGBUL7nPKvRW6ORvJ
         M3hZ5A79t4urf9uxA78LnNM1xd/yyaGsQmi01VIs6imlk5uNc4Pg422jREc/4zkkzKAL
         kC3fBsw2jMttdi1kFNvFObXELD60fxAQ77qfa/v2g/dxnV6CB9MWp6SAebXlhEAo9eFL
         d8Gw==
X-Gm-Message-State: AB4q+uFedIVjbIe7N+neiR5EHuceLM5Or9LW4Um3copnRTh+0r3Z2I+D
	BsJj3O0HP91UTtWn2MndgULP4RtwCiqwYtpaNPL5VXoLoyALHsn+39eU
X-Gm-Gg: AZFdTZfWWdNkZ21P5rUgJOxCPux9QiPQbQtfw7+cUnuDt4GB825qiBwD7XGr6Xjj1vb
	FoZ+hm4ow2dmCSQJ1e3GzeyUpgDSG0fajCqv+OoKqgcr+oNlSzock1NduYg4AWZnNavwHRXBmwP
	cCZVnVHCpF9cOqtrbTthg2AHDTy9tb1YqX4XrTeIq8Kn0Xtnyhid9tKdrM4MCcYu5rt/AX28SlW
	7GI2rC5JlQvcOjtDe4f0Ons8DJugFzRoGt6PzmG1fIyDcJKwzpAItI2d4AVxi1e6A22rZsJgKeH
	pDCPuNObnZNCpQ26XQ5+hRZFEmNJb54ECnM+UkhKTyH2NzO95re+etoRZi+1ZUIUQk7+9yFqmgW
	Oz9U4dHAFuwynO8qdHYeGn7E+4dj6tTYRTRRK+ZaLrwos/5u47dxJlWtjMciJ+0ftirLG57lRz9
	JZIfyypJGOcE2YGZUaaBFsx/r+nwyYcrR2wFvsGLJ5JFIQqaO3ZdwYieJyMMHPFngXl3cFU7BSM
	Vk4eOlBobltmKfDskUPDOpxJgHS+zPCGk/Q/rhxekflXcFA8G60cuWOn5P6Bnclkg2jINg6WdBM
	1zRYsBgOxKTvUzry7aZFRwY74aLTw5vY+GbFF0f8gHeZ87VxpMXcgv0=
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr379426035e9.3.1798558060154;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:22 +0100
Subject: [PATCH 2/4] ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962
 sound card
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-2-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=zviIjP5RUiTPN8oxiMMwMwouPiUH6ERORVYCnj0XwoIdsFGj9b7k1qmlfE7tAlhk0FkT/9QKu
 TaRsrmfCkiUCEbLNqbZk0XyriB8kAfKN/ziPsl5gm7QNB6AtVPNIvU9
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0

