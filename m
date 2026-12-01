Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130757;
	b=4jaWR6dnasVmKJO9sl+jwlv3l3A90fd59ajX37MmsWye5NWfv8wXoQsb6pAZfjpCoIvC
	 64I/QPhkBzpxXYr2Amj++O9BJv/XPJKOZdta9wUHsqzpVaW9/R1Upq6CfPpPi5BdIWswc
	 4Kk6hEp+ynrF99aSaLAYjuW7nIdwyjIl6pjjlnNeiJeutrVMNVIr6qr4HgYpl+pHbVkqc
	 4NyIg1ViUjcbvhVhE13BSv5IalCzat1anmSN4u6FFKsFBrVOogiFzJXssG0zsDk2ko9pD
	 2IH7IEYpwZCipDYlPSwSrFb1hzDUlL7XcElXg0HtvpLtUAjldBLqYTSdCO3uuytjThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
	b=J7soNW1Tt+5B5V/R5Yhr5VepmCHbRNnGbnDeVnjvhsMFiRGERNGSCHg1pFBo4QAUQLMG
	 hijTLzI4aekV6PmuULxj3lKeUoVWuz7EEX0tury2lAfNPJ5KOZTK/9LMvMZ4WCrYxJhjZ
	 oALHI7NIP324X7R2aJmnpKerhkeO1fDd7s2t/gsMyjqMUW3n1bBVPJAJUkwZ3fk4JIZHB
	 /HFc8uQaW3oKN0pKFpiCcfbaiXN1zwzBfc1rbfU8pHQWI7wkZPX0QtjmFVqhASohX9tjf
	 IzO1Ryv8zO7Jcaz2DccXB351c1LGIsqw0uNhOrg3TgAjGAaEzO8S7sg3KtLYgmAcymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99114606A331
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99114606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so9926312f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130754; x=1796735554; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=VuqJah1xvoH2hty0yFsVds9DCdsouxICTF12rc6puc/nYyn3xZh3ZsJTsZQx8nySeT
         emOVS8+RWbAG//Kgo4OIsUeDJVFJ6jZS0VrG1BC7gImbsx6x8xZx353jtUcS0150mvPd
         3+avCWpO+v7jvG+ry2R1iVIbMUp9RYP9f3WrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130754; x=1796735554;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=Ujoy9ScmQAz+2PiaeVIMxp6fEkEk1lQ1nyaIvWuXcBvDiXbISQtudu7mccUXtjOtwm
         c2yjudYiFO4EEB0+PK+No13Nd1lY6OhMlVnq0HpZ4laeHwGPjLTcYm8ltg9z023MSNPc
         0JSi/URukvENyIhs0DDu6p8yLEd7ORoa8qImTVzGQr9LP0q8tZ4M3ChCEjgzeeGC7cMM
         dofq5BA3tStX54bmM7ZMjkUe1tVzCoJ7T5WKLSDQKEcxu8a4wQ0nhJ6az4GCeVss1GgP
         88giE9oOYrwbFZ8g4KovjixkuMCOUmpeb4v/GoWo0+/Ncaa06f6hL9AK1dMJ7uDEPE/k
         TM5g==
X-Gm-Message-State: APuU4Z9E2WZaGR73nVQAIImSVVo9fMIkN98wCjKUJtVitMtyiC3CEzi6
	we23uB2uZHtNw5YiPToKqNAoCwevyw/gtlyen4Qr0w1xA5XACi0Q3vo8BnZBGyhyO8Ww12enOM2
	vAE+LRcC2lOW8HtioTRXAJ8/hZ8HKHcL2w700JH0xcjw3Mvu1Bx8dpdwDFQ==
X-Gm-Gg: AZFdTZciKDCj8yovEpr0jx/zLXTT+VvLCRUAAPWXWTdTrW9ci3o8omF+mHPbcxPw7ta
	0vRtwGjC+NkMNQFbXUNmXeDQ16Op3N77HleV/wR4hAEWJpX1ufiZYlZAL4ksBYalbfFVrgwAczb
	DgZO4Oecx2asnpK+410D871/9KVjE4/h6rO7Nkq7dOVrSn0mFqjpjOIcpvxIQDrlQiF6194w4H4
	PEYJxjqjcEfYXOdC2odxNoz/fY1Sybl9MnvBy/msOHxXyde/HiYVxW4o8IJMWLrF1wwNkUvVnAF
	hFmr+x1W3hwBVUpmb4jbWIHIetfGKzPqGw+SeRzY2YqUahUzVYWwtJBvQuUis58BN6HwCn+VeEi
	NksenWeawsCmBU5wxWM3SPfYgEKUql1S300dybrJnJMNSnxdsVLYDr/iqxs6X1tEJ5Il7Jo3Z7c
	enQGrNNfaYVmV3W0g5l87cZ5RojP+PbkIqETWC+DMuFqFarvrZtre7xwUQQQiCbbo6ipQ1a7iI4
	5OxA7EVVf88KpVWCWAcVTFI/AdphsOrJGVmNT/eK35JHCmUDayWLkJaZt+cpcO5a+roRAH2Kb4L
	5Xh3JOurwvzJqEsw8mOR72cu+8z8IUvb09MbvSD1PObVK6mCx3YHoLdc41OQFg==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4b628a02b39mr48960651f8f.21.1796130753945;
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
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
	Simona Vetter <simona@ffwll.ch>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 5/6] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Tue,  1 Dec 2026 14:12:08 +0100
Message-ID: <20261201131212.161224-6-r.mereu.kernel@arduino.cc>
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


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
