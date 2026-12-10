Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919305;
	b=MPnPjK9RdLx7PgSa96RI+2TVK+mBeO/StMiZDf+DX7uwkJwUM1RRwHsptIGD56nsgOEZ
	 anwvmJH+BslH1CWTfvWD+Eg8WOD7FLZxtMz5l/V2qJsmzSFnU9IDMwtKpDvYNDdXRtG8T
	 2EyqlKjAVNtIiGrMfh9Dzrny6jRAPtG/YgKrtXRZGPaL409u98E6MkjCgpZLigmK0XT0/
	 sQKz+USiBv27C0pxpZHkReUkt49omyo1vx3atwkqISQGaj63ArAe+cu9ShdyjdGAAYXG/
	 b+0Zqd+gFVUFghju6lr0jyS6WoHeOdh0CQzX4BA8o8DWOry/IR/tuWbDjSm2cx24JLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
	b=lQoH12LWdFy2AkzZwY/L78LT3mktPPidySGdXMRq5qjjuafyZj5YOm05BTYqah/PCj0d
	 CXwHLjhdEcU7b15xHbroCGMBkR8DBWkexI1oGkP6ii5PhacXbte3sM1C/GLi3USINBe/w
	 ilbbYlEfY1HIO/TUSoUtuk6x4m8bFW1A7YKmGFK55ykX6qin/BvJOFHT5Vr9jmpoaGQ80
	 HP2EXINOD21Isbg04zhYrOYQDb51TAiOe5G68z/QEzbdSicgVFwAxmlpDoEBOmGIUaDUq
	 jPGtXJIWa+CpBOf7XKQ5qeKTX8gbe1Uv4mHPHF707O4DKyP9DK4+6yhhziMD0RaP+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83327606A68F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83327606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16258435e9.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919304; x=1797524104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=PDFT63d+yG+9/oIM9TNyuvQPCMdCXck1ORhy3IwsHjSl1C1FT201Z5EKoCgjxYYTQn
         Op65U20aMOEoWklH57QYp5zmzpdTDBqojGUDaYMdete1/UTpH8+Fssxw6SY4OKKGAUb1
         NFJ0WldsZtrCuWKwADQlPE80PTH9jkV+u8s7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919304; x=1797524104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=X+bZWFELfDGRwFeaz67Y+7FRy8Y+5KgAokCtrGFMeGOjsDOOGnqwD1Rejq7ZrUoQ7v
         40i2Xw9CP4f5nMw7AbYerQmKiBfdg3ioDcQQ7zRRrrFpKvzvkVNGwgDpPsrMHUzbYw/q
         uaL7XOX10k51U1PHyAGMvei4tM0/dLCC3S/1iLDl/HZz0Xf4P8AIcBMnXXWNt/YEDdn9
         evnEd2AXX0MGiAvYWN1zhFLXc9e3PIsrFGks1FU3dX5QunDgeBFU0MunfGErwcG4kxu0
         CbcxKdTlzzOkkKGRSZdyaXIrFScuKVeU1/OHEqqihYnyuIiHEBSLwSEQ0NDb34lTTafz
         Kbrw==
X-Forwarded-Encrypted: i=1; AL+hErFg3tjcUz2ajnryqoSayfLSyjncJ1pvQPWlw1Jtv8XjHvoVeUDjGOra60bzf3aFRcscVfu05IwrT83IOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+IGmxfuw0XiHupy7Vo36LxDeGtYhVITbyl8mKvp08Y/sXOfMFU
	/h6D1D00oiSoBsFsYkJnnaPanVkOYPtXTVm4JDrJQz5a9M7PvLrLEHDeEsFNoHclPeY=
X-Gm-Gg: AZFdTZcazbMYkbSv5ykoTk9+ZHxlzOJNBGHFM2hW/tazZH4X0h8Ap+sk2Ny4BymuF7D
	BI8XkhOTqz7DpuvqhRzVN7+y79pTO78YmVdLqN6k0CKeH8e7mStcnQmOWDcCIBIh7N1f7N5bbSJ
	fS1Bk5YZf1JZb1ZpCmlhnyW8Qr8zDC5C/iScpLz3Y/vZcdHGPs3lepLkxaiHO2KAUp/XtafFDNW
	1XxSh7VIqwR/RmA5mkOdyrgARKTvshVJQYjO3t+SBM+hOrFwlkFwzfeisciG5fWuZuNTc/nuGnJ
	ObW8K4kSDoOQRw/W+3SJ9Z4FNsqRPbWT6u50m3ffsT2Da6/UvrIgBE+Ccy+nkHGFxQTtEl/fISp
	LGMQZjw5uazgiLPobDUpS56JI6Mt/bErBnWl2jskGfAhQoFCq2RkbhJyZ23EGq7A9xiQW7WcWRG
	pl5uJbg8mqr96+gJIRYoFGlYtwyDftrJ6s3CnmgshcTrpfAPqDV2SDwokh1cV7R8/cC+o9JSUH6
	NWXw7HjJVBgtNdfvPlbMP1psQLC2n99PKXV+Asi3AtxxCGS6VkSZDqjZmdAHMPAvaCSNDycnmBe
	M8rjuCoEaqb3O4KkqjtyfcxOL76ReWs6eFW2ktCaXyM+R2OmGVf6rMaJG0gmuYE=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr18894755e9.5.1796919303754;
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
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
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Thu, 10 Dec 2026 17:14:56 +0100
Message-ID: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
-- 
2.56.1

