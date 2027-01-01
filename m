Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810870;
	b=3/M+pF5/pfSy0+9nNdE1g1TWWtuEL5QdTg79/Ov1FI6/ytQwl7xus18SBVr+6bOPLDbY
	 MrZ0eM/5SRmIgbT+IHUTX6rmpPUEPfgcY0Pe2+3OmbZNAK5U+ldB/vFc8TUprSO8aZar8
	 +5q2n17vMV+AUP0IlvVQHCD+c79O+DvkvwYHgR6P/svGW+KYzLtQNnTrrUsG/Rr92GF7m
	 +OmgYNXaySobdk2Jcpp8S3L6FrJa52ggudjJlPNPA8Zvgc6mCkn8uln4dqGhKj0rswfcp
	 CjqpQeRQjWDLh8W7hJ45Ick9Ulh6GUMGH2lIG1nreti+rwsSNhEhsgmElI30QHKjsUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2g5IorcIH31zMrtW9tjWROxw0PKEGFzq2nFai+LQ+/4=;
	b=uv5i3WHlJe7ozD3uWRoUTXPo7wYVSwcDdaVqCZ3eVTBhjT4KXsoEEY8THd1IaDY639oN
	 olEg/ifqPMTG1bFJOeiw/ylMN238LKe3o0uESPptRwr05ma0sRsqdmADROwGlLlwef48V
	 cCbEJdcfUvpBRcHSHySsWajDQ0HTzhv238mrufdCuzLYQJmc+Znx6TCFfxOEFaHDoAMcO
	 lEyAzokvMgszPBnzXtDAYgfs8G+jPlR7tm/D/FIb0lE3KyYHUwwAjnDLflihOrZTkVDpn
	 tSJmZW7gNccsRPQqm1X/9OvN6m5PE7HgHqgSXCfOeyTaigrBnCXpied2zNtVTHLVuVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iT1Jnv/L";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B649606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 13:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B649606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT1Jnv/L
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so10525400c88.0
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 05:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810869; x=1799415669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g5IorcIH31zMrtW9tjWROxw0PKEGFzq2nFai+LQ+/4=;
        b=iT1Jnv/Lq7LJeFneDZilBK1vgvyO8bNkXbfSEBQ0pbj4bZ7VSIpVnuoFiYwP9zkjD1
         3kyv5IteETQEJ8sP87Jtx6DOTf4yVUG7Oom0c9fBfOp0KV4zkpL2FkKAtLRTV3p+Utky
         Cx0gjtZ+Fa2fRsqI2ozoSFs5LNmVNi6D6c0UgGhIF1872FlRmfXdjYl/GApCxLHsL+wO
         YZ5UM3I67Z2H2N1lnidx0U5lm8paYMIfRIygRozadiGa0dBhzHtsahzu5KLy4jCt8E4U
         gtxcpA0W1w6lhf3mD6yTV7jHzcf9sB42pgAQcEcLEGV+OVMRjkbDnESmsIvL4reLfPg2
         nu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810869; x=1799415669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2g5IorcIH31zMrtW9tjWROxw0PKEGFzq2nFai+LQ+/4=;
        b=veLq/Tr3L5veXY3Nkkb7vEVsyWxuxFol1BXdxjmPkzLzPBXhgpzGOrh6OomaB8sntz
         5PuFQxkSP8POHY2tfpzzyAZ128AfRromQqPAOJlKHprBm+cML7/38xNTmc4xWNwJizsq
         jrXzwPWuI03Ex/sT2ylYfOULb5BKUOb3msvu0adew8YVmU5uXMvL2bx/caDtW4TaMp/J
         0KigV3QZoZL/Vpf0t9QVMWz1DxGxDxsMDy9YmKVYjwvVNiqJAjIg4zVdXxvD1oBWI/PE
         L16cWR7SKZ795qGIFcAxSUjyOreMSjwvEIdQEUvx26VfARiGb8UB+PXB6mOxWMgLRnns
         DHlQ==
X-Forwarded-Encrypted: i=1; AL+hErEALu9ZKcTcAU16MXw6VVQes1RBZEYKfU+4IanOO/giqO8LI6kAOKl8YttvRmrZVuJXIMnGQwhcL+rgKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIjKSDXWVLM+vdzYW+Vw/P+xUoHb1xlRdzjnrMMz7douY2lldD
	ikwflLsqyhz+fXlUtLuSNV1+TMyfly9cI7txh8rumRk7hUCHWkdQqXPW
