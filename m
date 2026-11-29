Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965216;
	b=jArYUZDA51317P7lHObGJWcnxUvRXHyFWhzMFIcKxNt6PEf6yLb5eQpvsLKJ6wnWfkbD
	 bCHQIgod54rRbRBWFFHeyFduvnjwdzWjiT0HmYDYTOII7xwv7+o0rVXC2B78kEHhcRJev
	 b5X4qj1SwY6T6S55CW0TT+supaBzC+xBc2s4C7PfkvRNSUrFDW0VnYD5Is0WNGFyzIzDB
	 8pt785zFi5aGa8sYV1XsxTHr4V3bJVIOx5L1EnrHhANgJCrudb50yX2R58yRTL9RT1MVz
	 MP64UOOzRVfT+0npS4pSH/4/OyhRKiyawnfsvzuNHZq6DqL6hPbw07OKe2NM89C/SOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GNBnNzAJO9SRVoNUePHFEEn0xyw62U3EUlfM/cUcjHk=;
	b=Fs19rtaOlTm0uXn6sFZpG9jIYm2hB3NjOibrn6yWWB22tf68OWw3ZRRMv1M70aBXRoCp
	 bo4P7ns9E5odQj1mH5YEHZ5DsrDZXWdySr+N7VDIOEhd8yFEhBPdhYGtISRfQknFyIgpz
	 jx76KPi186QGOxW+azJBXhfyKKJ0rkgavbaQdG5YTnnU/ZgWQd9mV5Q6Ao2+2Zy6S9jmv
	 xWtM78HntdaBUBpD5r1kIGVeXYe0zsgpx4bISM1C4kdB02B0QpIsgtGim+9rC8NPa+W8F
	 yrFMFRCakNZEKqnln6x8V50U32jHUqAxjFOZYZs0nvG7q0IZ9Q47+xexI0huTpvMhYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q20BMdpg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2A5606A691
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 15:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2A5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q20BMdpg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so82666175e9.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795965214; x=1796570014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GNBnNzAJO9SRVoNUePHFEEn0xyw62U3EUlfM/cUcjHk=;
        b=Q20BMdpg63e1FcHQryDhsoxapcOpUCXIRRbwvPecaZ+8f+yrQztxpL5Y2p5/FRfuEf
         kJ0iW5RrM14jmPBygg5qgoJTss+WwtJrHvX9bWqXXvZ9MSucf1CINElTxfJodkrAOAjj
         5gaRS1mwn8DIOrPnLXvPpSYyYNesWLl1jVSNt2nGqG7OPZ7yInKuzq5iHSQLSpT/hCP0
         eW2yKPIkdwNHeLuJrIck3NlU8/yC3RjAckYJhm4uo2WE6liesyP4h4TieO5VkFjkq4Js
         5rsPmfTwZMuK7pkqEFINkU6r2f7BpD/nyQxMmVL2D4zBhA0Fw8Y89pHn171Mk1oDwEXr
         0VpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965214; x=1796570014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNBnNzAJO9SRVoNUePHFEEn0xyw62U3EUlfM/cUcjHk=;
        b=jH/CfVj6BbnoIVLCn9P3IBkoF1VwvcqkayEimdf6iCYsysVrw9ddYBf71SnVpZzsf8
         ppVwjliWoub/le24pjO7QKMTR5s/IUbKtYxwapBd4Yt4yXcTHyYj9CaHOlcer6ThtuUd
         kYM4Nfs8Ft6Uc/n0/XMDJgTQhnIwmBXpt7XtJ1Gyeq2mEsIaS8LkQjw7CXPsj4usnbdY
         d0HfqypIedeyrasvlv6ERoZA59f6n4uKqdYgrN+SVJ04L33yd1xW2f5SXA7okgEh/Vmw
         5D7SDL7bUhmN/8lIsWBk/oLiQpJHw0IPvIsvJYo60Nd6ttphmvfJHYAQS/SB5fC2H441
         wfng==
X-Forwarded-Encrypted: i=1; AL+hErEGp5RJxsW8K70nzMg3Xq8AAnaTCHWja8yv55ZnFb9oOO6/b0+ketX3aD5mGHASoUbWP8QLWf7Llz4H7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9CrQOOCYXjV7q7kuFYY1y3HiIV6l+Brd2rFBYEDhFGRIo/kPpE
	aq5PDK56oFWEnY6mzWLlNwLZL5IHEzG7GgdBzgiM+4gBBkgcg1lBAE9a
