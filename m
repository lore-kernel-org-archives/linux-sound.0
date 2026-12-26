Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298435;
	b=GOMmk+zyjNMjugS2dvBI9FJDN3HYeV7kfzZQcSK17WdzsKEx9L5dpcZbCBTHybUWJCX8
	 rBmnM1H3L3y6zQ4rlKbxpAJtEi2eSvK9R/7b8DxlKsDOgferoBq6yNflXbC0Tfo3wsr6e
	 Zrwr8415cT+UgR7LMdZ5rRV6mKcjFwUGqBsnQMdhCQTH39VfbihtSpmsO5ljXmYcxO3yA
	 66PIN96L+rAwgjO3xacpQohnQaYc3fDjn42+NMWsdVKuJZsgvIZzORmTpUMNEbsjMs9kh
	 cO3e7jOU6eruYCjkN7ThjJx+IRTxExqrirEsuZYW8cu2U6lPC7PJcg+zc9ECPUPop5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
	b=Fg77cbYzx5g/vUlqH/DF66kfSBBx4oRdHCeh/OFvpIBATQDvBZ/20vOz7wmjcBQxESw9
	 /syQb424JaVGzoTx9L31VFwCbdxQc1NokPa/FAsas+Y4W5JWmPXtAHjSwBJgENxTOxUR5
	 vs2agjThhtGnRDPN9ZO0wQZ4NxlfKr86m1Lg+BxvkyCmyUsHnHi8Bilam3JtN7Ph+HHXL
	 noJRj5JTiwcKbrZ75z23U+rBSCmMoI+hbngT7iqpSfn2Lz5BSZjD+8QvY2ll8fKmjz5lG
	 z+yI0FQwWDH4My522L+Hg9XwnUMSAINxo5BckfUxYaBQyrgFbvx9rnVfpm+e7wkMjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r2Po/uMl";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309E3606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Po/uMl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f154008758so1237477f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298433; x=1798903233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
        b=r2Po/uMlprpZuQ9BHcVQv6VlkFrpgkIWAMKnarArKdXnMAW5haRD0aWwuExoy2A05q
         SyMYfmuejpSBaZ1xIaicTd/u2SK61nmxU8Ue/LsT3WCzt4bUeV3oV3mPeZQVy+HmYs+S
         PAw5p1fwUNBscmEKVf01mBxkjJTplUj5JoKdqIHPpNLLKgtLk1G2AHyuHAINWJnEIh3B
         3ZC/QO0tLjoXSkiJPVhxclVxFe5+hMV2Vh6cMfBvfpRQoB/0VAz8wfkup+PjoaLfnYzJ
         7BneS0ld943c1BtrH9VjHC1I4G9jmVGnvlAtzZaVMCawtdivsHWbv4kfOJ8vmbfCyzm2
         X/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298433; x=1798903233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+lEPllUnvEqXkp0w5a+aGPosP793LAvIhx5plAQDl8=;
        b=f7YV2PNXhZCnlsza1lN+GR27mjn38zVPS5Mf1HmCR8yOAlxvZze2OSX6X5280LwAMk
         x1/QUM2UoEa9VExFrx338UQICG2R6jgCFnX+OI94tnpenQp+WRsZRZ/m+ftaQ/OJNcJt
         dsHLxKCUuYpRrBoJH7iyfaLR5rrWFxut567qHbOzeehMuJ4z9Lvm33NeQdacsbbJmysF
         n8MGet0WkE6o/oOQmGuE7VXkrfNDZOmLCQlYo1+erVpwiinxrvXnPk3nh6K4ix75mYJC
         5xyQUzLUmtKVqjwNqfS45BgzN50zstbrl/nNrOwsJIfU8b5q6ilb70RmpUhIBqp1EBG6
         Rv0Q==
X-Forwarded-Encrypted: i=1; AL+hErHVy5dkmUgg1Zl5o6o/H22ukN/Kmbbn2yQHD2rd+xoLEsI118GO0YgBOz/FBYoZ3A8+qYqYPc0fa+ZCYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgMONZusdtIROjIVME0FeluxkA9najuDhizVnIcEPnxoKf1G+b
	ay0KWm1HP1kyJ6jqmsxGjwVI0h5WJDnCrxqtwFx076DJpd3j3qOS9N5X