X-Gm-Gg: AZFdTZcKHqQq+pzfMbNGDuAKg5+194PrujwcUc41vdAJqyqhWVvMbEwHhRPsdFZc3hW
	VFZuBC/jiqMh6LxjJIfzyyAOrf2vddok6BUZs8GQmcumtKT6Gxe1K7j0mErEG+GZ8q8evYzkzDL
	5j4ro3S2duHW/RIh6RuhAdcq+afBHJ7x4gO4T1pvC0PH+emsLj5HeTz0hNi0i973yv4bZXRNOjK
	J4kaPJ1+1Z+pFHUrnMy9u4j8J565+oZzg4NS7bXeeaBvRXZJBB6NAN/sKCO3J5KggM1rmk0DbNi
	6Unt7I3w1AQrx/nOdS9PcZvPuILCzo4U2aOJAU6TZ1l27yRh26UMByJvwicXjGsZW7q/Tt6nu9R
	BbxwB7Q4zmQD9OiJP5T7ySdMsjvgyfxpl8arb9FfQJYJx+ikOaayAC5vZAhzg93LLd68stCit0N
	SxRg/gvdioQBgwWjDj1vorrpMcBrOJrF9ngSP62QZ1vZSRPtudI2LoFVGvo7BqcFT8ZmYgqC1J3
	UoqZe+mXWvx6/DltYdBtBmwGQr98Ick0Dr/rAa6/7Lzp4FbK3IBB+l7I/LUuavZHJv2fwRir67j
	EOmPvEHDu9EsUuGtBYAVeEcmQlr/PLkZj5Ix1S+9XEPAwKzuOqE4Ubm9rQ588YH4OcmzyDUey/b
	5+9YizYafut3rgOnXkYBV8PV5hsGMY6bSus5lxfh1Q3/2AwXY56lJhckCjeDa95g=
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr28913036c88.16.1798810869043;
        Fri, 01 Jan 2027 05:41:09 -0800 (PST)
Received: from localhost.localdomain ([168.181.48.136])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm121986684c88.0.2027.01.01.05.41.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 05:41:08 -0800 (PST)
From: Miguel Sobral Teixeira <mest2011mest@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
	Franco Ortiz <franqitto@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	Miguel Sobral Teixeira <mest2011mest@gmail.com>
Subject: [PATCH 1/5] ASoC: dt-bindings: maxim,max98925: add MAX98937
Date: Fri,  1 Jan 2027 10:40:44 -0300
Message-ID: <20270101134048.59477-2-mest2011mest@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101134048.59477-1-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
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

From: Franco Ortiz <franqitto@gmail.com>

The MAX98937 is a close relative of the MAX98927. It has the same
register contents, but many of them are at different addresses, so it
is not compatible with the MAX98927.

It takes the same properties. Its PCM slot registers are at the same
addresses as on the MAX98927, so the 0-15 slot limits apply to it too.

Signed-off-by: Franco Ortiz <franqitto@gmail.com>
[Miguel: reworded the commit message, dropped the Assisted-by tag,
 added the MAX98937 to the title and to the 0-15 slot limits]
Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
---
 Documentation/devicetree/bindings/sound/maxim,max98925.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
index 121e8d2d4..e5afd611b 100644
--- a/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
+++ b/Documentation/devicetree/bindings/sound/maxim,max98925.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/sound/maxim,max98925.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Maxim Integrated MAX98925/MAX98926/MAX98927 speaker amplifier
+title: Maxim Integrated MAX98925/MAX98926/MAX98927/MAX98937 speaker amplifier
 
 maintainers:
   - Ryan Lee <ryans.lee@maximintegrated.com>
@@ -15,6 +15,7 @@ properties:
       - maxim,max98925
       - maxim,max98926
       - maxim,max98927
+      - maxim,max98937
 
   reg:
     maxItems: 1
@@ -63,6 +64,7 @@ allOf:
           contains:
             enum:
               - maxim,max98927
+              - maxim,max98937
     then:
       properties:
         vmon-slot-no:
-- 
2.43.0

