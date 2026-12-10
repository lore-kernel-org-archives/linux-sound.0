Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909003;
	b=3C3wz/XoKifJArlCfS9LfLPJqL0+Ill/h/ZebnZNbgdpJs8/vrX7zXeJUFBioynIQcxc
	 SB7xZc/7SsNYNh5kK7swJD3RY86zB2NcuUV9YgwoPjTfH4otHP1KaZc4sycXEBcSxnJ7A
	 wK/gU3k4qISASkKhM+Y9qgREdN/FCeJ0ZMtiF7O9ijfoefTnS16Bh0/FSV6RjOmppl0zn
	 IeRFBvSNZLq/TQXyyIOCp5b73zSq5u13oED50ao33mYCOouj80lyk+sogZew4R5y52a1X
	 x5L/pF1MvEdBq7IL+denov0vKlDvGq59BUz5YjnKKMk5cOSqE9wJeHBqOpvJnmcv6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
	b=OgXV2Cf1bLOjfrQNRK1RMGy2C2HOwj5F+b4eoDkNpn0i/3eGdkklDeLJmpJB7UxstBwT
	 DDzHBdjWTQ6YLoy//CQAhfWggbAy+F6stUQcXU4F76+zQ1CwuxTqSV0PHpssEAD5tx8W3
	 kpTi0T9hPTcCk5WbW7WWeUneYo1OicXiBBkUU3b4LhDSzVak8eouSVg8gJpetvOLOWql0
	 CaTIjqYFH73GEay+58j8ZlUkE0IXwr7D0YjwZvftQ2K6ifarWpxh2YF13o9pflaADOFqC
	 OTb/48iAWRfKqQYpEipU3Taz6b3H6AravF5AYYynkoTEXzTTbukTKdmmxNsyeGdvJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842F7606A696
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842F7606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iufOQQZw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3989305e9.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909002; x=1797513802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=iufOQQZwXBeGEJxoFRJidW7QYdZJcBybUBp4BCtMMd+W4L0OBm1yzVFd2I9wI3rHTl
         T4h/7xODMulJ6mYbZAZkMDcGVOjixXiRXpwEO55sCNuPu9LVZBFbDchUXauazUXwsJEH
         Leq30LF8gs8P1m6SJloyugO6OqXG3PTgc2vl1AKEHabNL7IGMlQUGS7lydyNDKdOoZFg
         gaV00k08P6H9p+RMrqriIhsk/lYeVicevqPh3th/3WQct92rcCLQCPyD31X+iQqVpDd6
         sbCiPqdHLwRV1n6rffTnFvOCUN/8NE4KCmu4m5l168EBNe+NE/Agkcy7GSO+d/WXZuRN
         3FGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909002; x=1797513802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ioy9XAGBfsmUHk/Zq52ngdOJhPlsOTnSGtAIIzTQsK4=;
        b=UKEOBiN2/gpEAM9ZL/Pkv9obSGAFceAP2oVtTXr4e19P5pMycB1xBZojZaMWBo3Xqr
         c4mxOVJLnOcGfKGdCykCsJV9v0rO89o+qTzRpewhvkkPAlgHZDkjNgnmRvDcd3S56eNA
         7IfE1ApNGx15vddlbRjcz0XVDROyjuGJLIqXz0ez9XwknGmxuy21MMdh4uMpuSxLddiP
         HmbPORk1LenahVmqpC1fmutPI16TNbRW0ytSkepWibbGjsJ7NW3qbcd6/qf7GVHGHFV0
         Ulw/179CruKSqWWbJKzvJmeCPIX39PVfsS6ojIa9p0kUyVpe+qmY2cij0F0sqrmo6c6k
         d3+w==
X-Forwarded-Encrypted: i=1; AL+hErEwtk9xn7ORAKq2p9vytjzC1nCpv13CJ9Pj57INwCBJ+8obJTeFe9suwhQmjTfbycBQzwLlzP/TwGoeuA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+307uZQhAL2mjS4lR0zzcG+j38rEBRbaKiSeLXy/ep7ntjrSY8
	iYoXQhUpfF5HL/0VvdCRF/yL6RZ/SBWcHQgSpZRs8xFJigfw2N/dF4zh
X-Gm-Gg: AZFdTZfYzJ9ePB/fgHJiXkRLqSf90I1RSTn9e6L23wPTh9ZI+GG876Xgqf+OUO+yjFK
	hrGXNJP36vmpmtfbAa4VMXmjN+O8/tDHNbEsMbA9hl6BpOL6f4VNr5mMjcf8a+RCRlXjfPqDy8b
	PqLc0uX0xLhkQDQFThn6bTAeiPvwsWUCMJ+Mus7VqQy7WhilJGJ1h6mmhF5m3CrK1nYdS0vJdfx
	eLXBCa/gDJWv8l2JpRBM7+cNzOLtyogvaWEj5GZF37n+8FAdkIq6QOZhYWVMxw5x1CipyKmNbdL
	Qu5LnIH+FkH0N3iopuhvlni05Upi4gQ5mpqVK1Cbkxqs3bQLEjzRVgZ0vLkDzrIs+ID3iOfD2yy
	p7NkVbtR9zM/Acx6m+nwamZb+pWomTe0OIFogbH+0CHj2MGcIQhmagQhVMRRbmQ/06bTzIIaIeP
	3B3JQ/LWShLp4zTcR5IHvYQygWTXdvj7YHcM43NxsHpwc00Auv3IWp7zpuQrIydFBUV7yxLAR17
	xnfHrmj3bt7dRhCEqim/6CWHjeAkYqopmwSwKkFA62LTx9tTjyW+TgAOLP2ac7PYvwbsDBdJJzz
	jIjH9jmzY2Y9/CVdn8+wNQYSXTehOPoVZEQ=
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr22069605e9.20.1796909001760;
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 3/3] ASoC: dt-bindings: nau8810: List compatible and reg first in the example
Date: Thu, 10 Dec 2026 14:23:17 +0100
Message-ID: <20261210132317.3605139-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Use the usual property order in the example, as Sashiko pointed out.

Fixes: 39fc148050c7 ("ASoC: dt-bindings: nau8810: Add MCLK clock")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
index 285dc08ab289..570fb4f496cf 100644
--- a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -44,8 +44,8 @@ examples:
         #size-cells = <0>;
 
         codec@1a {
-            #sound-dai-cells = <0>;
             compatible = "nuvoton,nau8810";
             reg = <0x1a>;
+            #sound-dai-cells = <0>;
         };
     };
-- 
2.56.0

