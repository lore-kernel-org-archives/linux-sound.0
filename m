Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544822;
	b=rGR/Kk62HCImE9FCcRqnkJFldCaLfSDnKqRszE9Dd/cBIr02c3C51FOS8b2pgta1xH1A
	 tWl8gyKEXzEYJIS0uCL1kOHsdOwnolPqiNTfnXqtYuf/hJn2LcLSpJ1kAXLegv7B8vJ+G
	 Hm3XLKBN5EH8+HM13zUETExLqgQpCP2qHc0F4R8LNkosJ2nORziYtuV/i5U9gCePaBV60
	 Gbz/yVtqwJxi6vq0aZIJx8tn7X2aheU7+oEAKpArIkCKSCpwbJoerWlDdZKpbenAxKMmA
	 sDL2eofTX52KJahX4Q4DkaQbV5vZ8hroCFK9QwKLGgIKez93ULBD063nycF007kYT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
	b=iwDIXdDu49AJCxSpXaoyrhAwVZVVJsUlhfdiAacNEoWKicBscu1AomcQN0EjRm/AGLX+
	 Vk/iTvC5vpKpij0dRP83zai8gL93DZnOCiMBf3xvZ+YLGy0yirgwVytyRkqL0twyhpUvD
	 sUraK0YQfyKi3GN8EAlnaMekBGrKhzHL2lz4GVZZzxxp2RUwifDwUrXtqUb2RTgpy69kG
	 aVJ8t3hX0eWNP46pwIxow044A8ySvuI2Coko4gpgBpMAdHRjUyQj/lOByPgYgu8Sql3jk
	 M7nhwIzVctS3NdWcGc5G6BFBV7JJ3VPrGFImBgJBnqSjDSMA+mO4eYujsWI51hp6AWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOmR6rCs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43275606A687
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43275606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOmR6rCs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1507310a7so2359551f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=lOmR6rCsRzwv21xZ2N7QZTLB66/Z+6+LLmg1CbR4+Ncjx3k+qVUyYa6+OiVR1KK+ad
         NS/qW66X1YMB+NKwVH5ckPF1N9FrZ3sWoQasx8LpcTtNbEXxduUoP9Yc0ETdBtM5FtpY
         +mXVGmbCToJ4U6oy5+lKaH32tHZyUV4RkUvnMxTo+gnW16WctaYrDW/Go9dKWCejpRtu
         V8qDXAj9wMXDE37NNEskFgDPUFiCU2AQrs0VyB3NEc3IHM+USGGZ+4CJyTyxmTSkkct9
         7Nh6ioYnfwe8X1AQNBqjqLw+afYY7uvxrq/HsAB6mgUpEdXjDLLtczmmjZ42CQxHH3Is
         p4Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=Br8HCyZdvJ9YUz+/bZFMwDno8Z41lbpqaMnTK4kNmkwNAVmi9lh93NLMS02X0CCdPr
         nxWnt3qJdiIaGMzos9CY6ZRidqL8ohHypT1NJpHfgDG99jTXTzM3J7QyUc/cQFtyonzP
         w3NijNQMR2uCY1v3Zd9tosLdIugN2XvvwKFcwHTAT+A0c2wNiqM86pWVyKKuisepjMWX
         5+yAWBCtLqab/m4SPmIpuJhk+9weKw+D5nqr2353VwhQzJCJjugTbEwLvmK7P2UgagJm
         tv2ft8CoPdixFv/bhH7Ogukudc0sUxeI/eZhlimwfWb0TZWBonfHeTkjhA7WmWSKKYj9
         yg1w==
X-Forwarded-Encrypted: i=1; AL+hErFS9msGcMPrJCDl3+oTZnhFFIIawuLeDvlycckA/7+PhE1wWRsd7Mh2Dsw8nJ6dTfRtGC320rhCBj7lvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5DcHbVZNPCoTvdKs21JahjtFF8uvNb1oqDCP/w0SA6TeWnr/g
	+rj3S5haCZ108D4v59hP9ORbToldpFqP9MfnFPmX34gF2o4gwIbSWiGPEw52LZzPenI=
X-Gm-Gg: AZFdTZeBzPRTqaBhDDz5rHlb8i3N6lcLE5Ww5yxbWjBW80I1AVwAbcwE0/njgwBNnJm
	1GJR90tks+7/6AvgCwBC/GDOMRNRPylASLPFzE1NlraRwhVoFfKQu4lVmk5x+3Eld0itGflk1Qn
	EzId30EralHjRdV+HcbrR9IlGrrEbDd03AwISrjg1TyNh+hVTmnvNmejcU74MlHkJjyVrAD8mjf
	zwOzIh654+rSV9p//z4XuvJKn0SYzuC3fRrR13Rc9LAdhuGhFGE17OvXEx33QixPen8QGted48k
	shKAzKlXrlQYsET5Mntk7yzaRNxNenMnqzg+O+0o6J5csAVh6+amnag81aGpaZHMBZEd1ft6j7l
	5eMr3nmgiXWZP9flLI67djNqjIs6PKgDrUwgLuoSl+htgBHeUUion7elfYUw/SX5NiTT1t77KcL
	qIr2gb97pR1zbxZW5jLIarrGZbH3z0RCJiwlakfXK+lTGs6q1fAa6GK3pyImZ0dood3mvGiL/Zo
	3FD5kW+32jdmZUUOLRzowzJvh3tdXPLaY1xH/2X70GVuZWYoxihgxXEn+XJ/unKU3EtIzVWvXgB
	yDslLaGDIjfEqTPzlFSi4WK502mu8XC97HJfpGPUptxgakJJYof8k8Tw6kJAk0kp8YQPeG7jvho
	xXQ0KDCZFG3rmmhMTbSdh4TkAtU9G1cIlKM2f4PDpkV7qQWQ/ctU7gVDYW02s4Fso6s6N0TszWP
	XMpYc=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id ffacd0b85a97d-4f13c584b0cmr32807488f8f.28.1798544820674;
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:49 +0100
Subject: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 capture FIFO (TODDR) selects its input in a different field than
the SM1 one, so it can't use the SM1 compatible.

Add a compatible for it. Like on SM1, it keeps the AXG fallback, which
the AXG sound card uses to find the capture FIFOs, and takes the
arbiter and FIFO resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
index b1b48d683101..638b823fdfb0 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
           - const: amlogic,axg-toddr
       - items:
@@ -68,6 +69,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
               - amlogic,g12a-frddr
               - amlogic,sm1-frddr

-- 
2.56.1