X-Gm-Gg: AZFdTZc016RA1hObAMNwGWQNTx0nVYbe91qFHZPPh3ObMvVRgN0533kjxu0l/7Eu4RO
	ztVhEP4wB5uSxpfjT+/ZYDFHKNipN7W9uoHtb4mdb5recdjoN+SiwQQlo4uNZ7xvaviICrYYwgu
	IIpWsnw3jYCYwgwMbCDteJ3crYneujaL5P1luU8muUsqxAyknEdt/I6qVwrgc6xtIIpSvQXCeqf
	9bL+JPa5Mh/GIA21ipzO9A3X030CUxs1seEHVAwdWnrbR4X7Io4gNoRWLxIDiMJyvxwwrgJVOiK
	jvEzsQvmmYWihI2XiKdgvPRJ9WiK6/7gRQpyQOD+zhnLeHvrP50VFGBV8Mh8k8EZ5ndFggfJIh5
	tVFSnqfRJ+e6fZNeFgr91bKXGj/heRH31WT1BDprNvof7mburdSB7+t4I24q9xoeTaN8rfWYoyj
	X8MgDPcK/XDGeR79Kul8Ju/3d8R4uVEJLZh4OtBd+icKMu50bjrUpfNEpZKmTwrKgpLDrfBcIGD
	84/PJfblZ8gMC2ggAjGyMnpO94uCfagntbRFfYGTYsi96mWHmQA2H4M0+cdI8tgqy0sgSRGcfqE
	aC8PaEg5hL36mcM56npO6LSqDyL4+GjMPmRZYxJerqzHQm2f56SDCXgC45wEhG7qZFmbuOLLlNe
	o69EbU4jJZHC5p5gX81laEnJDlg/KGu1HFQ==
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr169174635e9.23.1798298433453;
        Sat, 26 Dec 2026 07:20:33 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:33 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v16 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 16:20:16 +0100
Message-ID: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore button detection after a headset
swap during suspend and restore the amplifier GPIOs after codec
reset. The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v15.
https://lore.kernel.org/r/20261226141704.961205-1-mauriziocasciano7@gmail.com/

Changes since v15

- 09 serializes SOF quiesce with card unbind while allowing
  deferred resume to complete. On non-Yoga boards, mark the cache
  dirty at component power-off and restore it on rebind even
  when CONFIG_PM is disabled.
- 10 drains GPIO operations before powering down the component.
  Invalidate cached directions across reset and mark successfully
  restored outputs valid again for the next suspend cycle.

Patches 01-08 and 11 are unchanged.

Validation

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built core and codec objects on ARM
and arm64. QEMU exercised card bind, rebind and power transitions.
Also built without PM with GPIO support enabled and disabled.
Mock tests covered concurrent unbind and quiesce, failed cache
sync on rebind, pending GPIO writes and repeated suspend cycles.

Tested a Linux 7.4 integration with the card hooks adapted for 7.4
on a Yoga Book YB1-X91L with SOF. Suspend and resume passed with
the jack empty and with a JBL headset connected. The microphone
was detected before and after suspend. Each play/pause press
produced one press and release. Tests were silent with the codec
outputs disabled. SPI hotword operation, legacy SST and physical
volume buttons were not tested on hardware. Non-Yoga rebind
was tested with mocks only.

Known limitation

Unplugging the one-button JBL during the v15 test produced a
volume-down press about 42 ms before disconnect. The key was
released at disconnect and microphone bias switched off. Earlier
register traces and a separate v10 test showed the TS3A227E
reporting key 4 before removal, sometimes seconds earlier.
Replaying those register sequences with the base and v15 IRQ
handlers gave the same result. This series preserves the key
mapping because the observed press can look like a real button
press while the jack is still reported as connected. The v16
removal test did not reproduce the event.

Sashiko reported issues in v15. OpenAI Codex assisted with the
code, tests and patch descriptions. I used review-prompts for
two independent functional reviews of the changes, following
Dmitry Torokhov's suggestion.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
