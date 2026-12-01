Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130753;
	b=w7Sa+ZbcjgpmSAlP34RvEt9vc28qZ0HV9z9AdwqlC7FUWYLFpvcgpTS+y74SqIjQWoT9
	 +6lw02rEYNv4TFOYzYMy0XgYe8hNyZIZbfZeiwyCuM6W3NN+RgppEjvi6NqVL2hYPh+Ol
	 j/tD5gvJkjRQ25rzPbiibHWUo49TUWT1fq+8qDttsFqr6CPr/5V/8b4aOy38k5DR+iKVH
	 hBD05c8+GunmtKetp4Q8IKYTFFMWZueSdSmnUwjMatlsqCr7c1ZklQdp8isysBrpfy0Au
	 Nq786kVR4yJKVAJhL4Nd9ib6XRP9PBuWDDh59Kn2uyP2iswKBXSSahbtq6WMYD6lvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
	b=TUsBFam5+1w88+jr5nrvyjM9MBPeDSV+nNVgDCPu/3VC0lOYZbqk9ZhH6EBN3xfDFkBr
	 3hcJub2W0ksaInt4wRAwWoaJc+ao5IISh0sMR5kMyksgDxedRZQOEpM2dkuEAOLAWggKX
	 oXxskFfELKExNH4EG1ZPWTjLe77EqRuvB8Yty1PV33a4Xkex4RcdHXLDrBdcQjVD569XV
	 k6u5/yex+ePTZAbDBTOWWCIQlOtK07dW2LnEWX9uOZVureiq8/4GK9667S36pKF65hj1h
	 QERvJOoDKgBKrwc+bZlIgYTfVy4Uffy3RopptE2azO0uG7TnfbniSK15eHa5mFExRjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AF7606A337
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45AF7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so121224685e9.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130752; x=1796735552; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=jEW1V2aJkmdd65Rt1H21gmjCrNmt1YBpg+RbDGKLiqwGuiJWFCfYr8BtkDimfEzt6I
         F5IDCGzz9MzKoiznT7Hh+IMVLYuG2OcxtiANa2AXxsntbY8oKijWcyYX5ng40wk/LLs9
         oHr2WYNK2tAXEZPcV4nKT72jctM7HrECOw/Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130752; x=1796735552;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=KEm7ESGS/yBtxGoJ/J8GR1wuJf4Kc9CSfGKwb8MuaD5NR+86O5IC3gh9B79i+28S9n
         iXcEXBjbS9hg6orLdN2yeko8RQaXGMJs3h5Ei0xqMEBYaf9kmshnv4MVugYupr++ZolS
         zEanIDDDGdMF6m9AGpzUDrTn3qbA6C3XXMWIMp9GD9c31+W1PDi0YWtDVeQyTmTe87Ti
         mCs0YmwHdZO8Q/Y2WV45Y8G46HBXDspvnA8Jt05w1PjIiZ9Udx6Iq6U6wqQpRxK6NUP9
         0/M+57oqSctwuUbC6kUJcmGM64DBuWq9tMyOQRJwfbMq8Bhn0D7UkrghvFYX3hu0xS+p
         ZBPg==
X-Gm-Message-State: APuU4Z8l5c9p4bPM5HrPz4Xok0MUjRgUeuS2SjUKA/wuoMM9ig0TLLka
	PRzTMduRf1CbGJkPk3J9SglUdpNj7HYc40HGr6KKU0CPp4+eY9M14ifT23xKyE7Buz8oTkpx1nK
	DDsak7RgJqjWu99NkAy4JcvBbMJPm0t9oihFyFDWMArTu4/WmgPLZkp9UAg==
X-Gm-Gg: AZFdTZdGcoApijy+8QCC9qGv2rJj6QB6Vu0nrey39rcZduGT86PRatWWAm1ldhHL9c+
	IdgYdvCJZM9AIYQBP9YiS7B8JlXtrvkV+wzLI7VlA85GOQu13ImwA8KmNJP/w2BeKD6b9JKniZY
	EGbVM+3/pfCx7cs1jB/w/lGiHkJAxgilW/buo6hljCP69Ym6VK3bp9ut/pDO9tw6/GcDcvxIHuW
	ezau2yv12TyFGStC69L+XAsqopx/Y8apyxc1Hnw0WpBt6DMNx654Mxpf9ZEdntHyABJeQG2CSax
	r1OnlUo5JxJVz6elPr/iMUVs8bVIeHexQurZqum8WrxYTDqmuLAz3qQ1xMEGMg2JeGmiJU7JVzy
	Dvt+7DCJWcsfUArZnY9zk41+ES4VW8zeQFK/ek44W7w23autImDYCJPs6lKd4BYHW0tPJRdFA9H
	9/bs2Ik5lTW92n0Kg/0PqtjphNirRuxTPs1y7tOuus9r4WHb8qZod4ftQvR2RujoLeghkCFjxNy
	O2FuMwTyKomxSuiWdWeLYVyZ7IlmnXxPGy4UVq85z1/cMdwJtwoJFHF0+heCb+m0lB9KSgtW9fs
	2qUTeR/U5CB/7tzTR7o2MV3pxZHn8zpX20tsY4izYPsZksO+3dPVbo6jg8kUyg==
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr783584545e9.3.1796130751671;
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Tue,  1 Dec 2026 14:12:07 +0100
Message-ID: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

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


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
