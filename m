Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919304;
	b=CgsiYxgAvABi7JlAumdPhcpDYZWNzMxDjaQ8LNphv7ksXXkaIQGgI7RqSs1q94qac7Yl
	 l04cUPm4XEytsYZHK3ldfCTZKJuiz8u+5nPtyrCLYaIgTRTqGWmby0S8+e65QyA37Lie3
	 FJQcxcYe+6Bh4v3H/Qn4XCdBvMH2fCl0GEkC27rJI+eAdPhaviL1HpwoTEDUfqr4Af4Jb
	 TOOzV+8xbqrOLUjHJmrZIjkuD2OiUDxp8ib3YbxylXZx0Wovi0sHB59bT2b8xWALYslEW
	 gS18ndhdm0+c1tAWV7sV7L9W3bwl2lS08oCBBt6atFmFNIacP9oPUK+yoB2VD2SEpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
	b=IghG0VZnlD5D/ZRKNx8QtrY2rfuBE3TFkWPpEwbo33sE/9JLQK2lxGItlXwM8GUDzlLW
	 Ktc0yA7a7+inneWrIh4XmVPHq8n4x/d14eHe5aBCSFLqPfFt7/viWMzgeLZRJ36cyC+mk
	 H9qHBqRSEgxAwfQQe7VHyMNowBA7YHPs5uNSzwICmOGul3yeFqcuDNGZ8sWGJ+O+RevHe
	 GCfXFLCQWhrGQX77ZibZigNdRBkGJDoKHG5xBkJctdvYOFp0QTTeFgzjp6oOtsca3B+Cx
	 VxGq4EaXbejih+xuAhIjZBB6efGNrPtoYGVHElbPPHvhOZF+W4NVB9sNIpshZaYSwvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB33606A33E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB33606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso18470275e9.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919302; x=1797524102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=S4RSjnpXBGc7qr6FY+xbOxuz/XRHxAkLVVyNyGJBZekdiGfTcGQvrGR6wLVhWb6IjS
         ixUPHUFUhz4yI/3rvOgpU2ta4Lwe2yszHbH9FkU2Hnl6MJfPoBZQGM80tlPDOVcfGSu9
         zNR+f+r3hsEvWVxRb9TgYuf/HMTRjzcyGK/xs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919302; x=1797524102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=CDVkzncGAaHxrHob7Q3vQIKzGu3cIkETVagQjupVRMIwysz8mmHTJ2Vi+6DJUddOSa
         UDdqG+GkkJ3k09GHcyaHGAxcg3uQAsGEnr8FtEzYObdJQVUYc4cj5dNtvADmxvU+ULtw
         JPSBT+NjLYMh7u3AnRxpr0LfgtaSnv1V4EiIdiaegaAhAafJs6Dv/wKp4YV64fuuR7yp
         7rdCB5lTten2/ro1METM2LXFU+va7ZckzT2k0ywzcZwqYhihb3Tef11B1snBf1qPPuAP
         Eus3lrXLfZgCOrcl0/IJzRzRTFrRgtHKjTxwbGhzh1pqUMCxeXHOADDPpwMrxYzr4mnJ
         wg+g==
X-Forwarded-Encrypted: i=1; AL+hErER1/n74pRwE+8VzvSF80rDN9Xz9H1DNsOwuMOnMParlzCh6RXDsfR736N2Ib8r+VBBbHX1V9p6sZs1sQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GYKC6Rr2HAIkMNAg4+8TTZSiLCu93BRiO+CRL2PlQzpzucZMf
	tK3hZ1aQYHOAC4skbs3BJoetwVQWAVXOF+q+5z8/1qdzGCpdLHSZ6XLA2k4Z/TYcOIs=
X-Gm-Gg: AZFdTZc1X17b9f7pk99XLCFwLAt/74fjHxrhwN1/57aqlSp4MfBpRrzoeA2A5VqFQqq
	yUN/hfumeV8Z8KWe94eERsAWW/hOvrDwgNLdfsIhzGaIQzslAJ9gRyw69vC+z364bSU0kPN/JXL
	8hUUzrXiFxvT/Gxe/zktnxf7prUD8eRrSJbEN3KO5Q55fbEteWyowLmNaFO6qzNW4gFxVYp8aAR
	gfxi1iomNeMdmWy7hlQlbFw4wALYugAuNEgc32v2OvmT5BgoIJKv7zIaNp3x1Cn4Dkmo1UAjn6F
	XDLYX05PVZL3X61xxuWxQvyMB8g83Klz+LIrHVs48bBInZr/TufbRrHQVH+5l40x7nBcdEn9wpr
	5JeTANUUBYDW3RZTzgbiCJ9m4BUxUf1Vptk9HxyDdoy+hvjjFV1oiZLvHtQ6DddfHdU+2cdRnSS
	ESLOMj+FAhorAZEaRny4qpTx2/6TjB9pfyXG4RkhigrUU7N5YhKphdFgrhE1pJhmRHWrAIaKiEB
	Hn6WpFzKvB9HYWO1KfrkeRA0uqlkZBI0ntJfrLp1sO+2QsoJijKPWRnqLVwIHdxPCDUcOwAo3Qa
	lFvtRy9AgkWdGl0LfnqvIXjw4sK8jMuX5xlHtOKZZdevNKvhpzJ81nh6L2YQ+w==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr114965175e9.5.1796919302441;
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Thu, 10 Dec 2026 17:14:55 +0100
Message-ID: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1

