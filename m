Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332367;
	b=mgZInqCWF51ApTQCkc0BU/9kr3IZho3yYljMLjdyNSd/G4zuctEZ6afN0oJLlVIPsThz
	 WJuPvWdSZRgEUIRUwASSIybZKutqN+bWtZHcj0jkMBIK3qftdvYbxF5QR6vVrjIGn4ezJ
	 6YpeqWpNL+OMmK/IOsVCNCuLT0ZvUfyJKZX2CHyZ6EONHGqqg0DpdS8aOQt/AB+yfIdf0
	 OiTNNsj42mw9FdrR2ZBfXk8JPJjGPWz5Qxo6zD3yYDpXjEjBBYaaQDb5qt9yKgooTFGTM
	 i3iliJ1/cpfKbAejATFh03X2Xhw263zJLYko2OkdAfNecuUL/HKOSaYD8OGJUWtb6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
	b=p89sBGPqTFl5uO54jiOVYBcqG+cylQnP/ZycZJ6E2oC62wGLEyXP4PsbsUwPswuoAr1L
	 1yKQcLtUjRYnB6NFilcA9bzsqka+83QXy1UTX3ssl5lQzzt2P42/W1FK5QEllsFn/3hD6
	 Bth9cVDDAo7D78qwDpaGMVHukCwGtCpyCuyyjTX9obZewKGHvgYc90sBpvzJB570nU8ru
	 nfhQT9NEFGU5eNVHgsYXGPBE9O3dBCrwJEST2sdAS9xg7WpcmQKVE7jm16ZbxK3l3Aj2M
	 BJvSAY8LpjK4bxRpF8gxRLmCwGVdZ/km1xa2oyOA7Lco2acGRYsOIDc+2reH3srsYPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq8WjB7U;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25680606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25680606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq8WjB7U
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso379881a12.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 02:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332366; x=1797937166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=yq8WjB7UW092j5XU+VcCzLTfogwKbfEmqDDuJlAeXizPePzuim1oAAeslUG7Z+0zGw
         ioF/d+YfbGFJZw0Xsmzh+iqyTuINVVdVAX/utqKSx/S02unGt35zAiit010wblBuu4BW
         ajR+u0okw9F8/PUMVUkzionDAwncByZqejVyMcl5BG/nHq+CMZZqKbemo3MgFlUwz/EE
         tUe8ZPeDVBQUu9WEl1oYb1lHV1Q007TeIbNF+BzWlbrJqwM+t23fZ8DP9FuwKZ1MiSrm
         tAzRndvUe5nQfpiQ4GZqvEN6vxDg6MOf6APmsGRFrM7Nfpl/241Dgz/bpjxs6wRp8ukN
         zDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332366; x=1797937166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=ZP9xX0tkRpaHhDIAipVeD+bv2NBhQWNvwhMiu5jkZslLq55ykLk+o3cdgLeOQQuf97
         cCNrenJmaH5gw8olmkoZc9RAwRAgAaVelR+TnTI5/BI4y96db6rIsDW+pkRqccjpROyn
         V0vMjq08hr5WH21PHHQ36wWEbWTTtpp9LD2kkZaKTXpGAtzGlroyReZapmFMNqmLU4zb
         Q2Dzr+0suH0gb2fy3KbQgosXttA+glGEGdOc4NYWQGRMUTo6AWmbRdIlnKs7MB6TQZeG
         vMysDMjUhKlsuoCRkSno43LdEZuKhzMdy0SyjOebhGMul+h/0GbElF4MQCf/otn7u6Gt
         uGaw==
X-Gm-Message-State: AB4q+uG9s6pvvHoaIAVYHxjsoRSxfqP5XQIRwxPK4LG+VdzIFDEMZ920
	zhqb11JCD1xnpdrVF5ug+Famdf3yaF27isGBAUjUqcBIcJ6BPhQFmV9a
X-Gm-Gg: AZFdTZcs8eA6zzyszmjTnHrAAHqC0o5kNtMm4GPNRKZBNe90p/7BwGF6HOlxiiWrusH
	Yn5ERH8KT1M9KKssdsgnHAhYUm08qVw3sFooA5sNC+kIKKR+2vHYHYSYVpEAmb4upkqJmY4nO53
	ogzMSm5ycE0zwIoqI5E4bbGfsc9DF5Hfs5qN+mstFoyvYTncclcrANmwigyHMqj1DFJzIzCpaiH
	h9R7IS3tc2Hif1fsylSGy/HmlDK7wkDp5Q5A1avC83FRUT4QK7fLLca2AhmiItJpfll2h4sPv79
	CLEy9gX7pUrRtGU01z9T8yLBwQCIF59RzbF3pr87o4YTrJn4Hxod1U2WoEEzgEo37CGXcptwv5a
	KAGZzPTUYa4j1l/xrp2JqjAOkPAESo678C9a0HxJWuUy+i7Posc5fY1LFsHLkdGgkuT72DyWNi8
	3OonLnATpVVnsPsWAFq6+GQb6h7Z9R57AIKP3sXQl6k3aHA1MPdgK6B70xxY8GYRcAQhL1vrHHo
	eUn7T2Lss2Gb4UCq7R5UPa+W5CHZ1hue1ia1gCqbarTjw8VohouFfkFpRdfSvfnX9BmvNd+8L7X
	hB/c+AlA5fwAsDW43YHyy7yR0IMnclBZuTyoRehiloiMHI9698ro7pcMKA==
X-Received: by 2002:a17:90b:2f08:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b8ea01be41mr8146749a91.41.1797332366353;
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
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
Subject: [PATCH 0/2] ASoC: fsl-asoc-card: add MR-NAVQ95 support
Date: Tue, 15 Dec 2026 12:58:09 +0200
Message-ID: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds support for the MR-NAVQ95 WM8962 codec integration in the
FSL sound card. The codec's XTI/MCLK pin is tied to an external XTAL (as
opposed to the SoC's SAI MCLK pin, which is what you'd normally see on the
EVK boards), which is why we need to change the PLL ID in the sound card
and why we also need a new compatible string.

Laurentiu Mihalcea (2):
  ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
  ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk

 .../bindings/sound/fsl-asoc-card.yaml           |  1 +
 sound/soc/fsl/fsl-asoc-card.c                   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

-- 
2.53.0

