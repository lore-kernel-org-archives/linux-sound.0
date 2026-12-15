Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332379;
	b=hNhom3+iUYWDQde+NRSK0vCmHytsJDT5P6oViT43Vup4ippQdbjaq962f/5HDSuQDR5T
	 +gEH9RSqGHOuJ2Jkt/vap4OKIlmmYzU+wqLRLdjYhhZFND00tZjZHReEMg487ASKUjR/6
	 fLa0lalX1heQBy1GHQyS6pOSFZFZZXEZ5bhORbCw9aeSorIJlT7wPXnDgYNlhUpfGLri9
	 bcUvwijchO2JEO8RddVYaDfoplltf0xCUHwvDUI1iE1vgQS7Iqw489uBWSfhxz5ug7w8Q
	 Fq4ef2wFb+/OfTG3y/3+OOM4As2WPlUphje2S9BFUDwNeLe/bMVprWbQZqX2pVuLUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
	b=ASAqi2GOXss5bBA1L4Zys5w7U44hA1hrQ7PWpltqN7U6Ra7KU7YMQ47mqWOMeeMuh77W
	 H8KDTN/pEptSNeF4fik38vyc0yTOZM+PiUP2YohgSiYAwKOCQ8lINrS7hurD1YGuo7gAc
	 iyNL1ydq5Kp+941kZfJIfNHWnE+CpxI+txZjsKngIzJ95o8ZewQbj6X8CPRh2SZtkz14b
	 4+CjiCd7pHkc5fChlka1RYHtfvoraSsnb3YnG7uITk6KjrIWRsV7jNqqhGOPDRjy+Mp2K
	 9C9+cUkUEyAXQVyE0fmW1a/Dijos0INoqxm43/fT7wpZu7my2kgxfFg97T1VxVdwm/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Liq1a/XL";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB9B606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Liq1a/XL
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0634667aaso5702835ad.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 02:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332378; x=1797937178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=Liq1a/XLlTDOf0IKrY2vY888+U8dd3xt4t+lnbKFOeE0k3oyo16vjb2TLxEKcZ/Qg1
         grS6lh58T+dAGWfZVZ05NarrEtFRp6knwi0zsn/SnlraL8NboaE8qy6zW2eJ6hLqiQhA
         IC0d0qXCugHY+7WzA3lyeNyPjV86xPu1zP0sh9X+Pw7uZBdVNccUBG+kxh3JYAkWjiD/
         zHmXnfb+TAh30L99QAXqS+zvlzJrPN89G2VNzruTvL84lFImq8xr3CDn9qgzc54I1ktS
         xuoFMD567C/NnHP03jNJoMMwKn6pDtJt1dxEp7OOFezJUUSy00O90tFTrYMYeMb1I6AH
         g6Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332378; x=1797937178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=oa9O2+NeApkNRKOFxLS58r2Bq8kZZd8JTIDGQ7xfFAFInjZNehzlIDLBwogAIVwrR2
         iNVgy5LnKHeoLMm8H3HTscAGSgE4pQnl1uFeugC40X2YgClYNVTTU4B8g0O48gEvOj+p
         ehg6gE0pcFR7C/USCEEva+8ixYtig9BdtDp1HdJ8ZKH/8DLYd7LezBWV+e7y2wSJe6kO
         pBpUxp4scCMroZLPmK4VJ/SjEJf8+CUdp1gAqmyMJJ+KCDNlA5kHHv3gD8VCFj3kix75
         1mH7PmvaC9Njh0E1YsyoDauVUv46it9cMd2D1h5KVX+QNnHQwUjxLpnR+2zeN+2hlQLb
         dr7A==
X-Gm-Message-State: AB4q+uHaTXS6jKUjZar3P25+xDIest39aUQD7pEtrW6An+1yA10X3jEL
	9AM1kXZZr6mwoXTuURWl5sXT7VC6EeJbqXL8hqsfN+u3wteXmfr231hW
X-Gm-Gg: AZFdTZfcJ/TXyNfiGqIDIQpneyDGI5FHZ3L1hY8B6WIyZtAiz4LGpJMNRXxMph6oHgq
	oghTTbaNkx9j81xdqnThM8CfFHyA5EXMb2p+q44HIDgUlTn74ZXg154pZKcqX0deLp5ib/XTHP2
	NBhyo9/SWxbzVdw4ky1eXhbePmY/VY6IjBpQynssby1fQVteqIteesCk0V3B8Iw0+4rB39ru6O3
	RITebuPENv3Xo0E3ZnNEk03oRJsTqs0ryJbv+CPSEkAide7qUytFubR7fCs/sToWaStghhyKS+c
	RmbFH8obZpL7wTommnMyAJGx99TckK5gVQ30BNbp3XptorX5eL1Mk6vHfjoG/YCD+eYNcm0/EBY
	G29HHikxyISYBPC39XwK1e3WhLi7riOPk0t8UBik5rJaoJBpcFOnJflxbH/s7WicKhkwV/rUiym
	wxzfY/c2T0S/dOIcx/cl+o/KjKGZwwnCPRLjSHT3Kh4O+gmxeswWNVtg/lsYiUaN06r+G7vQUdB
	VtmPyMc0FoyRSR2TyvxnQ5+0dR0gWYUQZTObTarO7wKmH13fbJ6JAibqbf9S6pOStfzgUEotRWS
	7c+IiCgmFNhVXmeGVrAn2nl1yDr2c/A2jRukSt5m5OiMfdgpR6mzV2e3Xg==
X-Received: by 2002:a17:903:388f:b0:2ed:1fba:e5eb with SMTP id d9443c01a7336-2f504168c3emr13518655ad.27.1797332378030;
        Tue, 15 Dec 2026 02:59:38 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:37 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
Date: Tue, 15 Dec 2026 12:58:10 +0200
Message-ID: <20261215105811.704-2-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Add compatible string for the MR-NAVQ95 WM8962 codec integration. This
differs slightly from the configuration usually seen on the EVK boards
in that instead of using the SAI MCLK pin, the codec's XTI/MCLK pin is
tied to an external XTAL.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
index 88eb20bb008f..c0a0a81633d5 100644
--- a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
+++ b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
@@ -88,6 +88,7 @@ properties:
               - fsl,imx-audio-wm8962
               - fsl,imx-audio-wm8958
               - fsl,imx-audio-spdif
+              - fsl,imx95-navq-wm8962
 
   model:
     $ref: /schemas/types.yaml#/definitions/string
-- 
2.53.0

