Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313574;
	b=0gxRfophHtgxI3eZUe2CiKvwwcCl5XzBRyaNaS4TpscMBrKuFZoXvv4SRiz5QCMuTv4j
	 DyAnOJQ+aWk7ahej+rFiIcwJyoMqjc551WLo8cI2M1CSyD9Vb9f6G7KKa2etbDvtFSr5f
	 AiGbFOPKerGaehIQOHn/ikQqfKM6JsL8k91iClUBO+XrnHq2rLldgjz3nR6xlK8YB8MTM
	 uGYxsHwraUq5vdEQz22UUqS86JhJt1G06FbKWyE+Z2VN/R0F9tPxcFc+lqSO8LiUCWHPX
	 sob3kCHi0R74khIQNzOsmHAtATQHctx/TFgoEyEk2UKfhZhSIfbCakyZkQqkGLbDVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
	b=k0efTZ6c1Ye+311sXp+RR+YBP0UWyzIWzJc+gqXXU1pj1CfHd8UK5/GxEeU4B+u/mYTh
	 V+JmmmXmnnrwsqoojiZgktpTavzP/ukWY8QtmtLKyU7lsRgtrAzkJMaoH0ORUcU4U1Sqv
	 Hn0UbLpGXtB1rJ0bw7wzSZBe6lxYCA79qCNQo2sIEwkrb9it7E8c2LZddajp7h4e5TjQS
	 btAAV4OaQTTO2NBZx3MEV8j1UHQavuwuz/YQb0cIO47xitIMToy5B3KCRmjpsr4CsQ4cx
	 uawC3vL2O6wZOHAVRdzTFaXOZQzL7ZRRRWGkptMsAdMQh4EQKdsHoJXIgORBy1SYKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyDIGAoN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73405606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73405606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyDIGAoN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f15e363f36so771452f8f.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313573; x=1798918373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
        b=RyDIGAoNsGUniP2cKQ2kVHpNvCdrYbKrL20lhCvcGy+asz5iseQq0X3kN+kWC96Lby
         RjeM+BLNK96S0WK8R1MzgsB3jbiyVoODbQpTFscWgpKMPBmaBANmmJyslYcG4uwAi5n6
         p2offq3n2x9wfd9pF5vl4/YEBZZqDV1tey0oMVTuAMXzUnFA28dc0itFQT2POrilJDl3
         zCIz4tsZO8dR8ekFNwtPqgoT5HoCQ7KdVSPJOZUoX19todK+PDcsP1hngF9nETN9/lyC
         lJn7jr4gAMStymngj3ofakMlPQRoiUxVfb5f51bMr3JqrOF5Gyz4bhoNVWYC5jFoN9Zz
         fstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313573; x=1798918373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnaURLEC1+3cDSszgtmnawOq9Lc4eOPyy8iBDMfNw84=;
        b=vVMT6pLNOjGtgjm9LgFuNU8bQWS9IoDH5Dw5EXAKEXobOEyh5H2mKjkNbqOGvegrml
         VYrCEakvi+edKnM/dV6v7+H7TwVrIxxTqwyQmz3DMgqIpYetOV20AAKdaDXvVI6xaOM7
         BN2vBsLmwocDt4nImLrSQLLVn82czsuiH7yO0VfGXIpJT+wDh4m+7oJbFyllMGqR3yys
         WitAeQmCilekoj2w6wVi7y9GBJCEdyn/E6vQK27oqUEqoMdGXA1D4hVfaB/vRcjHa1gB
         fwSR0OttIRjKEWAJInOoLc6cBuHvzH9pOj43o4NIxpos3uInHxzBrW9J4hEQ8vYZMQco
         7wAQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Ro84uYqMiqOL4z+fwJspwZmFqUoTrT8qOQRE6VEaclfjJOoBhuISjTkEWD88wxp6FCpepu5kiju/pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uERmINEyb86HaU1pJucJw14sdvgRX84jfBbt4C7YubaF0TkxJtG
	TzjFFOfcFmTV6SiQ+bfwuprTBaVuXVlBs14TMgw+Aym5XSsFSUyHK1x/