X-Gm-Gg: AZFdTZf02RY6wArDSr4HL6uQVDZVupgDP0R4zWUw+Ad5Otr5Nze4GLtKdQvyVBY7o04
	4Ejj0DKUVJH0V5EVDdqcIhTRqmG05NjErHsTJpjDTar3G0BvTmd0EiOcuNuaJRrqY9kvfjIoYvq
	ZktwcQki5j1Z5BlRpiTMkFCMk/xeta93OUGTUGCDBL4M8J5t6a/JENajiA508hSkLcEJtp/GNMa
	TYOP8wsW5DbY4OA4b6/iAhjhV4NpCYJeQnrqCa2GTwYawB225gPHH8Af7e/j/6oTI6OlivylApw
	LHw1l5KdXFGKrJYKOGVpoVugy5GXlf+lCg+73P2qtn+1KQ9gvSH/5fpOuOOF9slO0lm0e5n2bqC
	03xlkSHUVoZgPvsZ1h4CADIJupA8g+xKYyAGPDfAUwA6+zJ4hHemrLweaInKfzV52h4LWAvhCGp
	xEFVj5N5T6B0ebMp463OSu3jx7tLpbQwQusEzLuKmiZWrMtzU5z8ndc7CA/kl19Ok0QVIA7hH52
	zKbUBCMSlBD1KaVwsSAspEqTiXdBmvp1oav1dewc5WH/TwMqEDhzTkaeIMDhSqlHNdvG8fEPJ2W
	im19Y5rOpSs/u2dXXtmS26BeerM8mUBtymFZtRaVMkXBmPdYdRHBJWCQ
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr659826925e9.22.1795965214120;
        Sun, 29 Nov 2026 07:13:34 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm566831925e9.2.2026.11.29.07.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:13:33 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: vkoul@kernel.org,
	srini@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soundwire: qcom: Take the interrupt trigger type from DT
Date: Sun, 29 Nov 2026 17:13:23 +0200
Message-ID: <20261129151323.1879-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The driver requests its interrupt with IRQF_TRIGGER_RISING, while the DT
nodes that give a type for it describe it as level high. The request
switches the line to edge, and the mapping stays after the driver is
unbound. The next probe then fails, as the type does not match the one
from DT:

  irq: type mismatch, failed to map hwirq-187 for interrupt-controller@16000000!
  qcom-soundwire 6ad0000.soundwire: Failed to request soundwire irq
  qcom-soundwire 6ad0000.soundwire: probe with driver qcom-soundwire failed with error -22

Use the type from DT. Keep the rising edge for wcd9340, where the DT does
not give a type.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
Tested on a OnePlus Pad 3 (SM8750; the board DT is not upstream yet),
v7.3-rc5 plus board patches, unbind and bind of 6ad0000.soundwire:

  without the patch    2/2 fail to probe, no sound card until reboot
  with the patch       3/3 bind, the sound card comes back

With the patch the interrupt is level and the counts do not rise at idle
or during playback.

The kernel with the patch also had "soundwire: qcom: Disable runtime PM
and avoid clock underflow in qcom_swrm_remove()" from Lee Jones' series
and other patches for ADSP restart. Without Lee's patch the rebind ran
into an oops in swrm_runtime_resume() (1/1). On next-20261127 I only
built the patch. I could not test other SoCs.

I used an AI assistant (Claude) to find the problem and write the patch.

 drivers/soundwire/qcom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..25c5f3b6d1ad 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1940,8 +1940,8 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	ret = devm_request_threaded_irq(dev, ctrl->irq, NULL,
 					qcom_swrm_irq_handler,
-					IRQF_TRIGGER_RISING |
-					IRQF_ONESHOT,
+					(irq_get_trigger_type(ctrl->irq) ?:
+					 IRQF_TRIGGER_RISING) | IRQF_ONESHOT,
 					"soundwire", ctrl);
 	if (ret) {
 		dev_err(dev, "Failed to request soundwire irq\n");
-- 
2.43.0