X-Gm-Gg: AZFdTZen8YQU/Vyq7eVx2mhP3POZq9l3mq68tnyNSWBfafPkcPFc+brUhnrfonjipab
	bPIjJFKYcCjkJb+JcQAy8MokkItQbnzUGQxGqCVrvxtp+xUkOKwSHafMAU3DkuNH2hLfdJZQ8jz
	oUzuyKzyMq2HyVfssFb89KdtRpNiKnMTY0wI+151Sj/18Ep6eUKflCQCp9QAHHl8y1n5BYtsae1
	uNSQnramJ+w+A5bTbHJmlPXUMGkhxkTMPM0RxHuPlgAXCQDu18FTVGd6yS/yfM2FwzKl3gIHc8G
	83tjJaMSu05YvvCERC63OtRnokDtRnXci9KSj0wPoXv8UBfF/LAOeh8/1CPoKw/iQnRQNdliaHO
	rp7buUNcPYYSIXy4a3RNMToZkkgoZHEVbWkS+yJWHdTckLJwH2DuGmY65P8fFUBY4wWynzQ89U1
	beqi5h/KXyfzOMSlh36uWY0ibYrRCwb3cSPhZD7K4O5QhafIbolsMp3cUgd852pqaJanOvVWtlF
	WRTcagBe9pm2ZhfMd/aT3UttwDjDbdVDJg2SAGYkMfTB0zBRe71tKbj/hLxVXF1N6n1O07cRYq2
	e+wsHWRu3DY2xecYM6h62cmH9gJstqyBj0jn4jybfz2McMiqNf/9pf6UGnUKxqIu+bAEShqebk8
	j/+kHItY55gEbadYdFvGa0LOWKx85wsPbFgXSD0nRsETHYH06XXBkcD3NVQ==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr26290283f8f.48.1798313572566;
        Sat, 26 Dec 2026 11:32:52 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:32:51 -0800 (PST)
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
Subject: [PATCH v18 00/11] ASoC: Yoga Book headset buttons and GPIO handling
Date: Sat, 26 Dec 2026 20:31:13 +0100
Message-ID: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
supply for TS3A227E headset buttons. This series restores button
detection after a headset swap during suspend and restores the
amplifier GPIOs after a codec reset.

The companion platform series instantiates the detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

This series supersedes v17.
https://lore.kernel.org/r/20261226171717.1271512-1-mauriziocasciano7@gmail.com/

Changes since v17

- 03: Republish stale jack state when the last interrupt read fails
  but the live accessory sample succeeds. Reserve one retry for
  transient bias errors. Document detector registration locking.
- 07: Preserve the MCLK settling delay and an in-progress firmware
  upload when a second caller requests VAD enablement.
- 09: Restore the volatile DMIC2 clock direction, interrupt pin
  function and jack interrupt enables after cache sync. Retry each
  register independently so a pin error need not power off the codec.
- 10: Invalidate the cached output direction after a failed input
  request. Use GPIO value writes for amplifier transitions, since
  the provider already restores direction on those writes.
- 11: Use the same value writes in the amplifier rollback paths.
  The rollback sequence is unchanged.

Patches 01, 02, 04, 05, 06 and 08 are unchanged.

Validation

I built the affected objects at each step on sound/for-next with
W=1 and Sparse, cross-built for ARM and arm64, and checked builds
without jack input and without PM. QEMU passed 120 checks across
11 guests. GCC and Clang tests covered failed latch reads, bias
retries, repeated VAD requests, GPIO direction readback, volatile
register replay and amplifier rollback.

On a YB1-X91L running a Linux 7.4 integration with the card hooks
adapted for 7.4, s2idle passed with the jack empty and with a JBL
headset connected. The switch detected the microphone before and
after resume. Each play/pause press produced one press and release.
Normal removal disabled microphone bias with no extra key events.
The test kernel included a separate LED registration fix outside
this series. The audio modules were unchanged.

Limitations

- Partial plug withdrawal can produce a volume-down event before
  disconnect. The switch can report the same event as a real press
  while the headset is still connected. The mapping is unchanged.
- Repeated I/O failures can exhaust recovery. A key may be lost,
  or jack state and button detection may need a new event or resume.
  A failed cache sync can delay bias readiness. Persistent pin write
  failures may leave an interrupt disabled or a GPIO unrestored.
- If the DSP power write takes effect but returns an error, startup
  cleanup may leave the DSP powered. I have no hardware confirmation
  of this case.
- The silent hardware checks did not exercise playback, microphone
  capture, dedicated volume buttons, SPI hotword operation, legacy
  SST or rebinding on other boards.

Sashiko flagged the v17 issues. I used OpenAI Codex for analysis,
code changes, test harnesses and patch descriptions, and ran
independent reviews using review-prompts.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
